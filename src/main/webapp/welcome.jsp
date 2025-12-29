<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome - Maven Spring Web App</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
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
            max-width: 700px;
        }

        h1 {
            color: #11998e;
            font-size: 2.5rem;
            margin-bottom: 20px;
        }

        .message {
            font-size: 1.2rem;
            color: #666;
            line-height: 1.8;
            margin-bottom: 30px;
        }

        .features {
            text-align: left;
            background: #f0fff4;
            padding: 25px;
            border-radius: 10px;
            border-left: 4px solid #11998e;
        }

        .features h3 {
            color: #11998e;
            margin-bottom: 15px;
        }

        .features ul {
            list-style: none;
        }

        .features li {
            padding: 8px 0;
            color: #555;
        }

        .features li:before {
            content: "✓ ";
            color: #11998e;
            font-weight: bold;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 30px;
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
            text-decoration: none;
            border-radius: 25px;
            font-weight: bold;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .back-link:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(17, 153, 142, 0.3);
        }

        .timestamp {
            margin-top: 20px;
            color: #999;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Spring MVC!</h1>

        <p class="message">
            This Maven-based Spring web application demonstrates the standard project structure,
            pom.xml configuration, and deployment to Apache Tomcat server.
        </p>

        <div class="features">
            <h3>Project Features</h3>
            <ul>
                <li>Maven project structure with webapp archetype</li>
                <li>Spring MVC framework integration</li>
                <li>JSP views with JSTL support</li>
                <li>Configured for Java 1.8+</li>
                <li>Ready for Tomcat 9.0 deployment</li>
                <li>JUnit testing support included</li>
                <li>Clean build with <code>mvn clean install</code></li>
            </ul>
        </div>

        <a href="index.jsp" class="back-link">← Back to Home</a>

        <p class="timestamp">
            Server Time: <%= new java.util.Date() %>
        </p>
    </div>
</body>
</html>
