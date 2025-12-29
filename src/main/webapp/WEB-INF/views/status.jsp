<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Server Status - Maven Spring Web App</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            max-width: 500px;
            width: 90%;
            text-align: center;
        }
        h1 { color: #11998e; margin-bottom: 25px; }
        .status-badge {
            display: inline-block;
            padding: 10px 30px;
            background: #d4edda;
            color: #155724;
            border-radius: 25px;
            font-weight: bold;
            font-size: 1.2rem;
            margin-bottom: 25px;
        }
        .metrics {
            display: grid;
            gap: 15px;
            text-align: left;
        }
        .metric {
            background: #f0fff4;
            padding: 15px;
            border-radius: 10px;
        }
        .metric label {
            color: #11998e;
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }
        .metric span { color: #333; font-size: 1.1rem; }
        a {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 30px;
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Server Status</h1>
        <div class="status-badge">${status}</div>
        <div class="metrics">
            <div class="metric">
                <label>Free Memory</label>
                <span>${freeMemory}</span>
            </div>
            <div class="metric">
                <label>Total Memory</label>
                <span>${totalMemory}</span>
            </div>
            <div class="metric">
                <label>Java Runtime</label>
                <span><%= System.getProperty("java.runtime.name") %></span>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/">← Back to Home</a>
    </div>
</body>
</html>
