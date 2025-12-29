# Usage Guide - Maven Spring Web Application

This guide provides detailed instructions for working with the Maven Spring Web Application project.

## Table of Contents

1. [Project Setup](#project-setup)
2. [Eclipse IDE Setup](#eclipse-ide-setup)
3. [Building the Project](#building-the-project)
4. [Running the Application](#running-the-application)
5. [Working with Controllers](#working-with-controllers)
6. [Working with Views](#working-with-views)
7. [Adding Dependencies](#adding-dependencies)
8. [Testing](#testing)

---

## Project Setup

### Step 1: Verify Prerequisites

```bash
# Check Java version (requires 1.8+)
java -version

# Check Maven version (requires 3.x)
mvn -version
```

### Step 2: Configure Environment Variables

**Windows:**
```cmd
set JAVA_HOME=C:\Program Files\Java\jdk1.8.0_xxx
set MAVEN_HOME=C:\apache-maven-3.x.x
set PATH=%JAVA_HOME%\bin;%MAVEN_HOME%\bin;%PATH%
```

**Linux/Mac:**
```bash
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk
export MAVEN_HOME=/opt/apache-maven-3.x.x
export PATH=$JAVA_HOME/bin:$MAVEN_HOME/bin:$PATH
```

---

## Eclipse IDE Setup

### Creating a New Maven Web Project (From Scratch)

1. **Create Maven Project**
   - File → New → Maven Project
   - Uncheck "Create a simple project"
   - Click Next

2. **Select Archetype**
   - Filter: Type "webapp" or "apache"
   - Select: `maven-archetype-webapp`
   - Click Next

3. **Configure Project**
   ```
   Group Id:    com.springproject
   Artifact Id: maven-web-project
   Version:     1.0-SNAPSHOT
   Package:     com.springproject
   ```
   - Click Finish

4. **Update Java Version**
   - Open `pom.xml`
   - Change compiler version from 1.7 to 1.8:
   ```xml
   <maven.compiler.source>1.8</maven.compiler.source>
   <maven.compiler.target>1.8</maven.compiler.target>
   ```

5. **Update Maven Project**
   - Right-click project → Maven → Update Project
   - Check "Force Update of Snapshots/Releases"
   - Click OK

6. **Configure Target Runtime**
   - Right-click project → Properties → Targeted Runtimes
   - Check "Apache Tomcat 9.0"
   - Click Apply and Close

### Importing This Project

1. **Import**
   - File → Import → Maven → Existing Maven Projects
   - Browse to `Project_MavenSpringWebApp` directory
   - Click Finish

2. **Update Project**
   - Right-click → Maven → Update Project → Force Update

3. **Configure Server**
   - Right-click → Properties → Targeted Runtimes → Apache Tomcat 9.0

---

## Building the Project

### Clean Build

```bash
mvn clean install
```

This command:
- Cleans the `target/` directory
- Compiles all Java source files
- Runs unit tests
- Packages the application as a WAR file

### Skip Tests (Faster Build)

```bash
mvn clean install -DskipTests
```

### Build Only (No Install)

```bash
mvn clean package
```

### View Build Output

After successful build:
```
target/
├── maven-spring-webapp.war    # Deployable WAR file
├── maven-spring-webapp/       # Exploded WAR
├── classes/                   # Compiled classes
└── test-classes/              # Compiled test classes
```

---

## Running the Application

### Option 1: Embedded Tomcat (Maven Plugin)

```bash
mvn tomcat7:run
```

Access at: `http://localhost:8080/`

### Option 2: Eclipse Run on Server

1. Right-click project
2. Run As → Run on Server
3. Select Apache Tomcat 9.0
4. Click Finish

Access at: `http://localhost:8080/maven-spring-webapp/`

### Option 3: Deploy WAR to External Tomcat

```bash
# Build WAR
mvn clean package

# Copy to Tomcat (adjust paths)
cp target/maven-spring-webapp.war $CATALINA_HOME/webapps/

# Start Tomcat
$CATALINA_HOME/bin/startup.sh
```

### Stopping the Server

**Eclipse:** Right-click server → Stop

**Command Line:** Press `Ctrl+C` in terminal

**External Tomcat:**
```bash
$CATALINA_HOME/bin/shutdown.sh
```

---

## Working with Controllers

### Creating a New Controller

1. Create Java class in `src/main/java/com/springproject/controller/`

```java
package com.springproject.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class MyController {

    @GetMapping("/mypage")
    public String myPage(Model model) {
        model.addAttribute("title", "My Page");
        model.addAttribute("content", "Hello from MyController!");
        return "mypage";  // Returns /WEB-INF/views/mypage.jsp
    }

    @GetMapping("/search")
    public String search(
            @RequestParam(value = "q", required = false) String query,
            Model model) {
        model.addAttribute("query", query);
        model.addAttribute("results", "Results for: " + query);
        return "search";
    }
}
```

### Controller Annotations

| Annotation | Purpose |
|------------|---------|
| `@Controller` | Marks class as Spring MVC controller |
| `@GetMapping("/path")` | Handles HTTP GET requests |
| `@PostMapping("/path")` | Handles HTTP POST requests |
| `@RequestParam` | Binds request parameter to method argument |
| `@PathVariable` | Binds URL path segment to method argument |

---

## Working with Views

### Creating a New JSP View

1. Create JSP file in `src/main/webapp/WEB-INF/views/`

```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${title}</title>
</head>
<body>
    <h1>${title}</h1>
    <p>${content}</p>

    <!-- Using JSTL -->
    <c:if test="${not empty items}">
        <ul>
            <c:forEach var="item" items="${items}">
                <li>${item}</li>
            </c:forEach>
        </ul>
    </c:if>

    <a href="${pageContext.request.contextPath}/">Back to Home</a>
</body>
</html>
```

### View Resolver Configuration

Located in `WEB-INF/spring-servlet.xml`:

```xml
<bean id="viewResolver"
      class="org.springframework.web.servlet.view.InternalResourceViewResolver">
    <property name="prefix" value="/WEB-INF/views/" />
    <property name="suffix" value=".jsp" />
</bean>
```

When controller returns `"hello"`, it resolves to `/WEB-INF/views/hello.jsp`

---

## Adding Dependencies

### Finding Dependencies

1. Visit [Maven Repository](https://mvnrepository.com/)
2. Search for the library you need
3. Copy the dependency XML

### Adding to pom.xml

```xml
<dependencies>
    <!-- Example: Adding Jackson for JSON -->
    <dependency>
        <groupId>com.fasterxml.jackson.core</groupId>
        <artifactId>jackson-databind</artifactId>
        <version>2.15.2</version>
    </dependency>

    <!-- Example: Adding Logging -->
    <dependency>
        <groupId>org.slf4j</groupId>
        <artifactId>slf4j-api</artifactId>
        <version>2.0.9</version>
    </dependency>
</dependencies>
```

### Refresh Dependencies

After adding dependencies:
```bash
mvn dependency:resolve
```

Or in Eclipse: Right-click → Maven → Update Project

---

## Testing

### Running Tests

```bash
# Run all tests
mvn test

# Run specific test class
mvn test -Dtest=HelloControllerTest

# Run with verbose output
mvn test -X
```

### Writing Tests

```java
@RunWith(SpringJUnit4ClassRunner.class)
@WebAppConfiguration
@ContextConfiguration(locations = {"file:src/main/webapp/WEB-INF/spring-servlet.xml"})
public class MyControllerTest {

    @Autowired
    private WebApplicationContext wac;

    private MockMvc mockMvc;

    @Before
    public void setup() {
        mockMvc = MockMvcBuilders.webAppContextSetup(wac).build();
    }

    @Test
    public void testMyPage() throws Exception {
        mockMvc.perform(get("/mypage"))
                .andExpect(status().isOk())
                .andExpect(view().name("mypage"))
                .andExpect(model().attributeExists("title"));
    }
}
```

---

## Common Commands Reference

| Command | Purpose |
|---------|---------|
| `mvn clean` | Clean target directory |
| `mvn compile` | Compile source code |
| `mvn test` | Run tests |
| `mvn package` | Create WAR file |
| `mvn install` | Install to local repository |
| `mvn clean install` | Full clean build |
| `mvn tomcat7:run` | Run with embedded Tomcat |
| `mvn dependency:tree` | Show dependency tree |
| `mvn help:effective-pom` | Show effective POM |

---

*For more information, see the main [README.md](README.md) file.*
