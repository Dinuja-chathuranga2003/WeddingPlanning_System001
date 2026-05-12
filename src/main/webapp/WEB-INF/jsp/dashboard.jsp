<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Wedding Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #FDF5E6; font-family: 'Segoe UI', sans-serif; }
        .sidebar { height: 100vh; background: #581845; color: white; padding-top: 30px; position: fixed; width: 260px; box-shadow: 4px 0 15px rgba(0,0,0,0.2); }
        .sidebar h4 { color: #FFC300; font-weight: bold; }
        .sidebar a { color: #DEDEDE; text-decoration: none; display: block; padding: 15px 25px; transition: 0.2s; }
        .sidebar a:hover { background: #900C3F; color: white; border-left: 4px solid #FFC300; }
        .main-content { margin-left: 260px; }
        .hero-section {
            background: linear-gradient(rgba(88, 24, 69, 0.7), rgba(88, 24, 69, 0.7)),
            url('https://images.pexels.com/photos/29560845/pexels-photo-29560845.jpeg');
            background-size: cover; background-position: center; height: 220px; display: flex; align-items: center; padding: 0 50px; color: white;
        }
        .card { border: none; border-radius: 12px; background: white; box-shadow: 0 10px 20px rgba(88, 24, 69, 0.1); }
        .btn-maroon { background-color: #900C3F; color: white; border: none; font-weight: 600; }
        .table thead { background-color: #900C3F; color: white; }
    </style>
</head>
<body>
<div class="sidebar">
    <h4 class="text-center mb-5 text-uppercase">Wedding <br> Planner</h4>
    <a href="/home">🏠 Dashboard</a>
    <a href="/profile">👤 Profile</a>
    <a href="/login" class="text-warning mt-5">🚪 Sign Out</a>
</div>
<div class="main-content">
    <div class="hero-section">
        <div><h1 class="fw-bold" style="color: #FFC300;">Management Dashboard</h1><p class="lead">Planning every detail to perfection.</p></div>
    </div>
    <div class="p-5">
        <% if ("Vendor".equalsIgnoreCase((String)request.getAttribute("userRole"))) { %>
        <div class="card p-4">
            <div class="d-flex justify-content-between mb-4">
                <h4 style="color: #900C3F;">My Service Catalog</h4>
                <a href="/addService" class="btn btn-maroon btn-sm px-4">Add New Entry</a>
            </div>
            <table class="table table-hover">
                <thead><tr><th>SERVICE NAME</th><th>PRICE (LKR)</th></tr></thead>
                <tbody>
                <% List<String[]> sList = (List<String[]>)request.getAttribute("vendorServices");
                    if(sList !=null) for(String[] s : sList) { %>
                <tr><td class="fw-bold"><%= s[1] %></td><td class="fw-bold" style="color:#900C3F;"><%= s[2] %></td></tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <% } %>
    </div>
</div>
</body>
</html>