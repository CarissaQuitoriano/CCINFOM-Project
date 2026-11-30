import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewDevice")
public class ViewDevicesServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
        throws ServletException, IOException {

        List<Map<String, Object>> devices = new ArrayList<>();

        String url = "jdbc:mysql://localhost:3306/laptops_db";


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try {

                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String deviceSQL = "SELECT * FROM device_records";

                PreparedStatement ViewData = conn.prepareStatement(deviceSQL);

                ResultSet rs = ViewData.executeQuery();

                while (rs.next()) {

                    Map<String, Object> device_records = new HashMap<>();

                    device_records.put("device_id", rs.getInt("device_id"));
                    device_records.put("serial_number", rs.getString("serial_number"));
                    device_records.put("type_device", rs.getString("type_device"));
                    device_records.put("brand", rs.getString("brand"));
                    device_records.put("ram_cap", rs.getInt("ram_cap"));
                    device_records.put("storage", rs.getInt("storage"));
                    device_records.put("processor", rs.getString("processor"));
                    device_records.put("os", rs.getString("os"));
                    device_records.put("date_bought", rs.getDate("date_bought"));
                    device_records.put("warranty_date", rs.getDate("warranty_date"));
                    device_records.put("date_received", rs.getDate("date_received"));
                    device_records.put("school_id", rs.getInt("school_id"));


                    devices.add(device_records);
                }

                rs.close();
                ViewData.close();
                conn.close();


            } catch (Exception e) {
                throw new RuntimeException(e);
            }

            request.setAttribute("devices", devices);

            request.getRequestDispatcher("devices.jsp")
                    .forward(request, response);


        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }


    }


}
