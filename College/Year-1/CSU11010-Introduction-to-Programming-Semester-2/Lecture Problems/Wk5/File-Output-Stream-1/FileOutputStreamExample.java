// FileOutputStream: Write a single byte

import java.io.FileOutputStream;

public class FileOutputStreamExample
{  
    public static void main(String args[])
    {    
        try
        {    
            FileOutputStream fout = new FileOutputStream("out.txt");    
            fout.write(65);    
            fout.close();    
            System.out.println("success...");    
         }catch(Exception e){System.err.println(e);}    
    }    
} 