package com.springproject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * HelloController - A basic Spring MVC controller demonstrating
 * request handling, model attributes, and view resolution.
 *
 * This controller showcases:
 * - @Controller annotation for MVC controllers
 * - @GetMapping for handling HTTP GET requests
 * - Model attribute passing to views
 * - Request parameter handling
 *
 * @author Spring Project
 * @version 1.0
 */
@Controller
public class HelloController {

    /**
     * Handles GET requests to /hello endpoint.
     * Demonstrates basic Spring MVC request handling and model population.
     *
     * @param name Optional name parameter from query string
     * @param model Spring MVC Model for passing data to view
     * @return View name (resolved to /WEB-INF/views/hello.jsp)
     */
    @GetMapping("/hello")
    public String hello(
            @RequestParam(value = "name", defaultValue = "World") String name,
            Model model) {

        // Create greeting message
        String message = "Hello, " + name + "!";

        // Get current timestamp
        LocalDateTime now = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        String timestamp = now.format(formatter);

        // Add attributes to model (accessible in JSP view)
        model.addAttribute("message", message);
        model.addAttribute("timestamp", timestamp);
        model.addAttribute("serverInfo", "Apache Tomcat 9.0 / Spring MVC 5.3");

        // Return view name (resolved by ViewResolver to /WEB-INF/views/hello.jsp)
        return "hello";
    }

    /**
     * Handles GET requests to /greet endpoint.
     * Alternative greeting endpoint with different response.
     *
     * @param model Spring MVC Model
     * @return View name
     */
    @GetMapping("/greet")
    public String greet(Model model) {
        model.addAttribute("message", "Greetings from Spring MVC!");
        model.addAttribute("timestamp", LocalDateTime.now().toString());
        model.addAttribute("serverInfo", "Maven Spring Web Application");
        return "hello";
    }
}
