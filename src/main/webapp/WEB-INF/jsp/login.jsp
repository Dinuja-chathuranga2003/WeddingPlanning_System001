<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Wedding Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
            url('https://images.pexels.com/photos/31953108/pexels-photo-31953108.jpeg');
            background-size: cover; background-position: center; background-attachment: fixed;
            height: 100vh; display: flex; align-items: center; justify-content: center; margin: 0;
            font-family: 'Poppins', sans-serif;
        }
        .login-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 20px; padding: 40px; width: 100%; max-width: 400px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5);
            color: white;
        }
        .form-control {
            background: rgba(255, 255, 255, 0.2);
            border: none; color: white; padding: 12px;
        }
        .form-control:focus {
            background: rgba(255, 255, 255, 0.3); color: white; box-shadow: none;
        }
        .form-control::placeholder { color: rgba(255,255,255,0.7); }
        .btn-primary { background: #fff; color: #000; border: none; font-weight: bold; padding: 12px; }
        .btn-primary:hover { background: #eee; color: #000; }
    </style>
</head>
<body>
<div class="login-card text-center">
    <h2 class="fw-bold mb-1 tracking-tight">WEDDING PLANNER</h2>
    <p class="text-white-50 mb-4">Manage your special day</p>

    <% if (request.getParameter("error") != null) { %>
    <div class="alert alert-danger bg-danger text-white border-0 py-2 small">Invalid Credentials</div>
    <% } %>

    <form action="/doLogin" method="post" class="text-start">
        <div class="mb-3">
            <label class="form-label small fw-bold">Email</label>
            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
        </div>
        <div class="mb-4">
            <label class="form-label small fw-bold">Password</label>
            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">SIGN IN</button>
    </form>
    <p class="mt-4 small text-white-50">New here? <a href="/register" class="text-white fw-bold text-decoration-none">Create Account</a></p>
</div>
</body>
</html>