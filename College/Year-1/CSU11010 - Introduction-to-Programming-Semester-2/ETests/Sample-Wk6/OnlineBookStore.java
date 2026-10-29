import java.io.BufferedReader;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Scanner;

public class OnlineBookStore {
    public static final int ISBN_INDEX = 0;
    public static final int TITLE_INDEX = 1;
    public static final int AUTHOR_INDEX = 2;
    public static final int PUBLISHER_INDEX = 3;
    public static final int PUBLISHER_YEAR_INDEX = 4;
    public static final int QUANTITY_INDEX = 5;
    public static final int PRICE_INDEX = 6;

    public static void main(String[] args) {
        ArrayList<Book> bookList = new ArrayList<Book>();

        try (FileReader fileReader = new FileReader("books.txt");
             BufferedReader bufferedReader = new BufferedReader(fileReader)) {
            String bookLine;
            while ((bookLine = bufferedReader.readLine()) != null) {
                String[] bookData = bookLine.split(", ");
                if (bookData.length < 7) {
                    continue;
                }

                Book book = new Book(
                    bookData[ISBN_INDEX],
                    bookData[TITLE_INDEX],
                    bookData[AUTHOR_INDEX],
                    bookData[PUBLISHER_INDEX],
                    Integer.parseInt(bookData[PUBLISHER_YEAR_INDEX]),
                    Integer.parseInt(bookData[QUANTITY_INDEX]),
                    Double.parseDouble(bookData[PRICE_INDEX])
                );
                bookList.add(book);
            }
        } catch (FileNotFoundException e) {
            System.out.println("Could not find books.txt");
            return;
        } catch (IOException | NumberFormatException e) {
            System.out.println("Could not read the book data: " + e.getMessage());
            return;
        }

        printBookDetails(bookList);
        purchaseBook(bookList);
    }

    public static void printBookDetails(ArrayList<Book> bookList) {
        for (Book book : bookList) {
            System.out.println(book);
        }
    }

    public static Book getBook(ArrayList<Book> bookList, String title) {
        for (Book book : bookList) {
            if (book.getTitle().equalsIgnoreCase(title.trim())) {
                return book;
            }
        }
        return null;
    }

    public static void topUpCard(ChargeCard card, double amount) {
        if (amount > 0) {
            card.topUpFunds(amount);
        }
    }

    public static void purchaseBook(ArrayList<Book> bookList) {
        Scanner input = new Scanner(System.in);
        ChargeCard card = new ChargeCard();

        double amount = 0;
        while (amount <= 0) {
            System.out.print("Enter the amount to add to your charge card: ");
            if (input.hasNextDouble()) {
                amount = input.nextDouble();
                input.nextLine();
            } else {
                input.nextLine();
            }
        }
        topUpCard(card, amount);

        while (true) {
            System.out.print("Enter a book title to purchase (or 'quit'): ");
            String title = input.nextLine().trim();
            if (title.equalsIgnoreCase("quit")) {
                break;
            }

            Book book = getBook(bookList, title);
            if (book == null) {
                System.out.println("Book not found.");
                continue;
            }
            if (book.getQuantity() <= 0) {
                System.out.println("That book is out of stock.");
                continue;
            }
            if (card.getFunds() < book.getPrice()) {
                System.out.println("Insufficient funds.");
                continue;
            }

            card.removeFunds(book.getPrice());
            book.setQuantity(book.getQuantity() - 1);
            System.out.printf("Book purchased. Remaining funds: %.2f%n", card.getFunds());
        }
    }
}
