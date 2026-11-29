import java.util.*;
import java.sql.*;
import java.sql.DriverManager;

public class Main {
    public static void main(String[] args) {

        int school_id;

        try{

            Connection conn;
            String url = "jdbc:mysql://localhost:3306/laptops_db";
            conn = DriverManager.getConnection(url, "root", "qwerty");
            System.out.println("Database Connected");

            PreparedStatement InsertData = conn.prepareStatement("SELECT MAX(school_id) AS newID FROM school_records");
            ResultSet rst = InsertData.executeQuery();

            while(rst.next()){
                school_id = rst.getInt("newID");
            }

            InsertData = conn.prepareStatement("INSERT INTO school_records (school_name, location, region, quantity_devices, date_received)" +
                    "VALUES (?, ?, ?, ?, ?)");
            //InsertData.setInt(1, school_id);
            InsertData.setString(1, "Maria Integrated School");
            InsertData.setString(2, "Siquijor");
            InsertData.setString(3, "Region VII");
            InsertData.setInt(4, 70);
            InsertData.setString(5, "2026-11-06");

            InsertData.executeUpdate();



            InsertData = conn.prepareStatement("INSERT INTO device_records (serial_number, type_device, brand, ram_cap, " +
                    "storage, processor, os, date_bought, warranty_date, date_received, school_id)" +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");

            InsertData.setString(1, "7K9M2P4");
            InsertData.setString(2, "Laptop");
            InsertData.setString(3, "Lenovo");
            InsertData.setInt(4, 9);
            InsertData.setInt(5, 256);
            InsertData.setString(6, "Intel Core / Core Ultra");
            InsertData.setString(7, "Windows 11");
            InsertData.setString(8, "2026-10-17");
            InsertData.setString(9, "2028-11-14");
            InsertData.setString(10, "2026-11-06");
            InsertData.setInt(11, 1);

            //InsertData.executeQuery();
            InsertData.executeUpdate();
            InsertData.close();
            conn.close();



        } catch (Exception e) {
            throw new RuntimeException(e);
        }



    }


}