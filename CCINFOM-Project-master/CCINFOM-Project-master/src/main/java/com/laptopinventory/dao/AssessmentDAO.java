package com.laptopinventory.dao;

import com.laptopinventory.config.DBConnection;
import com.laptopinventory.model.Assessment;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class AssessmentDAO {

    // add assessment
    public boolean addAssessment(Assessment assessment)
            throws SQLException {

        String sql = """
            INSERT INTO reqs_records
            (prevAssess_date, newAssess_date, device_id,
             required_ram_cap, required_storage,
             required_processor, required_os, assessment_result)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            setNullableDate(stmt, 1, assessment.getPrevAssessDate());
            stmt.setDate(2, Date.valueOf(assessment.getNewAssessDate()));
            stmt.setInt(3, assessment.getDeviceId());
            stmt.setInt(4, assessment.getRequiredRamCap());
            stmt.setInt(5, assessment.getRequiredStorage());
            stmt.setString(6, assessment.getRequiredProcessor());
            stmt.setString(7, assessment.getRequiredOs());
            stmt.setString(8, assessment.getAssessmentResult());

            return stmt.executeUpdate() > 0;
        }
    }

    // get one assessment
    public Assessment getAssessmentById(int id)
            throws SQLException {

        String sql = """
            SELECT * FROM reqs_records
            WHERE assess_id = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSet(rs);
                }
            }
        }

        return null;
    }

    // get all assessments
    public List<Assessment> getAllAssessments()
            throws SQLException {

        List<Assessment> assessments = new ArrayList<>();

        String sql = """
            SELECT * FROM reqs_records
            ORDER BY assess_id
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                assessments.add(mapResultSet(rs));
            }
        }

        return assessments;
    }

    // get the most recent assessment date before the new assessment date
    public LocalDate getPreviousAssessmentDate(
            int deviceId,
            LocalDate newAssessmentDate
    ) throws SQLException {

        String sql = """
            SELECT newAssess_date
            FROM reqs_records
            WHERE device_id = ?
              AND newAssess_date < ?
            ORDER BY newAssess_date DESC, assess_id DESC
            LIMIT 1
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, deviceId);
            stmt.setDate(2, Date.valueOf(newAssessmentDate));

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Date previousDate = rs.getDate("newAssess_date");

                    return previousDate == null
                            ? null
                            : previousDate.toLocalDate();
                }
            }
        }

        return null;
    }

    // update assessment
    public boolean updateAssessment(Assessment assessment)
            throws SQLException {

        String sql = """
            UPDATE reqs_records
            SET prevAssess_date = ?,
                newAssess_date = ?,
                device_id = ?,
                required_ram_cap = ?,
                required_storage = ?,
                required_processor = ?,
                required_os = ?,
                assessment_result = ?
            WHERE assess_id = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            setNullableDate(stmt, 1, assessment.getPrevAssessDate());
            stmt.setDate(2, Date.valueOf(assessment.getNewAssessDate()));
            stmt.setInt(3, assessment.getDeviceId());
            stmt.setInt(4, assessment.getRequiredRamCap());
            stmt.setInt(5, assessment.getRequiredStorage());
            stmt.setString(6, assessment.getRequiredProcessor());
            stmt.setString(7, assessment.getRequiredOs());
            stmt.setString(8, assessment.getAssessmentResult());
            stmt.setInt(9, assessment.getAssessId());

            return stmt.executeUpdate() > 0;
        }
    }

    // delete assessment
    public boolean deleteAssessment(int id)
            throws SQLException {

        String sql = """
            DELETE FROM reqs_records
            WHERE assess_id = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            return stmt.executeUpdate() > 0;
        }
    }

    // set a date that may be null
    private void setNullableDate(
            PreparedStatement stmt,
            int parameterIndex,
            LocalDate date
    ) throws SQLException {

        if (date == null) {
            stmt.setNull(parameterIndex, Types.DATE);
        } else {
            stmt.setDate(parameterIndex, Date.valueOf(date));
        }
    }

    // convert database row into Java object
    private Assessment mapResultSet(ResultSet rs)
            throws SQLException {

        Date previousDate = rs.getDate("prevAssess_date");
        Date newDate = rs.getDate("newAssess_date");

        return new Assessment(
                rs.getInt("assess_id"),
                previousDate == null ? null : previousDate.toLocalDate(),
                newDate == null ? null : newDate.toLocalDate(),
                rs.getInt("device_id"),
                rs.getInt("required_ram_cap"),
                rs.getInt("required_storage"),
                rs.getString("required_processor"),
                rs.getString("required_os"),
                rs.getString("assessment_result")
        );
    }
}
