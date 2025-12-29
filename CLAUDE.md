# CLAUDE.md - AI Assistant Instructions

This file provides guidance for AI assistants working with this Maven Spring Web Application project.

## Project Overview

This is a **Maven-based Spring MVC web application** demonstrating:
- Maven project structure and configuration
- Spring MVC framework setup
- JSP views with JSTL
- Deployment to Apache Tomcat 9.0

## Key Files

### Configuration Files

| File | Purpose |
|------|---------|
| `pom.xml` | Maven dependencies and build configuration |
| `src/main/webapp/WEB-INF/web.xml` | Servlet and filter configuration |
| `src/main/webapp/WEB-INF/spring-servlet.xml` | Spring MVC beans and view resolver |

### Source Code

| Path | Description |
|------|-------------|
| `src/main/java/com/springproject/controller/` | Spring MVC controllers |
| `src/main/webapp/WEB-INF/views/` | JSP view templates |
| `src/main/webapp/*.jsp` | Public JSP pages |
| `src/main/resources/` | Properties and configuration |
| `src/test/java/` | Unit tests |

## Common Tasks

### Adding a New Endpoint

1. Create or modify controller in `src/main/java/com/springproject/controller/`
2. Add `@GetMapping` or `@PostMapping` annotation
3. Return view name (resolves to `/WEB-INF/views/{name}.jsp`)
4. Create corresponding JSP view

### Adding a New Dependency

1. Find dependency on [mvnrepository.com](https://mvnrepository.com)
2. Add `<dependency>` block to `pom.xml` under `<dependencies>`
3. Run `mvn dependency:resolve` or update in Eclipse

### Building and Running

```bash
# Build
mvn clean install

# Run with embedded Tomcat
mvn tomcat7:run

# Run tests
mvn test
```

## Code Patterns

### Controller Pattern

```java
@Controller
public class ExampleController {

    @GetMapping("/example")
    public String example(Model model) {
        model.addAttribute("key", "value");
        return "viewname";  // -> /WEB-INF/views/viewname.jsp
    }
}
```

### JSP View Pattern

```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Title</title>
</head>
<body>
    <h1>${modelAttribute}</h1>
    <c:forEach var="item" items="${items}">
        <p>${item}</p>
    </c:forEach>
</body>
</html>
```

## Important Notes

1. **Java Version**: Project requires Java 1.8+ (configured in pom.xml)
2. **Server**: Designed for Apache Tomcat 9.0
3. **View Resolver**: Returns `/WEB-INF/views/{viewname}.jsp`
4. **Component Scan**: Base package is `com.springproject`
5. **Static Resources**: Served from `/resources/`, `/css/`, `/js/`, `/images/`

## Testing

- Tests use Spring Test with MockMvc
- Test context: `file:src/main/webapp/WEB-INF/spring-servlet.xml`
- Run with: `mvn test`

## Do Not Modify

- Keep `WEB-INF` folder structure intact
- Maintain Spring MVC naming conventions
- Preserve Maven standard directory layout

## Helpful Commands

```bash
mvn clean install          # Full build
mvn tomcat7:run           # Run locally
mvn dependency:tree       # View dependencies
mvn help:effective-pom    # View resolved POM
```
