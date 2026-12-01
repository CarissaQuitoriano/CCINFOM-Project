<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String pageTitle = "Maintenance Records";
    String activePage = "maintenance";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<%
    // The ViewMaintenance servlet must set a "records" attribute and forward to this page.
    List<Map<String, Object>> records = (List<Map<String, Object>>) request.getAttribute("records");
    if (records == null && hasServlet(application, "/ViewMaintenance")) {
        response.sendRedirect("ViewMaintenance");
        return;
    }
    boolean connected = records != null;
    boolean canAdd = hasServlet(application, "/AddMaintenance");
    if (!connected) records = new ArrayList<>();
%>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
    <h1 class="h3 mb-0">Maintenance Records</h1>
    <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#add-modal">
        Add maintenance record
    </button>
</div>
<% if (!connected) { %>
    <div class="alert alert-warning" role="status">The maintenance records could not be loaded. Please open this page through the Maintenance menu.</div>
<% } %>

<form action="maintenance" method="get" class="card card-body mb-3">
    <div class="row g-2 align-items-end">
        <div class="col-sm-6 col-lg-2">
            <label for="filter-device" class="form-label">Device ID</label>
            <input type="number" min="1" class="form-control" id="filter-device" name="device_id"
                   value="<%= esc(request.getAttribute("device_id")) %>">
        </div>
        <div class="col-sm-6 col-lg-2">
            <label for="filter-school" class="form-label">School ID</label>
            <input type="number" min="1" class="form-control" id="filter-school" name="school_id"
                   value="<%= esc(request.getAttribute("school_id")) %>">
        </div>
        <div class="col-sm-6 col-lg-2">
            <label for="filter-status" class="form-label">Status</label>
            <select class="form-select" id="filter-status" name="status">
                <option value="">All statuses</option>
                <% for (String option : new String[]{"Pending", "In Progress", "Resolved", "Unrepairable"}) { %>
                    <option value="<%= option %>" <%= option.equals(request.getAttribute("status")) ? "selected" : "" %>><%= option %></option>
                <% } %>
            </select>
        </div>
        <div class="col-sm-6 col-lg-2">
            <label for="filter-category" class="form-label">Category</label>
            <select class="form-select" id="filter-category" name="issue_category">
                <option value="">All categories</option>
                <% for (String option : new String[]{"Hardware", "Software", "Battery", "Display", "Network", "Physical Damage", "Other"}) { %>
                    <option value="<%= option %>" <%= option.equals(request.getAttribute("issue_category")) ? "selected" : "" %>><%= option %></option>
                <% } %>
            </select>
        </div>
        <div class="col-sm-6 col-lg-2">
            <label for="filter-date" class="form-label">Date checked</label>
            <input type="date" class="form-control" id="filter-date" name="date_checked"
                   value="<%= esc(request.getAttribute("date_checked")) %>">
        </div>
        <div class="col-sm-6 col-lg-2 d-flex gap-2">
            <button type="submit" class="btn btn-primary flex-grow-1">Filter</button>
            <a href="maintenance" class="btn btn-outline-secondary">Clear</a>
        </div>
    </div>
</form>

<div class="card shadow-sm">
    <div class="card-header bg-body d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span><span id="count"><%= records.size() %></span> record(s)</span>
        <input type="search" id="search" class="form-control w-auto" placeholder="Search records"
               aria-label="Search records">
    </div>
    <div class="table-responsive">
        <table class="table table-striped table-hover mb-0">
            <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">Device ID</th>
                    <th scope="col">Date checked</th>
                    <th scope="col">Problem</th>
                    <th scope="col">Category</th>
                    <th scope="col">Status</th>
                    <th scope="col">Date resolved</th>
                    <th scope="col">Technician</th>
                    <th scope="col">Remarks</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> item : records) { %>
                <tr data-row>
                    <td data-search><%= esc(item.get("maintenance_id")) %></td>
                    <td data-search><%= esc(item.get("device_id")) %></td>
                    <td data-search><%= esc(item.get("date_checked")) %></td>
                    <td data-search><%= esc(item.get("problem_des")) %></td>
                    <td data-search><%= esc(item.get("issue_category")) %></td>
                    <td data-search><%= esc(item.get("status")) %></td>
                    <td data-search><%= esc(item.get("date_resolved")) %></td>
                    <td data-search><%= esc(item.get("tech_service_provider")) %></td>
                    <td data-search><%= esc(item.get("remarks")) %></td>
                    <td class="text-nowrap">
                        <form action="EditMaintenance" method="get" class="d-inline">
                            <input type="hidden" name="maintenance_id" value="<%= esc(item.get("maintenance_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-primary">Edit</button>
                        </form>
                        <form action="DeleteMaintenance" method="post" class="d-inline"
                              onsubmit="return confirm('Delete this maintenance record?');">
                            <input type="hidden" name="maintenance_id" value="<%= esc(item.get("maintenance_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% if (records.isEmpty()) { %>
        <p class="text-center text-body-secondary my-4">No records to show.</p>
    <% } %>
    <p id="no-match" class="d-none text-center text-body-secondary my-4">No matching records.</p>
</div>

<div class="modal fade" id="add-modal" tabindex="-1" aria-labelledby="add-title" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title h5" id="add-title">Add maintenance record</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="add-form" action="AddMaintenance" method="post" class="row g-3">
                    <div class="col-md-6">
                        <label for="device_id" class="form-label">Device ID</label>
                        <input type="number" class="form-control" id="device_id" name="device_id" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="date_checked" class="form-label">Date checked</label>
                        <input type="date" class="form-control" id="date_checked" name="date_checked" required>
                    </div>
                    <div class="col-md-6">
                        <label for="issue_category" class="form-label">Issue category</label>
                        <select class="form-select" id="issue_category" name="issue_category" required>
                            <option value="">Choose…</option>
                            <option value="Hardware">Hardware</option>
                            <option value="Software">Software</option>
                            <option value="Battery">Battery</option>
                            <option value="Display">Display</option>
                            <option value="Network">Network</option>
                            <option value="Physical Damage">Physical Damage</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Maintenance status</label>
                        <select class="form-select" id="status" name="status" required>
                            <option value="">Choose…</option>
                            <option value="Pending">Pending</option>
                            <option value="In Progress">In Progress</option>
                            <option value="Resolved">Resolved</option>
                            <option value="Unrepairable">Unrepairable</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <label for="problem_des" class="form-label">Problem description</label>
                        <textarea class="form-control" id="problem_des" name="problem_des" rows="2" maxlength="255" required></textarea>
                    </div>
                    <div class="col-md-6">
                        <label for="date_resolved" class="form-label">Date resolved</label>
                        <input type="date" class="form-control" id="date_resolved" name="date_resolved">
                    </div>
                    <div class="col-md-6">
                        <label for="tech_service_provider" class="form-label">Technician / service provider</label>
                        <input type="text" class="form-control" id="tech_service_provider" name="tech_service_provider" maxlength="100">
                    </div>
                    <div class="col-12">
                        <label for="remarks" class="form-label">Remarks</label>
                        <textarea class="form-control" id="remarks" name="remarks" rows="2" maxlength="100"></textarea>
                    </div>
                    <div class="col-12">
                        <div id="add-error" class="alert alert-danger d-none" role="alert"></div>
                        <button type="submit" class="btn btn-primary" <%= canAdd ? "" : "disabled" %>>Save</button>
                        <% if (!canAdd) { %>
                            <span class="form-text ms-2">Saving needs the AddMaintenance servlet.</span>
                        <% } %>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
