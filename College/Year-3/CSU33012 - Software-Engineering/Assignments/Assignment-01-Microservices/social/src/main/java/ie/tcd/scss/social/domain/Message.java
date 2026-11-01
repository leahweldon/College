package ie.tcd.scss.social.domain;

import jakarta.persistence.*;

@Entity
@Table(name = "messages")
public class Message {

    @Id
    @Column(name = "message_key", nullable = false, unique = true)
    private String messageKey;

    @Column(name = "title", nullable = false)
    private String title;

    @Column(name = "body", nullable = false, length = 500)
    private String body;

    // Default constructor (required by JPA)
    public Message() {
    }

    // Parameterized constructor
    public Message(String messageKey, String title, String body) {
        this.messageKey = messageKey;
        this.title = title;
        this.body = body;
    }

    // Getters and setters
    public String getMessageKey() {
        return messageKey;
    }

    public void setMessageKey(String messageKey) {
        this.messageKey = messageKey;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getBody() {
        return body;
    }

    public void setBody(String body) {
        this.body = body;
    }

    @Override
    public String toString() {
        return "Message{" +
                "messageKey='" + messageKey + '\'' +
                ", title='" + title + '\'' +
                ", body='" + body + '\'' +
                '}';
    }
}
