<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile - Wedding Planner</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            /* Your third Pexels image */
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)),
            url('https://images.pexels.com/photos/31592640/pexels-photo-31592640.jpeg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        /* The Glass Card - Transparent enough to see the background */
        .profile-card {
            background: rgba(255, 255, 255, 0.15); /* Semi-transparent White */
            backdrop-filter: blur(15px); /* This makes it look like frosted glass */
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid rgba(255, 255, 255, 0.2); /* Soft glass border */
            border-radius: 25px;
            padding: 50px;
            width: 100%;
            max-width: 450px;
            box-shadow: 0 25px 45px rgba(0, 0, 0, 0.2);
            text-align: center;
            color: white; /* Text must be white to be visible on dark glass */
        }

        .profile-avatar {
            width: 90px; height: 90px;
            background: #900C3F; color: #FFC300;
            font-size: 35px; font-weight: bold;
            display: flex; align-items: center; justify-content: center;
            border-radius: 50%; margin: 0 auto 25px;
            border: 3px solid rgba(255, 255, 255, 0.3);
        }

        .info-label {
            color: rgba(255, 255, 255, 0.6);
            font-size: 11px; font-weight: bold;
            letter-spacing: 1.5px; text-uppercase;
            margin-bottom: 5px;
        }

        .info-value {
            color: white;
            font-size: 18px;
            font-weight: 500;
            margin-bottom: 25px;
        }

        .stat-box {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            margin-top: 20px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .btn-back {
            background-color: #900C3F;
            border: none;
            color: white;
            padding: 12px 35px;
            border-radius: 30px;
            font-weight: bold;
            transition: 0.3s;
            text-decoration: none;
            display: inline-block;
            margin-top: 30px;
            letter-spacing: 1px;
        }

        .btn-back:hover {
            background-color: #581845;
            color: white;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .badge-custom {
            background: #900C3F;
            padding: 5px 15px;
            border-radius: 10px;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="profile-card">
    <div class="profile-avatar">
        ${loggedUser.substring(0,1).toUpperCase()}
    </div>

    <h2 class="fw-bold mb-4">Account Profile</h2>

    <div class="text-start">
        <p class="info-label">REGISTRATION EMAIL</p>
        <p class="info-value">${loggedUser}</p>

        <p class="info-label">USER ROLE</p>
        <p class="info-value"><span class="badge-custom">${userRole}</span></p>

        <div class="stat-box text-center">
            <p class="info-label">DATABASE ENTRIES</p>
            <h2 class="fw-bold mb-0" style="color: #FFC300;">${count}</h2>
            <small style="color: rgba(255,255,255,0.5);">System Records Found</small>
        </div>
    </div>

    <a href="/home" class="btn-back">BACK TO HOME</a>
</div>

</body>
</html>