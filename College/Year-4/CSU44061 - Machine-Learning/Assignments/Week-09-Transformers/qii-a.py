import torch
import torch.nn as nn
from torch.nn import functional as F
from pathlib import Path

# Common hyperparameters
batch_size = 64  # how many independent sequences will we process in parallel?
block_size = 128  # context length
eval_iters = 200
device = 'cuda' if torch.cuda.is_available() else 'cpu'
torch.manual_seed(1337)

DATA_DIR = Path(__file__).resolve().parent / "data"

# File paths for test datasets
test_file_child_speech = DATA_DIR / "input_childSpeech_testSet.txt"
test_file_shakespeare = DATA_DIR / "input_shakespeare.txt"

# Function to load text data
def load_text(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        return f.read()

# Load test datasets
test_text_child_speech = load_text(test_file_child_speech)
test_text_shakespeare = load_text(test_file_shakespeare)

# Unique characters and mappings (from training data)
chars = sorted(list(set(test_text_child_speech + test_text_shakespeare)))
vocab_size = len(chars)
stoi = {ch: i for i, ch in enumerate(chars)}
itos = {i: ch for i, ch in enumerate(chars)}
encode = lambda s: [stoi[c] for c in s]
decode = lambda l: ''.join([itos[i] for i in l])

# Encode test datasets
test_data_child_speech = torch.tensor(encode(test_text_child_speech), dtype=torch.long)
test_data_shakespeare = torch.tensor(encode(test_text_shakespeare), dtype=torch.long)

# Data loader for test datasets
def get_test_batch(data):
    ix = torch.randint(len(data) - block_size, (batch_size,))
    x = torch.stack([data[i:i+block_size] for i in ix])
    y = torch.stack([data[i+1:i+block_size+1] for i in ix])
    return x.to(device), y.to(device)

@torch.no_grad()
def calculate_test_loss(data):
    model.eval()
    losses = torch.zeros(eval_iters)
    for i in range(eval_iters):
        X, Y = get_test_batch(data)
        _, loss = model(X, Y)
        losses[i] = loss.item()
    return losses.mean().item()

# Define the model (use your best configuration from part i)
class Head(nn.Module):
    def __init__(self, head_size):
        super().__init__()
        self.key = nn.Linear(n_embd, head_size)
        self.query = nn.Linear(n_embd, head_size)
        self.value = nn.Linear(n_embd, head_size)
        self.register_buffer('tril', torch.tril(torch.ones(block_size, block_size)))

        self.dropout = nn.Dropout(dropout)

    def forward(self, x):
        B, T, C = x.shape
        k, q, v = self.key(x), self.query(x), self.value(x)
        wei = q @ k.transpose(-2, -1) * k.shape[-1]**-0.5
        wei = wei.masked_fill(self.tril[:T, :T] == 0, float('-inf'))
        wei = F.softmax(wei, dim=-1)
        wei = self.dropout(wei)
        return wei @ v

class MultiHeadAttention(nn.Module):
    def __init__(self, num_heads, head_size):
        super().__init__()
        self.heads = nn.ModuleList([Head(head_size) for _ in range(num_heads)])
        self.proj = nn.Linear(num_heads * head_size, n_embd)
        self.dropout = nn.Dropout(dropout)

    def forward(self, x):
        out = torch.cat([h(x) for h in self.heads], dim=-1)
        return self.dropout(self.proj(out))

class FeedFoward(nn.Module):
    def __init__(self, n_embd):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(n_embd, 4 * n_embd),
            nn.ReLU(),
            nn.Linear(4 * n_embd, n_embd),
            nn.Dropout(dropout),
        )

    def forward(self, x):
        return self.net(x)

class Block(nn.Module):
    def __init__(self, n_embd, n_head):
        super().__init__()
        head_size = n_embd // n_head
        self.sa = MultiHeadAttention(n_head, head_size)
        self.ffwd = FeedFoward(n_embd)
        self.ln1 = nn.LayerNorm(n_embd)
        self.ln2 = nn.LayerNorm(n_embd)

    def forward(self, x):
        x = x + self.sa(self.ln1(x))
        x = x + self.ffwd(self.ln2(x))
        return x

class GPTLanguageModel(nn.Module):
    def __init__(self):
        super().__init__()
        self.token_embedding_table = nn.Embedding(vocab_size, n_embd)
        self.position_embedding_table = nn.Embedding(block_size, n_embd)
        self.blocks = nn.Sequential(*[Block(n_embd, n_head) for _ in range(n_layer)])
        self.ln_f = nn.LayerNorm(n_embd)
        self.lm_head = nn.Linear(n_embd, vocab_size)
        self.apply(self._init_weights)

    def _init_weights(self, module):
        if isinstance(module, nn.Linear):
            nn.init.normal_(module.weight, mean=0.0, std=0.02)
            if module.bias is not None:
                nn.init.zeros_(module.bias)
        elif isinstance(module, nn.Embedding):
            nn.init.normal_(module.weight, mean=0.0, std=0.02)

    def forward(self, idx, targets=None):
        B, T = idx.shape
        tok_emb = self.token_embedding_table(idx)
        pos_emb = self.position_embedding_table(torch.arange(T, device=device))
        x = tok_emb + pos_emb
        x = self.blocks(x)
        x = self.ln_f(x)
        logits = self.lm_head(x)

        if targets is None:
            return logits, None

        B, T, C = logits.shape
        logits = logits.view(B * T, C)
        targets = targets.view(B * T)
        loss = F.cross_entropy(logits, targets)
        return logits, loss

# Best model configuration from part (i)
n_embd = 192
n_head = 4
n_layer = 4
dropout = 0.2

# Load the model
model = GPTLanguageModel().to(device)
# Load your model weights here if available
# model.load_state_dict(torch.load('path_to_saved_model.pth'))

# Calculate test losses
child_speech_test_loss = calculate_test_loss(test_data_child_speech)
print(f"Test Loss on Child Speech Dataset: {child_speech_test_loss:.4f}")

shakespeare_test_loss = calculate_test_loss(test_data_shakespeare)
print(f"Test Loss on Shakespeare Dataset: {shakespeare_test_loss:.4f}")
