"""Check that every relative link and image in the repository's Markdown files points to a file that exists."""
import re
import sys
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[2]
LINK = re.compile(r'\]\(([^)\s]+)\)|(?:href|src)="([^"]+)"')
SKIP = ('http://', 'https://', 'mailto:', '#')

broken = []
for md in sorted(ROOT.rglob('*.md')):
    if '.git' in md.parts:
        continue
    text = md.read_text(encoding='utf-8', errors='ignore')
    # ignore links inside fenced code blocks
    text = re.sub(r'```.*?```', '', text, flags=re.S)
    for match in LINK.finditer(text):
        target = match.group(1) or match.group(2)
        if target.startswith(SKIP):
            continue
        path = unquote(target.split('#')[0].split('?')[0])
        if path and not (md.parent / path).exists():
            broken.append(f'{md.relative_to(ROOT)}: {target}')

if broken:
    print(f'{len(broken)} broken link(s):')
    print('\n'.join(broken))
    sys.exit(1)
print('All relative links resolve.')
