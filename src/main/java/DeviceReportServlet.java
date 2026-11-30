
import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeviceReport")
public class DeviceReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String start_date = request.getParameter("start_date");
        String end_date = request.getParameter("end_date");

        // Only generate the report after dates are submitted
        if (start_date == null || end_date == null ||
                start_date.isEmpty() || end_date.isEmpty()) {

            request.getRequestDispatcher("/deviceReport.jsp")
                    .forward(request, response);
            return;
        }

        if (start_date.compareTo(end_date) > 0) {
            request.setAttribute("error",
                    "Start date cannot be later than end date.");

            request.getRequestDispatcher("/deviceReport.jsp")
                    .forward(request, response);
            return;
        }

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        String reportSQL =
                "SELECT s.school_id, s.school_name, " +
                        "COUNT(d.device_id) OVER (PARTITION BY s.school_id) " +
                        "AS total_devices_received_by_school, " +
                        "d.device_id, d.serial_number, d.type_device, " +
                        "d.brand, d.date_received " +
                        "FROM school_records s " +
                        "JOIN device_records d ON d.school_id = s.school_id " +
                        "WHERE d.date_received >= ? " +
                        "AND d.date_received < DATE_ADD(?, INTERVAL 1 DAY) " +
                        "ORDER BY s.school_name, d.date_received";

        List<Map<String, Object>> report = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(
                    url, "root", "qwerty");

                 PreparedStatement ReportData =
                         conn.prepareStatement(reportSQL)) {

                ReportData.setString(1, start_date);
                ReportData.setString(2, end_date);

                try (ResultSet rs = ReportData.executeQuery()) {

                    while (rs.next()) {

                        Map<String, Object> row = new HashMap<>();

                        row.put("school_id", rs.getInt("school_id"));
                        row.put("school_name", rs.getString("school_name"));
                        row.put("total_devices_received_by_school",
                                rs.getInt("total_devices_received_by_school"));
                        row.put("device_id", rs.getInt("device_id"));
                        row.put("serial_number", rs.getString("serial_number"));
                        row.put("type_device", rs.getString("type_device"));
                        row.put("brand", rs.getString("brand"));
                        row.put("date_received", rs.getDate("date_received"));


                        report.add(row);
                    }
                }
            }

            request.setAttribute("report", report);
            request.setAttribute("start_date", start_date);
            request.setAttribute("end_date", end_date);

            request.getRequestDispatcher("/deviceReport.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}

