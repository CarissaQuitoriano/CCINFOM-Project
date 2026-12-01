package com.laptopinventory.servlet;

import com.laptopinventory.dao.MaintenanceDAO;
import com.laptopinventory.model.MaintenanceRecord;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {
        "/maintenance",
        "/ViewMaintenance",
        "/AddMaintenance",
        "/EditMaintenance",
        "/DeleteMaintenance"
})
public class MaintenanceServlet extends HttpServlet {

    private MaintenanceDAO maintenanceDAO;

    @Override
    public void init() {
        maintenanceDAO = new MaintenanceDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String path = request.getServletPath();

        try {
            if ("/EditMaintenance".equals(path)) {
                showEditForm(request, response);
            } else {
                showMaintenanceRecords(request, response);
            }
        } catch (Exception e) {
            getServletContext().log("Unable to retrieve maintenance records.", e);
            throw new ServletException("Unable to retrieve maintenance records.", e);
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String path = request.getServletPath();

        try {
            if ("/AddMaintenance".equals(path)) {
                addMaintenance(request);
            } else if ("/EditMaintenance".equals(path)) {
                updateMaintenance(request);
            } else if ("/DeleteMaintenance".equals(path)) {
                deleteMaintenance(request);
            } else {
                String action = request.getParameter("action");
                if ("add".equals(action)) {
                    addMaintenance(request);
                } else if ("update".equals(action)) {
                    updateMaintenance(request);
                } else if ("delete".equals(action)) {
                    deleteMaintenance(request);
                } else {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                            "Invalid maintenance action.");
                    return;
                }
            }

            response.sendRedirect(request.getContextPath() + "/maintenance");

        } catch (IllegalArgumentException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
        } catch (Exception e) {
            getServletContext().log("Maintenance request failed.", e);
            throw new ServletException("Unable to process maintenance request.", e);
        }
    }

    private void showMaintenanceRecords(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        List<MaintenanceRecord> maintenanceRecords =
                maintenanceDAO.filterMaintenance(
                        parseInteger(request.getParameter("device_id")),
                        request.getParameter("status"),
                        request.getParameter("issue_category"),
                        parseSqlDate(request.getParameter("date_checked")),
                        parseInteger(request.getParameter("school_id"))
                );

        List<Map<String, Object>> records = new ArrayList<>();
        for (MaintenanceRecord record : maintenanceRecords) {
            records.add(toMap(record));
        }

        request.setAttribute("records", records);
        request.setAttribute("device_id", request.getParameter("device_id"));
        request.setAttribute("school_id", request.getParameter("school_id"));
        request.setAttribute("status", request.getParameter("status"));
        request.setAttribute("issue_category", request.getParameter("issue_category"));
        request.setAttribute("date_checked", request.getParameter("date_checked"));

        request.getRequestDispatcher("/maintenance.jsp").forward(request, response);
    }

    private void showEditForm(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        int id = parsePositiveInt(request.getParameter("maintenance_id"), "Maintenance ID");
        MaintenanceRecord record = maintenanceDAO.getMaintenanceById(id);

        if (record == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND,
                    "Maintenance record not found.");
            return;
        }

        for (Map.Entry<String, Object> entry : toMap(record).entrySet()) {
            request.setAttribute(entry.getKey(), entry.getValue());
        }

        request.getRequestDispatcher("/editMaintenanceRecord.jsp").forward(request, response);
    }

    private void addMaintenance(HttpServletRequest request) throws Exception {
        MaintenanceRecord record = recordFromRequest(request, 0);
        if (!maintenanceDAO.addMaintenance(record)) {
            throw new ServletException("Maintenance record was not inserted.");
        }
    }

    private void updateMaintenance(HttpServletRequest request) throws Exception {
        int id = parsePositiveInt(request.getParameter("maintenance_id"), "Maintenance ID");
        MaintenanceRecord record = recordFromRequest(request, id);
        if (!maintenanceDAO.updateMaintenance(record)) {
            throw new IllegalArgumentException("Maintenance record was not found or was not updated.");
        }
    }

    private void deleteMaintenance(HttpServletRequest request) throws Exception {
        int id = parsePositiveInt(request.getParameter("maintenance_id"), "Maintenance ID");
        if (!maintenanceDAO.deleteMaintenance(id)) {
            throw new IllegalArgumentException("Maintenance record was not found or was not deleted.");
        }
    }

    private MaintenanceRecord recordFromRequest(
            HttpServletRequest request,
            int maintenanceId
    ) {
        int deviceId = parsePositiveInt(request.getParameter("device_id"), "Device ID");
        LocalDate dateChecked = parseDate(request.getParameter("date_checked"), "Date checked");
        String problem = required(request, "problem_des", "Problem description");
        String category = required(request, "issue_category", "Issue category");
        String status = required(request, "status", "Status");
        LocalDate dateResolved = optionalDate(request.getParameter("date_resolved"), "Date resolved");
        String provider = optional(request.getParameter("tech_service_provider"));
        String remarks = optional(request.getParameter("remarks"));

        if (problem.length() > 255 || provider.length() > 100 || remarks.length() > 100) {
            throw new IllegalArgumentException("One or more text fields exceed their maximum length.");
        }

        return new MaintenanceRecord(
                maintenanceId, deviceId, dateChecked, problem, category, status,
                dateResolved, provider, remarks
        );
    }

    private Map<String, Object> toMap(MaintenanceRecord record) {
        Map<String, Object> row = new LinkedHashMap<>();
        row.put("maintenance_id", record.getMaintenanceId());
        row.put("device_id", record.getDeviceId());
        row.put("date_checked", record.getDateChecked());
        row.put("problem_des", record.getProblemDes());
        row.put("issue_category", record.getIssueCategory());
        row.put("status", record.getStatus());
        row.put("date_resolved", record.getDateResolved());
        row.put("tech_service_provider", record.getTechServiceProvider());
        row.put("remarks", record.getRemarks());
        return row;
    }

    private String required(HttpServletRequest request, String name, String label) {
        String value = request.getParameter(name);
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException(label + " is required.");
        }
        return value.trim();
    }

    private String optional(String value) {
        return value == null ? "" : value.trim();
    }

    private int parsePositiveInt(String value, String label) {
        try {
            int number = Integer.parseInt(value);
            if (number <= 0) throw new NumberFormatException();
            return number;
        } catch (Exception e) {
            throw new IllegalArgumentException(label + " must be a positive number.");
        }
    }

    private Integer parseInteger(String value) {
        if (value == null || value.isBlank()) return null;
        try {
            return Integer.valueOf(value);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Filter values must be valid numbers.");
        }
    }

    private Date parseSqlDate(String value) {
        if (value == null || value.isBlank()) return null;
        try {
            return Date.valueOf(value);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("Date checked filter must be a valid date.");
        }
    }

    private LocalDate parseDate(String value, String label) {
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException(label + " is required.");
        }
        try {
            return LocalDate.parse(value);
        } catch (Exception e) {
            throw new IllegalArgumentException(label + " must be a valid date.");
        }
    }

    private LocalDate optionalDate(String value, String label) {
        if (value == null || value.isBlank()) return null;
        try {
            return LocalDate.parse(value);
        } catch (Exception e) {
            throw new IllegalArgumentException(label + " must be a valid date.");
        }
    }
}
