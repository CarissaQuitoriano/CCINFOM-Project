<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title> Device Records </title>
</head>
<body>

    <h2> Recorded Devices </h2>
 <table border="1">

        <tr>
            <th> Device ID </th>
            <th> Serial Number</th>
            <th> Type of Device </th>
            <th> Brand </th>
            <th> RAM Capacity </th>
            <th> Storage </th>
            <th> Processor </th>
            <th> OS </th>
            <th> Date Bought </th>
            <th> Warranty Date </th>
            <th> Date Received </th>
            <th> School ID </th>
        </tr>

        <%
            List<Map<String, Object>> devices =
                (List<Map<String, Object>>) request.getAttribute("devices");

            for (Map<String, Object> device : devices) {
        %>

        <tr>
            <td><%= device.get("device_id") %></td>
            <td><%= device.get("serial_number") %></td>
            <td><%= device.get("type_device") %></td>
            <td><%= device.get("brand") %></td>
            <td><%= device.get("ram_cap") %></td>
            <td><%= device.get("storage") %></td>
            <td><%= device.get("processor") %></td>
            <td><%= device.get("os") %></td>
            <td><%= device.get("date_bought") %></td>
            <td><%= device.get("warranty_date") %></td>
            <td><%= device.get("date_received") %></td>
            <td><%= device.get("school_id") %></td>


        <td>

            <form action="EditDevice" method="get">
                <input type="hidden" name="device_id"
                       value="<%= device.get("device_id") %>">

                <button type="submit">Edit</button>
            </form>

            <form action="DeleteDevice" method="post"
                  onsubmit="return confirm('Delete this device?');">

                <input type="hidden" name="device_id"
                       value="<%= device.get("device_id") %>">

                <button type="submit">Delete</button>
            </form>

        </td>
        </tr>

        <%
            }
        %>

    </table>

</body>
</html>