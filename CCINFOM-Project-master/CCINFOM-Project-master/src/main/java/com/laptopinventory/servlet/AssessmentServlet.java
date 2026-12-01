package com.laptopinventory.servlet;

import com.laptopinventory.dao.AssessmentDAO;
import com.laptopinventory.model.Assessment;
import com.laptopinventory.service.AssessmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {
        "/ViewAssessment",
        "/AddAssessment",
        "/EditAssessment",
        "/DeleteAssessment"
})
public class AssessmentServlet extends HttpServlet {

    private final AssessmentDAO assessmentDAO = new AssessmentDAO();
    private final AssessmentService assessmentService =
            new AssessmentService();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String path = request.getServletPath();

        try {
            if (path.equals("/ViewAssessment")) {
                viewAssessments(request, response);

            } else if (path.equals("/EditAssessment")) {
                viewAssessmentForEdit(request, response);

            } else {
                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Page not found."
                );
            }

        } catch (Exception e) {
            throw new ServletException("Unable to process assessment request.", e);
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
            if (path.equals("/AddAssessment")) {
                addAssessment(request, response);

            } else if (path.equals("/EditAssessment")) {
                editAssessment(request, response);

            } else if (path.equals("/DeleteAssessment")) {
                deleteAssessment(request, response);

            } else {
                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Page not found."
                );
            }

        } catch (IllegalArgumentException e) {
            sendError(response, HttpServletResponse.SC_BAD_REQUEST,
                    e.getMessage());

        } catch (Exception e) {
            getServletContext().log(
                    "Assessment request failed.", e
            );

            sendError(
                    response,
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to process assessment. Please check the submitted values."
            );
        }
    }

    private void viewAssessments(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        List<Assessment> assessments =
                assessmentDAO.getAllAssessments();

        List<Map<String, Object>> records = new ArrayList<>();

        for (Assessment assessment : assessments) {
            records.add(toMap(assessment));
        }

        request.setAttribute("records", records);

        request.getRequestDispatcher("/assessments.jsp")
                .forward(request, response);
    }

    private void viewAssessmentForEdit(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        int assessId = parsePositiveInt(
                request.getParameter("assess_id"),
                "Assessment ID"
        );

        Assessment assessment =
                assessmentDAO.getAssessmentById(assessId);

        if (assessment == null) {
            response.sendError(
                    HttpServletResponse.SC_NOT_FOUND,
                    "Assessment not found."
            );
            return;
        }

        Map<String, Object> record = toMap(assessment);

        for (Map.Entry<String, Object> entry : record.entrySet()) {
            request.setAttribute(entry.getKey(), entry.getValue());
        }

        request.getRequestDispatcher("/editAssessmentRecord.jsp")
                .forward(request, response);
    }

    private void addAssessment(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        Assessment assessment = createAssessmentFromRequest(request);

        boolean saved = assessmentService.assessAndSave(assessment);

        if (!saved) {
            sendError(
                    response,
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Assessment could not be saved."
            );
            return;
        }

        sendSuccess(response, "Assessment added successfully.");
    }

    private void editAssessment(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        int assessId = parsePositiveInt(
                request.getParameter("assess_id"),
                "Assessment ID"
        );

        Assessment existing =
                assessmentDAO.getAssessmentById(assessId);

        if (existing == null) {
            sendError(
                    response,
                    HttpServletResponse.SC_NOT_FOUND,
                    "Assessment not found."
            );
            return;
        }

        Assessment updated = createAssessmentFromRequest(request);
        updated.setAssessId(assessId);

        boolean saved = assessmentService.assessAndUpdate(updated);

        if (!saved) {
            sendError(
                    response,
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Assessment could not be updated."
            );
            return;
        }

        response.sendRedirect(
                request.getContextPath() + "/ViewAssessment"
        );
    }

    private void deleteAssessment(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws Exception {

        int assessId = parsePositiveInt(
                request.getParameter("assess_id"),
                "Assessment ID"
        );

        boolean deleted = assessmentDAO.deleteAssessment(assessId);

        if (!deleted) {
            sendError(
                    response,
                    HttpServletResponse.SC_NOT_FOUND,
                    "Assessment not found or could not be deleted."
            );
            return;
        }

        response.sendRedirect(
                request.getContextPath() + "/ViewAssessment"
        );
    }

    private Assessment createAssessmentFromRequest(
            HttpServletRequest request
    ) {

        int deviceId = parsePositiveInt(
                request.getParameter("device_id"),
                "Device ID"
        );

        LocalDate newDate;

        try {
            newDate = LocalDate.parse(
                    requiredParameter(request, "newAssess_date")
            );
        } catch (Exception e) {
            throw new IllegalArgumentException(
                    "A valid new assessment date is required."
            );
        }

        int requiredRam = parsePositiveInt(
                request.getParameter("required_ram_cap"),
                "Required RAM"
        );

        int requiredStorage = parsePositiveInt(
                request.getParameter("required_storage"),
                "Required storage"
        );

        String requiredProcessor =
                requiredParameter(request, "required_processor");

        String requiredOs =
                requiredParameter(request, "required_os");

        if (requiredProcessor.length() > 60
                || requiredOs.length() > 60) {
            throw new IllegalArgumentException(
                    "Processor and OS requirements must not exceed 60 characters."
            );
        }

        return new Assessment(
                0,
                null,
                newDate,
                deviceId,
                requiredRam,
                requiredStorage,
                requiredProcessor,
                requiredOs,
                "Fail"
        );
    }

    private Map<String, Object> toMap(Assessment assessment) {

        Map<String, Object> record = new LinkedHashMap<>();

        record.put("assess_id", assessment.getAssessId());
        record.put("prevAssess_date", assessment.getPrevAssessDate());
        record.put("newAssess_date", assessment.getNewAssessDate());
        record.put("device_id", assessment.getDeviceId());
        record.put("required_ram_cap", assessment.getRequiredRamCap());
        record.put("required_storage", assessment.getRequiredStorage());
        record.put("required_processor", assessment.getRequiredProcessor());
        record.put("required_os", assessment.getRequiredOs());
        record.put("assessment_result", assessment.getAssessmentResult());

        return record;
    }

    private String requiredParameter(
            HttpServletRequest request,
            String name
    ) {

        String value = request.getParameter(name);

        if (value == null || value.trim().isEmpty()) {
            throw new IllegalArgumentException(
                    name + " is required."
            );
        }

        return value.trim();
    }

    private int parsePositiveInt(String value, String fieldName) {

        try {
            int number = Integer.parseInt(value);

            if (number <= 0) {
                throw new NumberFormatException();
            }

            return number;

        } catch (Exception e) {
            throw new IllegalArgumentException(
                    fieldName + " must be a positive whole number."
            );
        }
    }

    private void sendSuccess(
            HttpServletResponse response,
            String message
    ) throws IOException {

        response.setStatus(HttpServletResponse.SC_OK);
        response.setContentType("text/plain;charset=UTF-8");
        response.getWriter().write(message);
    }

    private void sendError(
            HttpServletResponse response,
            int status,
            String message
    ) throws IOException {

        response.setStatus(status);
        response.setContentType("text/plain;charset=UTF-8");
        response.getWriter().write(message);
    }
}
