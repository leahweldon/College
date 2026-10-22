// Beta.java:6: error: iamprivate has private access in Alpha
//      a.iamprivate = 10;

public class Beta
{
    public static void main(String[] args)
    {
        Alpha a = new Alpha();
        a.iamprivate = 10;
    }
}