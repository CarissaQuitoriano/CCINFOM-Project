
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Device Receiving Report</title>
</head>
<body>

<h2>Device Receiving Report</h2>

<form action="DeviceReport" method="get">

    <label>Start Date:</label>
    <input type="date" name="start_date"
           value="<%= request.getAttribute("start_date") != null
               ? request.getAttribute("start_date") : "" %>"
           required>

    <br><br>

    <label>End Date:</label>
    <input type="date" name="end_date"
           value="<%= request.getAttribute("end_date") != null
               ? request.getAttribute("end_date") : "" %>"
           required>

    <br><br>

    <button type="submit">Generate Report</button>

</form>

<hr>

<%
    String error = (String) request.getAttribute("error");

    if (error != null) {
%>
    <p style="color:red;"><%= error %></p>
<%
    }

    List<Map<String, Object>> report =
        (List<Map<String, Object>>) request.getAttribute("report");

    if (report != null) {

        if (report.isEmpty()) {
%>
            <p>No device records found for the selected dates.</p>
<%
        } else {
%>

    <h3>Device Report Results</h3>

    <p>
        Date Period:
        <%= request.getAttribute("start_date") %>
        to
        <%= request.getAttribute("end_date") %>
    </p>

    <table border="1" cellpadding="8">
        <tr>
            <th>School ID</th>
            <th>School Name</th>
            <th>Total Devices Received by School</th>
            <th>Device ID</th>
            <th>Serial Number</th>
            <th>Type of Device</th>
            <th>Brand</th>
            <th>Date Received</th>
        </tr>

        <%
            for (Map<String, Object> row : report) {
        %>

        <tr>
            <td><%= row.get("school_id") %></td>
            <td><%= row.get("school_name") %></td>
            <td><%= row.get("total_devices_received_by_school") %></td>
            <td><%= row.get("device_id") %></td>
            <td><%= row.get("serial_number") %></td>
            <td><%= row.get("type_device") %></td>
            <td><%= row.get("brand") %></td>
            <td><%= row.get("date_received") %></td>
        </tr>

        <%
            }
        %>

    </table>

<%
        }
    }
%>

</body>
</html>
