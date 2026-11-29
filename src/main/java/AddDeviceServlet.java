
import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddDevice")
public class AddDeviceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");
        response.getWriter().println("AddRecordServlet is working!");
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/plain");


        String url = "jdbc:mysql://localhost:3306/laptops_db";

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(url, "root", "qwerty")) {

                String deviceSQL = "INSERT INTO device_records " +
                        "(serial_number, type_device, brand, ram_cap, storage, " +
                        "processor, os, date_bought, warranty_date, date_received, school_id) " +
                        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

                try (PreparedStatement InsertData = conn.prepareStatement(deviceSQL)) {


                    String serial_number = request.getParameter("serial_number");
                    String type_device = request.getParameter("type_device");
                    String brand = request.getParameter("brand");

                    int ram_cap = Integer.parseInt(request.getParameter("ram_cap"));
                    int storage = Integer.parseInt(request.getParameter("storage"));
                    int school_id = Integer.parseInt(
                            request.getParameter("school_id"));



                    String processor = request.getParameter("processor");
                    String os = request.getParameter("os");
                    String date_bought = request.getParameter("date_bought");
                    String warranty_date = request.getParameter("warranty_date");
                    String date_received = request.getParameter("date_received");

                    InsertData.setString(1, serial_number);
                    InsertData.setString(2, type_device);
                    InsertData.setString(3, brand);
                    InsertData.setInt(4, ram_cap);
                    InsertData.setInt(5, storage);
                    InsertData.setString(6, processor);
                    InsertData.setString(7, os);
                    InsertData.setString(8, date_bought);
                    InsertData.setString(9, warranty_date);
                    InsertData.setString(10, date_received);
                    InsertData.setInt(11, school_id);


                    InsertData.executeUpdate();
                }

                response.getWriter().println("Device record successfully inserted!");


            } catch (Exception e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().println("Error inserting records: " + e.getMessage());
            }
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
    }
}
