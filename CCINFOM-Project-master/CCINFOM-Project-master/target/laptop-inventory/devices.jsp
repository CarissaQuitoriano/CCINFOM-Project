<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String pageTitle = "Device Records";
    String activePage = "devices";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<%
    List<Map<String, Object>> devices = (List<Map<String, Object>>) request.getAttribute("devices");
    if (devices == null) {
        // Opened the .jsp directly: go through the servlet so the data gets loaded.
        response.sendRedirect("ViewDevice");
        return;
    }
%>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
    <h1 class="h3 mb-0">Device Records</h1>
    <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#add-modal">
        Add device
    </button>
</div>

<div class="card shadow-sm">
    <div class="card-header bg-body d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span><span id="count"><%= devices.size() %></span> record(s)</span>
        <input type="search" id="search" class="form-control w-auto" placeholder="Search devices"
               aria-label="Search devices">
    </div>
    <div class="table-responsive">
        <table class="table table-striped table-hover mb-0">
            <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Serial no.</th>
                    <th scope="col">Type</th>
                    <th scope="col">Brand</th>
                    <th scope="col">RAM (GB)</th>
                    <th scope="col">Storage (GB)</th>
                    <th scope="col">Processor</th>
                    <th scope="col">OS</th>
                    <th scope="col">Bought</th>
                    <th scope="col">Warranty</th>
                    <th scope="col">Received</th>
                    <th scope="col">School ID</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> device : devices) { %>
                <tr data-row>
                    <td data-search><%= esc(device.get("device_id")) %></td>
                    <td data-search><%= esc(device.get("serial_number")) %></td>
                    <td data-search><%= esc(device.get("type_device")) %></td>
                    <td data-search><%= esc(device.get("brand")) %></td>
                    <td data-search><%= esc(device.get("ram_cap")) %></td>
                    <td data-search><%= esc(device.get("storage")) %></td>
                    <td data-search><%= esc(device.get("processor")) %></td>
                    <td data-search><%= esc(device.get("os")) %></td>
                    <td data-search><%= esc(device.get("date_bought")) %></td>
                    <td data-search><%= esc(device.get("warranty_date")) %></td>
                    <td data-search><%= esc(device.get("date_received")) %></td>
                    <td data-search><%= esc(device.get("school_id")) %></td>
                    <td class="text-nowrap">
                        <form action="EditDevice" method="get" class="d-inline">
                            <input type="hidden" name="device_id" value="<%= esc(device.get("device_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-primary">Edit</button>
                        </form>
                        <form action="DeleteDevice" method="post" class="d-inline"
                              onsubmit="return confirm('Delete this device?');">
                            <input type="hidden" name="device_id" value="<%= esc(device.get("device_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% if (devices.isEmpty()) { %>
        <p class="text-center text-body-secondary my-4">No records yet.</p>
    <% } %>
    <p id="no-match" class="d-none text-center text-body-secondary my-4">No matching records.</p>
</div>

<!-- Add device popup -->
<div class="modal fade" id="add-modal" tabindex="-1" aria-labelledby="add-title" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title h5" id="add-title">Add device</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="add-form" action="AddDevice" method="post" class="row g-3">
                    <div class="col-md-6">
                        <label for="serial_number" class="form-label">Serial number</label>
                        <input type="text" class="form-control" id="serial_number" name="serial_number" maxlength="100" required>
                    </div>
                    <div class="col-md-6">
                        <label for="type_device" class="form-label">Type of device</label>
                        <input type="text" class="form-control" id="type_device" name="type_device" maxlength="60" required>
                    </div>
                    <div class="col-md-6">
                        <label for="brand" class="form-label">Brand</label>
                        <input type="text" class="form-control" id="brand" name="brand" maxlength="45" required>
                    </div>
                    <div class="col-md-6">
                        <label for="school_id" class="form-label">School ID</label>
                        <input type="number" class="form-control" id="school_id" name="school_id" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="ram_cap" class="form-label">RAM capacity (GB)</label>
                        <input type="number" class="form-control" id="ram_cap" name="ram_cap" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="storage" class="form-label">Storage (GB)</label>
                        <input type="number" class="form-control" id="storage" name="storage" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="processor" class="form-label">Processor</label>
                        <input type="text" class="form-control" id="processor" name="processor" maxlength="45" required>
                    </div>
                    <div class="col-md-6">
                        <label for="os" class="form-label">Operating system</label>
                        <input type="text" class="form-control" id="os" name="os" maxlength="45" required>
                    </div>
                    <div class="col-md-4">
                        <label for="date_bought" class="form-label">Date bought</label>
                        <input type="date" class="form-control" id="date_bought" name="date_bought" required>
                    </div>
                    <div class="col-md-4">
                        <label for="warranty_date" class="form-label">Warranty expiry</label>
                        <input type="date" class="form-control" id="warranty_date" name="warranty_date" required>
                    </div>
                    <div class="col-md-4">
                        <label for="date_received" class="form-label">Date received</label>
                        <input type="date" class="form-control" id="date_received" name="date_received" required>
                    </div>
                    <div class="col-12">
                        <div id="add-error" class="alert alert-danger d-none" role="alert"></div>
                        <button type="submit" class="btn btn-primary">Save</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
