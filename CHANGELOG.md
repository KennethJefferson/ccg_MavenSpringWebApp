# Changelog

All notable changes to the Maven Spring Web Application project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2024-01-01

### Added

- **Project Setup**
  - Maven project structure using `maven-archetype-webapp`
  - pom.xml with Spring MVC 5.3.30 dependencies
  - Java 1.8 compiler configuration
  - WAR packaging for Tomcat deployment

- **Spring MVC Configuration**
  - `web.xml` with DispatcherServlet configuration
  - `spring-servlet.xml` with component scanning and view resolver
  - Character encoding filter for UTF-8 support
  - Static resource handlers

- **Controllers**
  - `HelloController` - Basic greeting endpoint with request parameters
  - `HomeController` - Home page and navigation endpoints

- **Views (JSP)**
  - `index.jsp` - Landing page with modern styling
  - `welcome.jsp` - Welcome page with project features
  - `hello.jsp` - Controller response display
  - `about.jsp` - Project information page
  - `status.jsp` - Server status metrics
  - Error pages (404.jsp, 500.jsp)

- **Resources**
  - `messages.properties` for internationalization support

- **Testing**
  - JUnit 4 test configuration
  - Spring Test framework integration
  - `HelloControllerTest` with MockMvc tests

- **Documentation**
  - README.md with project overview and setup instructions
  - USAGE.md with detailed usage guide
  - CHANGELOG.md (this file)
  - CLAUDE.md for AI assistant instructions

### Technical Stack

- Java 1.8+
- Apache Maven 3.x
- Spring Framework 5.3.30
- Apache Tomcat 9.0
- JSP 2.3 / JSTL 1.2
- JUnit 4.13.2

---

## [Unreleased]

### Planned Features

- [ ] Add Spring Security for authentication
- [ ] Implement REST API endpoints
- [ ] Add database integration with Spring Data JPA
- [ ] Create additional form handling examples
- [ ] Add Thymeleaf template alternative to JSP
- [ ] Implement logging with SLF4J/Logback
- [ ] Add Spring Boot migration guide
