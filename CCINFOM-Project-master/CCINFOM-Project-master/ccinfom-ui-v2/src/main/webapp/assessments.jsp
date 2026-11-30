<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String pageTitle = "Requirements Assessments";
    String activePage = "assessments";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<%
    // The ViewAssessment servlet must set a "records" attribute and forward to this page.
    List<Map<String, Object>> records = (List<Map<String, Object>>) request.getAttribute("records");
    if (records == null && hasServlet(application, "/ViewAssessment")) {
        response.sendRedirect("ViewAssessment");
        return;
    }
    boolean connected = records != null;
    boolean canAdd = hasServlet(application, "/AddAssessment");
    if (!connected) records = new ArrayList<>();
%>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
    <h1 class="h3 mb-0">Requirements Assessments</h1>
    <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#add-modal">
        Add assessment
    </button>
</div>
<% if (!connected) { %>
    <div class="alert alert-warning" role="status">Design preview: the backend for this page is not connected yet, so no database records are shown.</div>
<% } %>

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
                    <th scope="col">Previous date</th>
                    <th scope="col">New date</th>
                    <th scope="col">Required RAM</th>
                    <th scope="col">Required storage</th>
                    <th scope="col">Required processor</th>
                    <th scope="col">Required OS</th>
                    <th scope="col">Result</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> item : records) { %>
                <tr data-row>
                    <td data-search><%= esc(item.get("assess_id")) %></td>
                    <td data-search><%= esc(item.get("device_id")) %></td>
                    <td data-search><%= esc(item.get("prevAssess_date")) %></td>
                    <td data-search><%= esc(item.get("newAssess_date")) %></td>
                    <td data-search><%= esc(item.get("required_ram_cap")) %></td>
                    <td data-search><%= esc(item.get("required_storage")) %></td>
                    <td data-search><%= esc(item.get("required_processor")) %></td>
                    <td data-search><%= esc(item.get("required_os")) %></td>
                    <td data-search><%= esc(item.get("assessment_result")) %></td>
                    <td class="text-nowrap">
                        <form action="EditAssessment" method="get" class="d-inline">
                            <input type="hidden" name="assess_id" value="<%= esc(item.get("assess_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-primary">Edit</button>
                        </form>
                        <form action="DeleteAssessment" method="post" class="d-inline"
                              onsubmit="return confirm('Delete this assessment?');">
                            <input type="hidden" name="assess_id" value="<%= esc(item.get("assess_id")) %>">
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
                <h2 class="modal-title h5" id="add-title">Add assessment</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="add-form" action="AddAssessment" method="post" class="row g-3">
                    <div class="col-md-6">
                        <label for="device_id" class="form-label">Device ID</label>
                        <input type="number" class="form-control" id="device_id" name="device_id" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="newAssess_date" class="form-label">New assessment date</label>
                        <input type="date" class="form-control" id="newAssess_date" name="newAssess_date" required>
                    </div>
                    <div class="col-md-6">
                        <label for="required_ram_cap" class="form-label">Required RAM (GB)</label>
                        <input type="number" class="form-control" id="required_ram_cap" name="required_ram_cap" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="required_storage" class="form-label">Required storage (GB)</label>
                        <input type="number" class="form-control" id="required_storage" name="required_storage" min="1" step="1" required>
                    </div>
                    <div class="col-md-6">
                        <label for="required_processor" class="form-label">Required processor</label>
                        <input type="text" class="form-control" id="required_processor" name="required_processor" maxlength="60" required>
                    </div>
                    <div class="col-md-6">
                        <label for="required_os" class="form-label">Required operating system</label>
                        <input type="text" class="form-control" id="required_os" name="required_os" maxlength="60" required>
                    </div>
                    <div class="col-12">
                        <div id="add-error" class="alert alert-danger d-none" role="alert"></div>
                        <button type="submit" class="btn btn-primary" <%= canAdd ? "" : "disabled" %>>Save</button>
                        <% if (!canAdd) { %>
                            <span class="form-text ms-2">Saving needs the AddAssessment servlet.</span>
                        <% } %>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
