<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String pageTitle = "School Records";
    String activePage = "schools";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<%
    List<Map<String, Object>> schools = (List<Map<String, Object>>) request.getAttribute("schools");
    if (schools == null) {
        // Opened the .jsp directly: go through the servlet so the data gets loaded.
        response.sendRedirect("ViewSchool");
        return;
    }
%>

<div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
    <h1 class="h3 mb-0">School Records</h1>
    <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#add-modal">
        Add school
    </button>
</div>

<% if ("hasDevices".equals(request.getParameter("error"))) { %>
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        Cannot delete this school because it has registered devices.
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<div class="card shadow-sm">
    <div class="card-header bg-body d-flex flex-wrap justify-content-between align-items-center gap-2">
        <span><span id="count"><%= schools.size() %></span> record(s)</span>
        <input type="search" id="search" class="form-control w-auto" placeholder="Search schools"
               aria-label="Search schools">
    </div>
    <div class="table-responsive">
        <table class="table table-striped table-hover mb-0">
            <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">School name</th>
                    <th scope="col">Location</th>
                    <th scope="col">Region</th>
                    <th scope="col">Quantity of devices</th>
                    <th scope="col">Date received</th>
                    <th scope="col">Actions</th>
                </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> school : schools) { %>
                <tr data-row>
                    <td data-search><%= esc(school.get("school_id")) %></td>
                    <td data-search><%= esc(school.get("school_name")) %></td>
                    <td data-search><%= esc(school.get("location")) %></td>
                    <td data-search><%= esc(school.get("region")) %></td>
                    <td data-search><%= esc(school.get("quantity_devices")) %></td>
                    <td data-search><%= esc(school.get("date_received")) %></td>
                    <td class="text-nowrap">
                        <form action="EditSchool" method="get" class="d-inline">
                            <input type="hidden" name="school_id" value="<%= esc(school.get("school_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-primary">Edit</button>
                        </form>
                        <form action="DeleteSchool" method="post" class="d-inline"
                              onsubmit="return confirm('Delete this school?');">
                            <input type="hidden" name="school_id" value="<%= esc(school.get("school_id")) %>">
                            <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                        </form>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
    <% if (schools.isEmpty()) { %>
        <p class="text-center text-body-secondary my-4">No records yet.</p>
    <% } %>
    <p id="no-match" class="d-none text-center text-body-secondary my-4">No matching records.</p>
</div>

<!-- Add school popup -->
<div class="modal fade" id="add-modal" tabindex="-1" aria-labelledby="add-title" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h2 class="modal-title h5" id="add-title">Add school</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form id="add-form" action="AddSchool" method="post" class="row g-3">
                    <div class="col-12">
                        <label for="school_name" class="form-label">School name</label>
                        <input type="text" class="form-control" id="school_name" name="school_name" maxlength="60" required>
                    </div>
                    <div class="col-md-6">
                        <label for="location" class="form-label">Location</label>
                        <input type="text" class="form-control" id="location" name="location" maxlength="60" required>
                    </div>
                    <div class="col-md-6">
                        <label for="region" class="form-label">Region</label>
                        <input type="text" class="form-control" id="region" name="region" maxlength="45" required>
                    </div>
                    <div class="col-md-6">
                        <label for="quantity_devices" class="form-label">Quantity of devices</label>
                        <input type="number" class="form-control" id="quantity_devices" name="quantity_devices" min="0" step="1" required>
                    </div>
                    <div class="col-md-6">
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
