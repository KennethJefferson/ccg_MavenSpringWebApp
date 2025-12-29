<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hello - Spring Controller</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: white;
            padding: 40px 60px;
            border-radius: 20px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
            text-align: center;
            max-width: 600px;
        }

        h1 {
            color: #f5576c;
            font-size: 2.5rem;
            margin-bottom: 20px;
        }

        .message {
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 20px;
            padding: 20px;
            background: #fff5f5;
            border-radius: 10px;
            border: 2px solid #f5576c;
        }

        .info-box {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 20px 0;
            text-align: left;
        }

        .info-box h3 {
            color: #f5576c;
            margin-bottom: 10px;
        }

        .info-box code {
            background: #333;
            color: #00ff00;
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 0.9rem;
        }

        .data-section {
            margin: 15px 0;
        }

        .data-section p {
            color: #666;
            margin: 8px 0;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 30px;
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: bold;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .back-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(245, 87, 108, 0.3);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Spring MVC Controller Response</h1>

        <div class="message">
            ${message}
        </div>

        <div class="info-box">
            <h3>Controller Information</h3>
            <div class="data-section">
                <p><strong>Controller:</strong> <code>HelloController</code></p>
                <p><strong>Request Mapping:</strong> <code>/hello</code></p>
                <p><strong>Method:</strong> <code>GET</code></p>
                <p><strong>View:</strong> <code>/WEB-INF/views/hello.jsp</code></p>
            </div>
        </div>

        <div class="info-box">
            <h3>Model Attributes</h3>
            <div class="data-section">
                <p><strong>message:</strong> "${message}"</p>
                <p><strong>timestamp:</strong> "${timestamp}"</p>
                <p><strong>serverInfo:</strong> "${serverInfo}"</p>
            </div>
        </div>

        <a href="${pageContext.request.contextPath}/" class="back-link">← Back to Home</a>
    </div>
</body>
</html>
