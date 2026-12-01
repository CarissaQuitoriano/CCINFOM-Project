import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddSchool")
public class AddSchoolServlet extends HttpServlet {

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

            try (Connection conn = DriverManager.getConnection(url, "root", "Scratchof_87")) {

                // Insert school record
                String schoolSQL = "INSERT INTO school_records " +
                        "(school_name, location, region, quantity_devices, date_received) " +
                        "VALUES (?, ?, ?, ?, ?)";


                try (PreparedStatement InsertData = conn.prepareStatement(
                        schoolSQL, Statement.RETURN_GENERATED_KEYS)) {

                /*    InsertData.setString(1, "Maria Integrated School");
                    InsertData.setString(2, "Siquijor");
                    InsertData.setString(3, "Region VII");
                    InsertData.setInt(4, 70);
                    InsertData.setString(5, "2026-11-06"); */


                    String school_name = request.getParameter("school_name");
                    String location = request.getParameter("location");
                    String region = request.getParameter("region");

                    int quantity_devices = Integer.parseInt(
                            request.getParameter("quantity_devices")
                    );

                    String date_received = request.getParameter("date_received");

                    InsertData.setString(1, school_name);
                    InsertData.setString(2, location);
                    InsertData.setString(3, region);
                    InsertData.setInt(4, quantity_devices);
                    InsertData.setString(5, date_received);


                    InsertData.executeUpdate();
                    InsertData.close();
                    conn.close();

                }

                response.getWriter().println("School record successfully inserted!");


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

