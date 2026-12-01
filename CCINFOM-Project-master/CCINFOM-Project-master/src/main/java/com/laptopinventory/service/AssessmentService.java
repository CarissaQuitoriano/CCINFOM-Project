
package com.laptopinventory.service;

import com.laptopinventory.dao.AssessmentDAO;
import com.laptopinventory.dao.DeviceSpecificationsDAO;
import com.laptopinventory.model.Assessment;
import com.laptopinventory.model.DeviceSpecifications;

import java.sql.SQLException;
import java.time.LocalDate;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class AssessmentService {

    private final AssessmentDAO assessmentDAO;
    private final DeviceSpecificationsDAO deviceSpecificationsDAO;

    public AssessmentService() {
        this.assessmentDAO = new AssessmentDAO();
        this.deviceSpecificationsDAO = new DeviceSpecificationsDAO();
    }

    public boolean assessAndSave(Assessment assessment)
            throws SQLException {

        if (assessment.getNewAssessDate() == null) {
            throw new IllegalArgumentException(
                    "New assessment date is required."
            );
        }

        DeviceSpecifications actual =
                deviceSpecificationsDAO.getSpecificationsByDeviceId(
                        assessment.getDeviceId()
                );

        if (actual == null) {
            throw new IllegalArgumentException(
                    "Device not found: " + assessment.getDeviceId()
            );
        }

        assessment.setPrevAssessDate(
                assessmentDAO.getPreviousAssessmentDate(
                        assessment.getDeviceId(),
                        assessment.getNewAssessDate()
                )
        );

        calculateResult(assessment, actual);

        return assessmentDAO.addAssessment(assessment);
    }

    public boolean assessAndUpdate(Assessment assessment)
            throws SQLException {

        if (assessment.getNewAssessDate() == null) {
            throw new IllegalArgumentException(
                    "New assessment date is required."
            );
        }

        DeviceSpecifications actual =
                deviceSpecificationsDAO.getSpecificationsByDeviceId(
                        assessment.getDeviceId()
                );

        if (actual == null) {
            throw new IllegalArgumentException(
                    "Device not found: " + assessment.getDeviceId()
            );
        }

        LocalDate previousDate = null;

        for (Assessment existing : assessmentDAO.getAllAssessments()) {

            if (existing.getAssessId() == assessment.getAssessId()) {
                continue;
            }

            if (existing.getDeviceId() == assessment.getDeviceId()
                    && existing.getNewAssessDate() != null
                    && existing.getNewAssessDate().isBefore(
                            assessment.getNewAssessDate())) {

                if (previousDate == null
                        || existing.getNewAssessDate().isAfter(previousDate)) {
                    previousDate = existing.getNewAssessDate();
                }
            }
        }

        assessment.setPrevAssessDate(previousDate);

        calculateResult(assessment, actual);

        return assessmentDAO.updateAssessment(assessment);
    }

    private void calculateResult(
            Assessment assessment,
            DeviceSpecifications actual
    ) {

        boolean ramPass =
                actual.getRamCap() >= assessment.getRequiredRamCap();

        boolean storagePass =
                actual.getStorage() >= assessment.getRequiredStorage();

        boolean processorPass =
                isProcessorCompatible(
                        actual.getProcessor(),
                        assessment.getRequiredProcessor()
                );

        boolean osPass =
                isOsCompatible(
                        actual.getOs(),
                        assessment.getRequiredOs()
                );

        assessment.setAssessmentResult(
                ramPass && storagePass && processorPass && osPass
                        ? "Pass" : "Fail"
        );
    }

    public boolean isProcessorCompatible(
            String actualProcessor,
            String requiredProcessor
    ) {

        if (actualProcessor == null || requiredProcessor == null) {
            return false;
        }

        String actual = actualProcessor.toLowerCase().trim();
        String required = requiredProcessor.toLowerCase().trim();

        if (required.contains("intel core")) {
            return actual.contains("intel core")
                    || actual.contains("core ultra");
        }

        if (required.contains("apple m1")) {

            Matcher actualMatcher =
                    Pattern.compile("\\bm\\s*(\\d+)\\b")
                            .matcher(actual);

            Matcher requiredMatcher =
                    Pattern.compile("\\bm\\s*(\\d+)\\b")
                            .matcher(required);

            if (!actualMatcher.find() || !requiredMatcher.find()) {
                return false;
            }

            int actualGeneration =
                    Integer.parseInt(actualMatcher.group(1));

            int requiredGeneration =
                    Integer.parseInt(requiredMatcher.group(1));

            return actualGeneration >= requiredGeneration;
        }

        if (required.contains("amd ryzen")) {
            return actual.contains("ryzen");
        }

        return false;
    }

    public boolean isOsCompatible(
            String actualOs,
            String requiredOs
    ) {

        if (actualOs == null || requiredOs == null) {
            return false;
        }

        String actual = actualOs.toLowerCase().trim();
        String required = requiredOs.toLowerCase().trim();

        if (required.equals("windows 11")) {
            return actual.equals("windows 11");
        }

        if (required.startsWith("macos")
                || required.startsWith("mac os")) {

            Matcher actualMatcher =
                    Pattern.compile("(\\d+(?:\\.\\d+)*)")
                            .matcher(actual);

            Matcher requiredMatcher =
                    Pattern.compile("(\\d+(?:\\.\\d+)*)")
                            .matcher(required);

            if (!actualMatcher.find() || !requiredMatcher.find()) {
                return false;
            }

            String[] actualParts =
                    actualMatcher.group(1).split("\\.");

            String[] requiredParts =
                    requiredMatcher.group(1).split("\\.");

            int length = Math.max(
                    actualParts.length,
                    requiredParts.length
            );

            for (int i = 0; i < length; i++) {

                int actualPart = i < actualParts.length
                        ? Integer.parseInt(actualParts[i]) : 0;

                int requiredPart = i < requiredParts.length
                        ? Integer.parseInt(requiredParts[i]) : 0;

                if (actualPart > requiredPart) {
                    return true;
                }

                if (actualPart < requiredPart) {
                    return false;
                }
            }

            return true;
        }

        return false;
    }
}
