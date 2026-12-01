package com.laptopinventory.dao;

import com.laptopinventory.config.DBConnection;
import com.laptopinventory.model.DeviceSpecifications;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class DeviceSpecificationsDAO {

    public DeviceSpecifications getSpecificationsByDeviceId(
            int deviceId
    ) throws SQLException {

        String sql = """
                SELECT device_id, ram_cap, storage, processor, os
                FROM device_records
                WHERE device_id = ?
                """;

        try (
                Connection connection = DBConnection.getConnection();
                PreparedStatement statement =
                        connection.prepareStatement(sql)
        ) {

            statement.setInt(1, deviceId);

            try (ResultSet resultSet = statement.executeQuery()) {

                if (resultSet.next()) {

                    return new DeviceSpecifications(
                            resultSet.getInt("device_id"),
                            resultSet.getInt("ram_cap"),
                            resultSet.getInt("storage"),
                            resultSet.getString("processor"),
                            resultSet.getString("os")
                    );
                }
            }
        }

        return null;
    }
}
