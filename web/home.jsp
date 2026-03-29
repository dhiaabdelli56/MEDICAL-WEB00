<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home - MedBook</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
        }
        
        header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        header h1 {
            font-size: 1.8em;
        }
        
        header a {
            color: white;
            text-decoration: none;
            background-color: rgba(255, 255, 255, 0.2);
            padding: 10px 20px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        header a:hover {
            background-color: rgba(255, 255, 255, 0.3);
        }
        
        .container {
            max-width: 1000px;
            margin: 30px auto;
            padding: 20px;
        }
        
        .welcome {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
        }
        
        .welcome h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .welcome p {
            color: #666;
            font-size: 1.1em;
        }
        
        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }
        
        .card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: all 0.3s;
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
        
        .card h3 {
            color: #333;
            margin-bottom: 15px;
            font-size: 1.5em;
        }
        
        .card p {
            color: #666;
            margin-bottom: 20px;
        }
        
        .card a {
            display: inline-block;
            padding: 10px 20px;
            background-color: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .card a:hover {
            background-color: #5568d3;
        }
    </style>
</head>
<body>
    <header>
        <h1>🏥 MedBook</h1>
        <a href="logout">Logout</a>
    </header>
    
    <div class="container">
        <div class="welcome">
            <h2>Welcome, <%= session.getAttribute("firstName") %> <%= session.getAttribute("lastName") %>!</h2>
            <p>You are logged in as: <%= session.getAttribute("email") %></p>
        </div>
        
        <div class="cards">
            <div class="card">
                <h3>👨‍⚕️ Find Doctors</h3>
                <p>Browse and find the best doctors for your needs</p>
                <a href="doctors">View Doctors</a>
            </div>
            
            <div class="card">
                <h3>📅 My Appointments</h3>
                <p>View and manage your medical appointments</p>
                <a href="#">My Appointments</a>
            </div>
            
            <div class="card">
                <h3>👤 My Profile</h3>
                <p>Update your personal information</p>
                <a href="#">Edit Profile</a>
            </div>
        </div>
    </div>
</body>
</html>
