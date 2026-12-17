# LumiTrack – Streetlight Complaint Management System

LumiTrack is a web-based Streetlight Complaint Management System developed to simplify the process of reporting, managing, assigning and monitoring streetlight-related complaints. It provides a centralized platform for handling complaints and coordinating maintenance activities.

The system aims to improve complaint management, support administrative monitoring and make the maintenance process more organized.

## Features

- **User Registration and Login:** Provides user registration and login functionality.
- **Complaint Submission:** Allows users to submit complaints related to streetlight issues.
- **Complaint Management:** Provides facilities to view and manage submitted complaints.
- **Complaint Assignment:** Supports assigning complaints for maintenance and resolution.
- **Maintenance Task Management:** Provides a section for managing maintenance tasks.
- **Feedback Management:** Allows feedback to be submitted and viewed.
- **Admin Dashboard:** Provides administrative access to complaint and system management functions.
- **Reports:** Includes a reporting section for monitoring complaint-related information.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| JSP | Server-side web development |
| HTML5 | Web page structure |
| CSS3 | Styling and layout |
| MySQL | Database management |
| JDBC | Database connectivity |
| Apache Ant | Project build automation |

## Project Structure

```text
LumiTrack/
│
├── nbproject/                 # NetBeans project configuration
│
├── src/
│   ├── conf/
│   └── java/
│       └── com/util/
│           ├── DBConnection.java
│           └── EmailSender.java
│
├── web/
│   ├── WEB-INF/
│   │   └── lib/               # Required JAR dependencies
│   ├── images/
│   ├── adminlogin.jsp
│   ├── complaint_form.jsp
│   ├── dashboard.jsp
│   ├── feedback.jsp
│   ├── login.jsp
│   ├── register.jsp
│   ├── reports.jsp
│   └── ...
│
├── build.xml
└── .gitignore
```

## Requirements

- Java Development Kit (JDK)
- MySQL Server
- MySQL Connector/J
- A JSP-compatible application server, such as GlassFish
- NetBeans IDE (recommended for opening and running the project)

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/dhanya-raju/LumiTrack.git
```

### 2. Open the Project

Open NetBeans IDE and import the cloned project as an existing project. Allow the IDE to recognize its Ant-based project configuration.

### 3. Configure the Database

Create the MySQL database and required tables according to the application's database structure and SQL queries.

Update the database connection settings through the environment variables used by `DBConnection.java`.

Configure the following variables:

| Variable | Description |
|---|---|
| `DB_URL` | MySQL JDBC connection URL |
| `DB_USERNAME` | MySQL username |
| `DB_PASSWORD` | MySQL password |

Example connection URL:

```text
jdbc:mysql://localhost:3306/your_database_name
```

Replace `your_database_name` with the actual database name used by your application.

### 4. Configure the Application Server

Configure a compatible JSP application server in NetBeans and associate it with the project.

### 5. Run the Application

Build and deploy the project through NetBeans or the configured application server.

Open the application using the local server URL provided after deployment.

## Future Enhancements

- Real-time complaint status notifications.
- Interactive map integration for identifying streetlight locations.
- Improved analytics and visualization of complaint data.
- Mobile-friendly interface and accessibility improvements.
- Enhanced security and role-based access management.

## Author

**Dhanya Raju**

GitHub: [dhanya-raju](https://github.com/dhanya-raju)

---

*LumiTrack – Making Streetlight Complaint Management More Organized and Efficient.*