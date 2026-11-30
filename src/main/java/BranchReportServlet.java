
import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BranchReport")
public class BranchReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String start_date = request.getParameter("start_date");
        String end_date = request.getParameter("end_date");

        // Only generate the report after dates are submitted
        if (start_date == null || end_date == null ||
                start_date.isEmpty() || end_date.isEmpty()) {

            request.getRequestDispatcher("/branchReport.jsp")
                    .forward(request, response);
            return;
        }

        if (start_date.compareTo(end_date) > 0) {
            request.setAttribute("error",
                    "Start date cannot be later than end date.");

            request.getRequestDispatcher("/branchReport.jsp")
                    .forward(request, response);
            return;
        }

        String url = "jdbc:mysql://localhost:3306/laptops_db";

        String reportSQL =
                "SSELECT s.region, " +
                        "COUNT(DISTINCT s.school_id) AS total_schools_per_region, " +
                        "COUNT(DISTINCT m.maintenance_id) AS total_maintenance_records " +
                        "FROM school_records s " +
                        "LEFT JOIN device_records d ON d.school_id = s.school_id " +
                        "AND d.date_received >= ? " +
                        "AND d.date_received < DATE_ADD(?, INTERVAL 1 DAY) " +
                        "LEFT JOIN maintain_records m ON m.device_id = d.device_id " +
                        "    AND m.date_checked >= ? " +
                        "    AND m.date_checked < DATE_ADD(?, INTERVAL 1 DAY) " +
                        "GROUP BY s.region;";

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

                        row.put("region", rs.getString("region"));
                        row.put("total_schools_per_region",
                                rs.getInt("total_schools_per_region"));
                        row.put("total_maintenance_records",
                                rs.getInt("total_maintenance_records"));
                        report.add(row);
                    }
                }
            }

            request.setAttribute("report", report);
            request.setAttribute("start_date", start_date);
            request.setAttribute("end_date", end_date);

            request.getRequestDispatcher("/branchReport.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}