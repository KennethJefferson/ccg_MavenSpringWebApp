<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Maven Spring Web Application</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            color: #333;
            font-size: 2.5rem;
            margin-bottom: 20px;
        }

        .greeting {
            color: #667eea;
            font-size: 3rem;
            font-weight: bold;
            margin-bottom: 30px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.1);
        }

        .info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
        }

        .info p {
            color: #666;
            margin: 10px 0;
            font-size: 1rem;
        }

        .tech-stack {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .tech-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 0.9rem;
        }

        .links {
            margin-top: 30px;
        }

        .links a {
            display: inline-block;
            margin: 5px 10px;
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background 0.3s;
        }

        .links a:hover {
            background: #764ba2;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Maven Spring Web Application</h1>
        <div class="greeting">Hello World!</div>

        <div class="info">
            <p><strong>Server:</strong> Apache Tomcat 9.0</p>
            <p><strong>Build Tool:</strong> Apache Maven</p>
            <p><strong>Framework:</strong> Spring MVC</p>
            <p><strong>Java Version:</strong> 1.8+</p>
        </div>

        <div class="tech-stack">
            <span class="tech-badge">Java</span>
            <span class="tech-badge">Maven</span>
            <span class="tech-badge">Spring</span>
            <span class="tech-badge">JSP</span>
            <span class="tech-badge">Tomcat</span>
        </div>

        <div class="links">
            <a href="hello">Spring Controller</a>
            <a href="welcome.jsp">Welcome Page</a>
        </div>
    </div>
</body>
</html>
