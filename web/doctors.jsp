<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctors - MedBook</title>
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
            margin-left: 10px;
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
        
        h2 {
            color: #333;
            margin-bottom: 30px;
        }
        
        .doctors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
        }
        
        .doctor-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }
        
        .doctor-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
        
        .doctor-card h3 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .doctor-card p {
            color: #666;
            margin-bottom: 8px;
        }
        
        .specialization {
            background-color: #667eea;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            display: inline-block;
            margin-bottom: 15px;
            font-size: 0.9em;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
        }
        
        .btn:hover {
            background-color: #5568d3;
        }
        
        .no-doctors {
            background: white;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            color: #666;
        }
    </style>
</head>
<body>
    <header>
        <h1>🏥 MedBook</h1>
        <div>
            <a href="home">Home</a>
            <a href="logout">Logout</a>
        </div>
    </header>
    
    <div class="container">
        <h2>Available Doctors</h2>
        
        <%
            List<Map<String, String>> doctors = (List<Map<String, String>>) request.getAttribute("doctors");
            
            if (doctors != null && !doctors.isEmpty()) {
        %>
            <div class="doctors-grid">
                <%
                    for (Map<String, String> doctor : doctors) {
                %>
                    <div class="doctor-card">
                        <h3><%= doctor.get("firstName") %> <%= doctor.get("lastName") %></h3>
                        <span class="specialization"><%= doctor.get("specialization") %></span>
                        <p><strong>Doctor ID:</strong> <%= doctor.get("id") %></p>
                        <button class="btn" onclick="alert('Appointment booking coming soon!')">Book Appointment</button>
                    </div>
                <%
                    }
                %>
            </div>
        <%
            } else {
        %>
            <div class="no-doctors">
                <p>No doctors available at the moment.</p>
            </div>
        <%
            }
        %>
    </div>
</body>
</html>
