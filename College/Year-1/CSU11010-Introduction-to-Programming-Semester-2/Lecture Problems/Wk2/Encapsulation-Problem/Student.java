// Encapsulation - problem

public class Student
{
    public int age;

    public static void main(String[] args)
    {
        Student s = new Student();
        s.age = 21;

        Student s2 = new Student();
        s2.age = -1;
    }
}