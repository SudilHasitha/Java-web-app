# Event Planning System

## Overview
The Event Planning System is a Java-based web application designed to manage events. It allows users to add, update, search, and delete events, as well as handle user authentication.

## Features
- Add, update, and delete events.
- Search for events.
- User authentication (login and registration).
- Responsive user interface with JSP and CSS.

## Prerequisites
To run this project locally, ensure you have the following installed:
- Java Development Kit (JDK) 8 or higher
- Apache Tomcat 9
- MySQL Database
- Eclipse IDE (optional, for development)

## Setup Instructions

### 1. Clone the Repository
```bash
git clone <repository-url>
cd EventPlaning
```

### 2. Configure the Database
1. Create a MySQL database (e.g., `event_planning`).
2. Import the `tableCreation.sql` file to set up the database schema.
3. Update the database connection details in `WebContent/META-INF/context.xml`:
   ```xml
   <Resource name="jdbc/EventDB" 
             auth="Container" 
             type="javax.sql.DataSource" 
             username="your-username" 
             password="your-password" 
             driverClassName="com.mysql.cj.jdbc.Driver" 
             url="jdbc:mysql://localhost:3306/event_planning"/>
   ```

### 3. Build the Project
1. Open the project in Eclipse.
2. Right-click the project and select `Run As > Maven Build` (if using Maven).
3. Ensure the `build/classes` directory contains the compiled `.class` files.

### 4. Deploy to Tomcat
1. Copy the `EventPlaningSystem` folder to the `webapps` directory of your Tomcat server.
2. Start the Tomcat server.
3. Access the application at `http://localhost:8080/EventPlaningSystem`.

### 5. Run the Application
- Navigate to the login page (`login.jsp`) to log in or register.
- Use the event management features to add, update, or search for events.

## Project Structure
- **src/**: Contains Java source files.
- **WebContent/**: Contains JSP files, CSS, JavaScript, and other static resources.
- **WEB-INF/**: Contains configuration files like `web.xml` and libraries.
- **build/**: Contains compiled `.class` files.

## Libraries Used
- JSTL (JavaServer Pages Standard Tag Library)
- MySQL Connector/J

## License
This project is licensed under the MIT License. Feel free to use and modify it as needed.
