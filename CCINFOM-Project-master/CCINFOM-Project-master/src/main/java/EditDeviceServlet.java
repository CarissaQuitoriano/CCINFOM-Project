import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditDevice")
public class EditDeviceServlet extends HttpServlet{
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException{

        String url = "jdbc:mysql://localhost:3306/laptops_db";
        int device_id = Integer.parseInt(
                request.getParameter("device_id"));

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            try{
                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String editSQL = "SELECT * FROM device_records WHERE device_id = ?";

                PreparedStatement EditData = conn.prepareStatement(editSQL);

                EditData.setInt(1, device_id);

                ResultSet rs = EditData.executeQuery();
                if (rs.next()) {

                    request.setAttribute("device_id", rs.getInt("device_id"));
                    request.setAttribute("serial_number", rs.getString("serial_number"));
                    request.setAttribute("type_device", rs.getString("type_device"));
                    request.setAttribute("brand", rs.getString("brand"));
                    request.setAttribute("ram_cap", rs.getInt("ram_cap"));
                    request.setAttribute("storage", rs.getInt("storage"));
                    request.setAttribute("processor", rs.getString("processor"));
                    request.setAttribute("os", rs.getString("os"));
                    request.setAttribute("date_bought", rs.getDate("date_bought"));
                    request.setAttribute("warranty_date", rs.getDate("warranty_date"));
                    request.setAttribute("date_received", rs.getDate("date_received"));
                    request.setAttribute("school_id", rs.getInt("school_id"));

                    request.getRequestDispatcher("/editDeviceRecord.jsp")
                            .forward(request, response);

                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                            "Device record not found.");
                }

                rs.close();
                EditData.close();
                conn.close();

            } catch (Exception e) {
                throw new RuntimeException(e);
            }

        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }


    }




    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        int device_id = Integer.parseInt(
                request.getParameter("device_id"));


        String serial_number = request.getParameter("serial_number");
        String type_device = request.getParameter("type_device");
        String brand = request.getParameter("brand");

        int ram_cap = Integer.parseInt(request.getParameter("ram_cap"));
        int storage = Integer.parseInt(request.getParameter("storage"));
        int school_id = Integer.parseInt(request.getParameter("school_id"));

        String processor = request.getParameter("processor");
        String os = request.getParameter("os");
        String date_bought = request.getParameter("date_bought");
        String warranty_date = request.getParameter("warranty_date");
        String date_received = request.getParameter("date_received");


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    url, "root", "qwerty");

            String updateSQL = "UPDATE device_records SET serial_number = ?, type_device = ?, brand = ?, " +
                    "ram_cap = ?, storage = ?, processor = ?, os = ?,  date_bought = ?," +
                    "warranty_date = ?, date_received = ?, school_id = ? WHERE device_id = ?";

            PreparedStatement UpdateData = conn.prepareStatement(updateSQL);

            UpdateData.setString(1, serial_number);
            UpdateData.setString(2, type_device);
            UpdateData.setString(3, brand);
            UpdateData.setInt(4, ram_cap);
            UpdateData.setInt(5, storage);
            UpdateData.setString(6, processor);
            UpdateData.setString(7, os);
            UpdateData.setString(8, date_bought);
            UpdateData.setString(9, warranty_date);
            UpdateData.setString(10, date_received);
            UpdateData.setInt(11, school_id);
            UpdateData.setInt(12, device_id);


            UpdateData.executeUpdate();

            UpdateData.close();
            conn.close();

            response.sendRedirect("ViewDevice");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
