
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Device Receiving Report</title>
</head>
<body>

<h2>Device Receiving Report</h2>

<form action="BranchReport" method="get">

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
            <p>No branch records found for the selected dates.</p>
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
            <th>Region</th>
            <th>Total Schools per Region/th>
            <th>Total Maintenance Records</th>
        </tr>

        <%
            for (Map<String, Object> row : report) {
        %>

        <tr>
            <td><%= row.get("region") %></td>
            <td><%= row.get("total_schools_per_region") %></td>
            <td><%= row.get("total_maintenance_records") %></td>>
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