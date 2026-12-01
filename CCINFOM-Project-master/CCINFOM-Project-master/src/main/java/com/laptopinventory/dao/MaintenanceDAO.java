
package com.laptopinventory.dao;

import com.laptopinventory.config.DBConnection;
import com.laptopinventory.model.MaintenanceRecord;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MaintenanceDAO {

    // add maintenance record
    public boolean addMaintenance(MaintenanceRecord record)
            throws SQLException {

        String sql = """
            INSERT INTO maintain_records
            (device_id, date_checked, problem_des,
             issue_category, status, date_resolved,
             tech_service_provider, remarks)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, record.getDeviceId());
            stmt.setDate(2, Date.valueOf(record.getDateChecked()));
            stmt.setString(3, record.getProblemDes());
            stmt.setString(4, record.getIssueCategory());
            stmt.setString(5, record.getStatus());

            if (record.getDateResolved() != null) {
                stmt.setDate(6, Date.valueOf(record.getDateResolved()));
            } else {
                stmt.setNull(6, Types.DATE);
            }

            stmt.setString(7, record.getTechServiceProvider());
            stmt.setString(8, record.getRemarks());

            return stmt.executeUpdate() > 0;
        }
    }

    // get one maintenance record
    public MaintenanceRecord getMaintenanceById(int id)
            throws SQLException {

        String sql = """
            SELECT * FROM maintain_records
            WHERE maintenance_id = ?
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

    // get all maintenance records
    public List<MaintenanceRecord> getAllMaintenance()
            throws SQLException {

        List<MaintenanceRecord> records = new ArrayList<>();

        String sql = """
            SELECT * FROM maintain_records
            ORDER BY maintenance_id
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                records.add(mapResultSet(rs));
            }
        }

        return records;
    }

    // update maintenance record
    public boolean updateMaintenance(MaintenanceRecord record)
            throws SQLException {

        String sql = """
            UPDATE maintain_records
            SET device_id = ?,
                date_checked = ?,
                problem_des = ?,
                issue_category = ?,
                status = ?,
                date_resolved = ?,
                tech_service_provider = ?,
                remarks = ?
            WHERE maintenance_id = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, record.getDeviceId());
            stmt.setDate(2, Date.valueOf(record.getDateChecked()));
            stmt.setString(3, record.getProblemDes());
            stmt.setString(4, record.getIssueCategory());
            stmt.setString(5, record.getStatus());

            if (record.getDateResolved() != null) {
                stmt.setDate(6, Date.valueOf(record.getDateResolved()));
            } else {
                stmt.setNull(6, Types.DATE);
            }

            stmt.setString(7, record.getTechServiceProvider());
            stmt.setString(8, record.getRemarks());
            stmt.setInt(9, record.getMaintenanceId());

            return stmt.executeUpdate() > 0;
        }
    }

    // delete maintenance record
    public boolean deleteMaintenance(int id)
            throws SQLException {

        String sql = """
            DELETE FROM maintain_records
            WHERE maintenance_id = ?
            """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);

            return stmt.executeUpdate() > 0;
        }
    }

    // filter maintenance records
    public List<MaintenanceRecord> filterMaintenance(
            Integer deviceId,
            String status,
            String issueCategory,
            Date dateChecked,
            Integer schoolId) throws SQLException {

        List<MaintenanceRecord> records = new ArrayList<>();

        StringBuilder sql = new StringBuilder("""
            SELECT m.*
            FROM maintain_records m
            JOIN device_records d
                ON m.device_id = d.device_id
            WHERE 1 = 1
            """);

        List<Object> parameters = new ArrayList<>();

        if (deviceId != null) {
            sql.append(" AND m.device_id = ?");
            parameters.add(deviceId);
        }

        if (status != null && !status.isBlank()) {
            sql.append(" AND m.status = ?");
            parameters.add(status);
        }

        if (issueCategory != null && !issueCategory.isBlank()) {
            sql.append(" AND m.issue_category = ?");
            parameters.add(issueCategory);
        }

        if (dateChecked != null) {
            sql.append(" AND m.date_checked = ?");
            parameters.add(dateChecked);
        }

        if (schoolId != null) {
            sql.append(" AND d.school_id = ?");
            parameters.add(schoolId);
        }

        sql.append(" ORDER BY m.maintenance_id");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt =
                     conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < parameters.size(); i++) {
                stmt.setObject(i + 1, parameters.get(i));
            }

            try (ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    records.add(mapResultSet(rs));
                }
            }
        }

        return records;
    }

    // convert database row into Java object
    private MaintenanceRecord mapResultSet(ResultSet rs)
            throws SQLException {

        Date resolvedDate = rs.getDate("date_resolved");

        return new MaintenanceRecord(
                rs.getInt("maintenance_id"),
                rs.getInt("device_id"),
                rs.getDate("date_checked").toLocalDate(),
                rs.getString("problem_des"),
                rs.getString("issue_category"),
                rs.getString("status"),
                resolvedDate == null
                        ? null : resolvedDate.toLocalDate(),
                rs.getString("tech_service_provider"),
                rs.getString("remarks")
        );
    }
}
