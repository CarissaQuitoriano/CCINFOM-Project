import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteSchool")
public class DeleteSchoolServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
        throws ServletException, IOException {

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        int school_id = Integer.parseInt(
                request.getParameter("school_id"));

        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

            try{
                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String checkSQL =
                        "SELECT COUNT(*) FROM device_records WHERE school_id = ?";

                PreparedStatement CheckData =
                        conn.prepareStatement(checkSQL);

                CheckData.setInt(1, school_id);

                ResultSet rs = CheckData.executeQuery();

                if (rs.next() && rs.getInt(1) > 0) {

                    rs.close();
                    CheckData.close();
                    conn.close();

                    response.sendRedirect("ViewSchool?error=hasDevices");
                    return;
                }

                rs.close();
                CheckData.close();


                String deleteSQL = "DELETE FROM school_records WHERE school_id = ?";


                PreparedStatement DeleteData = conn.prepareStatement(deleteSQL);

                DeleteData.setInt(1,school_id);

                DeleteData.executeUpdate();
                DeleteData.close();
                conn.close();

                response.sendRedirect("ViewSchool");

            } catch (Exception e) {
                throw new RuntimeException(e);
            }

        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }

    }

}
