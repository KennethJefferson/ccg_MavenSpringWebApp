# Maven Spring Web Application

A Maven-based Spring web application demonstrating project structure, pom.xml configuration, and deployment to Apache Tomcat server.

## Overview

This project was created following the course tutorial on developing Spring applications using Maven in Eclipse IDE. It demonstrates the standard Maven web application archetype with Spring MVC framework integration.

## Project Structure

```
Project_MavenSpringWebApp/
├── pom.xml                              # Maven configuration file
├── README.md                            # This file
├── USAGE.md                             # Detailed usage instructions
├── CHANGELOG.md                         # Version history
├── CLAUDE.md                            # AI assistant instructions
└── src/
    ├── main/
    │   ├── java/
    │   │   └── com/springproject/
    │   │       └── controller/
    │   │           ├── HelloController.java    # Main controller
    │   │           └── HomeController.java     # Home page controller
    │   ├── resources/
    │   │   └── messages.properties             # i18n messages
    │   └── webapp/
    │       ├── index.jsp                       # Landing page
    │       ├── welcome.jsp                     # Welcome page
    │       └── WEB-INF/
    │           ├── web.xml                     # Servlet configuration
    │           ├── spring-servlet.xml          # Spring MVC configuration
    │           └── views/
    │               ├── hello.jsp               # Hello view
    │               ├── about.jsp               # About page
    │               ├── status.jsp              # Server status page
    │               └── error/
    │                   ├── 404.jsp             # Not found error page
    │                   └── 500.jsp             # Server error page
    └── test/
        └── java/
            └── com/springproject/
                └── controller/
                    └── HelloControllerTest.java # Unit tests
```

## Technology Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Java | 1.8+ | Programming language |
| Maven | 3.x | Build and dependency management |
| Spring Framework | 5.3.30 | MVC framework |
| Apache Tomcat | 9.0 | Application server |
| JSP/JSTL | 2.3/1.2 | View technology |
| JUnit | 4.13.2 | Unit testing |

## Prerequisites

- **JDK 8 or higher** - Download from [Oracle](https://www.oracle.com/java/technologies/downloads/) or [OpenJDK](https://openjdk.org/)
- **Apache Maven 3.x** - Download from [Maven](https://maven.apache.org/download.cgi)
- **Apache Tomcat 9.0** - Download from [Tomcat](https://tomcat.apache.org/download-90.cgi)
- **Eclipse IDE** (optional) - Download [Eclipse IDE for Enterprise Java Developers](https://www.eclipse.org/downloads/)

## Quick Start

### Using Maven Command Line

1. **Clone/Download the project**
   ```bash
   cd Project_MavenSpringWebApp
   ```

2. **Build the project**
   ```bash
   mvn clean install
   ```

3. **Run with embedded Tomcat**
   ```bash
   mvn tomcat7:run
   ```

4. **Access the application**
   Open browser: `http://localhost:8080/`

### Using Eclipse IDE

1. **Import Project**
   - File → Import → Maven → Existing Maven Projects
   - Select the project directory
   - Click Finish

2. **Update Maven Project**
   - Right-click project → Maven → Update Project
   - Check "Force Update" → OK

3. **Configure Server**
   - Right-click project → Properties → Targeted Runtimes
   - Select Apache Tomcat 9.0 → Apply

4. **Run on Server**
   - Right-click project → Run As → Run on Server
   - Select Tomcat 9.0 → Finish

## Available Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/` | GET | Home page (index.jsp) |
| `/hello` | GET | Spring controller greeting |
| `/hello?name=YourName` | GET | Personalized greeting |
| `/greet` | GET | Alternative greeting |
| `/about` | GET | Project information |
| `/status` | GET | Server status metrics |
| `/welcome.jsp` | GET | Welcome page |

## Maven Commands

```bash
# Clean and build
mvn clean install

# Run tests
mvn test

# Package as WAR
mvn package

# Run with embedded Tomcat
mvn tomcat7:run

# Generate project documentation
mvn site
```

## Key Concepts Demonstrated

### 1. Maven Project Structure
- Standard `src/main/java`, `src/main/webapp`, `src/test/java` layout
- `pom.xml` for dependency management
- WAR packaging for deployment

### 2. pom.xml Configuration
- Project coordinates (groupId, artifactId, version)
- Dependency management (Spring, Servlet API, JSTL, JUnit)
- Plugin configuration (compiler, WAR, Tomcat)
- Java version configuration (1.8)

### 3. Spring MVC Setup
- `web.xml` - DispatcherServlet configuration
- `spring-servlet.xml` - Component scanning, view resolver
- `@Controller` annotated classes
- `@GetMapping` request mappings

### 4. JSP Views
- JSTL tag library usage
- Model attribute access with EL expressions
- Error page configuration

## Deployment

### Deploy to External Tomcat

1. Build WAR file:
   ```bash
   mvn clean package
   ```

2. Copy `target/maven-spring-webapp.war` to Tomcat's `webapps/` directory

3. Start Tomcat:
   ```bash
   $CATALINA_HOME/bin/startup.sh   # Linux/Mac
   %CATALINA_HOME%\bin\startup.bat # Windows
   ```

4. Access at: `http://localhost:8080/maven-spring-webapp/`

## Troubleshooting

### Common Issues

**Build fails with Java version error:**
- Ensure `maven.compiler.source` and `maven.compiler.target` are set to 1.8 in pom.xml
- Verify JDK 8+ is installed and configured

**Server not found in Eclipse:**
- Window → Preferences → Server → Runtime Environments
- Add Apache Tomcat 9.0

**Dependencies not resolved:**
- Right-click project → Maven → Update Project
- Check "Force Update of Snapshots/Releases"

## Learning Resources

- [Spring Framework Documentation](https://docs.spring.io/spring-framework/docs/current/reference/html/)
- [Apache Maven Documentation](https://maven.apache.org/guides/)
- [Eclipse IDE Guide](https://www.eclipse.org/documentation/)
- [Apache Tomcat Documentation](https://tomcat.apache.org/tomcat-9.0-doc/)

## License

This project is created for educational purposes as part of the Coursera Java Fullstack Developer Specialization.

---

*Generated from course transcript: "Demo: Developing Spring Application Using Maven"*
