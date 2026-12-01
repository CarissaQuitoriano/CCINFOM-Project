import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDevice")
public class DeleteDeviceServlet extends HttpServlet{
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        int device_id = Integer.parseInt(
                request.getParameter("device_id"));


        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

            try{
                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String deleteSQL = "DELETE FROM device_records WHERE device_id = ?";


                PreparedStatement DeleteData = conn.prepareStatement(deleteSQL);

                DeleteData.setInt(1,device_id);

                DeleteData.executeUpdate();
                DeleteData.close();
                conn.close();

                response.sendRedirect("ViewDevice");


            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }

    }


}
