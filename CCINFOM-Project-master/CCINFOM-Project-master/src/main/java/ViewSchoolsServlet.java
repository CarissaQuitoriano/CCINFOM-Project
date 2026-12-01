import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewSchool")
public class ViewSchoolsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        List<Map<String, Object>> schools = new ArrayList<>();

        String url = "jdbc:mysql://localhost:3306/laptops_db";


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try {


                Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87");

                String schoolSQL = "SELECT * FROM school_records";

                PreparedStatement ViewData = conn.prepareStatement(schoolSQL);

                ResultSet rs = ViewData.executeQuery();

                while (rs.next()) {

                    Map<String, Object> school_records = new HashMap<>();

                    school_records.put("school_id", rs.getInt("school_id"));
                    school_records.put("school_name", rs.getString("school_name"));
                    school_records.put("location", rs.getString("location"));
                    school_records.put("region", rs.getString("region"));
                    school_records.put("quantity_devices", rs.getInt("quantity_devices"));
                    school_records.put("date_received", rs.getDate("date_received"));

                    schools.add(school_records);
                }

                rs.close();
                ViewData.close();
                conn.close();

            } catch (SQLException e) {
                throw new ServletException(e);
            }

            request.setAttribute("schools", schools);

            request.getRequestDispatcher("schools.jsp")
                    .forward(request, response);
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        }
    }
}
