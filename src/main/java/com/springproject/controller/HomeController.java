package com.springproject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import java.util.HashMap;
import java.util.Map;

/**
 * HomeController - Handles home page and general navigation requests.
 *
 * Demonstrates multiple ways to return views in Spring MVC:
 * - Returning String (view name)
 * - Using ModelAndView object
 * - Forwarding and redirecting
 *
 * @author Spring Project
 * @version 1.0
 */
@Controller
public class HomeController {

    /**
     * Handles GET requests to root URL (/).
     * Forwards to index.jsp in webapp directory.
     *
     * @return Forward to index.jsp
     */
    @GetMapping("/")
    public String home() {
        // Forward to index.jsp (not in WEB-INF, so accessible directly)
        return "forward:/index.jsp";
    }

    /**
     * Handles GET requests to /about endpoint.
     * Demonstrates ModelAndView usage.
     *
     * @return ModelAndView containing view name and model data
     */
    @GetMapping("/about")
    public ModelAndView about() {
        ModelAndView modelAndView = new ModelAndView();

        // Set view name
        modelAndView.setViewName("about");

        // Add model attributes
        Map<String, String> projectInfo = new HashMap<>();
        projectInfo.put("name", "Maven Spring Web Application");
        projectInfo.put("version", "1.0-SNAPSHOT");
        projectInfo.put("framework", "Spring MVC 5.3");
        projectInfo.put("server", "Apache Tomcat 9.0");
        projectInfo.put("buildTool", "Apache Maven");

        modelAndView.addObject("projectInfo", projectInfo);
        modelAndView.addObject("javaVersion", System.getProperty("java.version"));

        return modelAndView;
    }

    /**
     * Handles GET requests to /status endpoint.
     * Returns server status information.
     *
     * @param model Spring MVC Model
     * @return View name
     */
    @GetMapping("/status")
    public String status(Model model) {
        model.addAttribute("status", "Running");
        model.addAttribute("uptime", System.currentTimeMillis());
        model.addAttribute("freeMemory", Runtime.getRuntime().freeMemory() / 1024 / 1024 + " MB");
        model.addAttribute("totalMemory", Runtime.getRuntime().totalMemory() / 1024 / 1024 + " MB");
        return "status";
    }
}
