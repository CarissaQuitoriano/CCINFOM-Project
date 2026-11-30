import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditSchool")
public class EditSchoolServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String url = "jdbc:mysql://localhost:3306/laptops_db";


        int school_id = Integer.parseInt(
                request.getParameter("school_id"));

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            try{
                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String editSQL = "SELECT * FROM school_records WHERE school_id = ?";

                PreparedStatement EditData = conn.prepareStatement(editSQL);

                EditData.setInt(1, school_id);

                ResultSet rs = EditData.executeQuery();

                if (rs.next()) {

                    request.setAttribute("school_id", rs.getInt("school_id"));
                    request.setAttribute("school_name", rs.getString("school_name"));
                    request.setAttribute("location", rs.getString("location"));
                    request.setAttribute("region", rs.getString("region"));
                    request.setAttribute("quantity_devices", rs.getInt("quantity_devices"));
                    request.setAttribute("date_received", rs.getDate("date_received"));

                    request.getRequestDispatcher("/editSchoolRecord.jsp")
                            .forward(request, response);

                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND,
                            "School record not found.");
                }

                rs.close();
                EditData.close();
                conn.close();


            } catch (Exception e) {
                throw new RuntimeException(e);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }




    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        int school_id = Integer.parseInt(
                request.getParameter("school_id"));

        String school_name = request.getParameter("school_name");
        String location = request.getParameter("location");
        String region = request.getParameter("region");

        int quantity_devices = Integer.parseInt(
                request.getParameter("quantity_devices"));

        String date_received = request.getParameter("date_received");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(
                    url, "root", "qwerty");

            String updateSQL = "UPDATE school_records SET school_name = ?, location = ?, region = ?, " +
                    "quantity_devices = ?, date_received = ? WHERE school_id = ?";

            PreparedStatement UpdateData = conn.prepareStatement(updateSQL);

            UpdateData.setString(1, school_name);
            UpdateData.setString(2, location);
            UpdateData.setString(3, region);
            UpdateData.setInt(4, quantity_devices);
            UpdateData.setDate(5, Date.valueOf(date_received));
            UpdateData.setInt(6, school_id);

            UpdateData.executeUpdate();

            UpdateData.close();
            conn.close();

            response.sendRedirect("ViewSchool");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }



}
