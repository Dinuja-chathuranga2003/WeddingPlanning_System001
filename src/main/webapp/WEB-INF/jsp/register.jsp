<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Wedding Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(rgba(88, 24, 69, 0.6), rgba(144, 12, 63, 0.4)),
            url('https://images.pexels.com/photos/31953108/pexels-photo-31953108.jpeg');
            background-size: cover; height: 100vh; display: flex; align-items: center; justify-content: center;
        }
        .register-card { background: #fff; padding: 40px; border-radius: 15px; width: 400px; border-top: 5px solid #900C3F; }
        .btn-maroon { background: #900C3F; color: white; font-weight: bold; }
    </style>
</head>
<body>
<div class="register-card">
    <h3 class="text-center mb-4" style="color: #900C3F;">Register</h3>
    <form action="/doRegister" method="post">
        <div class="mb-3"><label class="small fw-bold">EMAIL</label><input type="email" name="email" class="form-control" required></div>
        <div class="mb-3"><label class="small fw-bold">PASSWORD</label><input type="password" name="password" class="form-control" required></div>
        <div class="mb-4">
            <label class="small fw-bold">ROLE</label>
            <select name="role" class="form-select" required>
                <option value="Couple">Couple</option>
                <option value="Vendor">Vendor</option>
            </select>
        </div>
        <button type="submit" class="btn btn-maroon w-100">CREATE ACCOUNT</button>
    </form>
</div>
</body>
</html>