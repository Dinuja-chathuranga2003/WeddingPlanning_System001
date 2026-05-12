<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Service - Wedding Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #FDF5E6; height: 100vh; display: flex; align-items: center; justify-content: center; }
        .card {
            background: white; border-radius: 15px; padding: 40px; width: 100%; max-width: 450px;
            box-shadow: 0 10px 25px rgba(88, 24, 69, 0.1); border-top: 6px solid #900C3F;
        }
        .btn-maroon { background-color: #900C3F; color: white; font-weight: bold; border: none; }
    </style>
</head>
<body>
<div class="card">
    <h3 class="fw-bold mb-4" style="color: #900C3F;">Add New Service</h3>
    <form action="/saveService" method="post">
        <div class="mb-3">
            <label class="form-label fw-bold small text-muted">SERVICE NAME</label>
            <input type="text" name="serviceName" class="form-control" placeholder="e.g., Bridal Makeup" required>
        </div>
        <div class="mb-4">
            <label class="form-label fw-bold small text-muted">PRICE (LKR)</label>
            <input type="number" name="price" class="form-control" placeholder="e.g., 45000" required>
        </div>
        <div class="d-grid gap-2">
            <button type="submit" class="btn btn-maroon py-2">SAVE SERVICE</button>
            <a href="/home" class="btn btn-outline-secondary py-2">CANCEL</a>
        </div>
    </form>
</div>
</body>
</html>