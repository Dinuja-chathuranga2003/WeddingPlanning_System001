<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel - Analytics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f2f5; font-family: 'Segoe UI', sans-serif; }
        .sidebar { height: 100vh; background: #1a252f; color: white; padding-top: 20px; position: fixed; width: 220px; }
        .sidebar a { color: #adb5bd; text-decoration: none; display: block; padding: 12px 20px; }
        .sidebar a:hover { background: #2c3e50; color: white; }
        .main-content { margin-left: 240px; padding: 40px; }
        .stat-card { border: none; border-radius: 15px; color: white; }
    </style>
</head>
<body>

<div class="sidebar">
    <h3 class="text-center text-warning">ADMIN</h3>
    <hr>
    <a href="#">📊 Analytics</a>
    <a href="/profile?email=${loggedUser}">👤 My Profile</a>
    <a href="/login" class="text-danger mt-5">Logout</a>
</div>

<div class="main-content">
    <h2 class="mb-4">Platform Overview</h2>

    <div class="row mb-5">
        <div class="col-md-4">
            <div class="card stat-card bg-primary p-4 shadow">
                <h6>Total Registered Users</h6>
                <h3>${totalUsers}</h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card bg-success p-4 shadow">
                <h6>Active Vendor Services</h6>
                <h3>${totalServices}</h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card stat-card bg-info p-4 shadow">
                <h6>Total Inquiries/Bookings</h6>
                <h3>${totalBookings}</h3>
            </div>
        </div>
    </div>

    <div class="card shadow border-0 p-4">
        <h4 class="mb-3">User & Vendor Management</h4>
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>Email</th>
                    <th>Account Type</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                </thead>
                <tbody>
                <%
                    List<String[]> allUsers = (List<String[]>) request.getAttribute("allUsers");
                    if(allUsers != null) {
                        for(String[] u : allUsers) {
                %>
                <tr>
                    <td><%= u[0] %></td>
                    <td>
                                <span class="badge <%= u[2].trim().equalsIgnoreCase("Vendor") ? "bg-warning text-dark" : "bg-secondary" %>">
                                    <%= u[2] %>
                                </span>
                    </td>
                    <td><span class="text-success">Active</span></td>
                    <td>
                        <button class="btn btn-sm btn-outline-danger">Suspend</button>
                        <button class="btn btn-sm btn-dark">Verify</button>
                    </td>
                </tr>
                <%      }
                }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>