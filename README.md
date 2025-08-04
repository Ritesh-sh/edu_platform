# 🎓 EduPlatform

EduPlatform is a web-based educational management system built with Java, JSP, and Tomcat. It streamlines user, course, branch, and academic management for administrators, faculty, and students.

---

## 🚀 Features

- **Role-Based Dashboards**
  - **Admin:** Manage users, courses, branches, and faculty.
  - **Faculty:** View/manage assigned courses, enter grades, track attendance.
  - **Student:** View courses, grades, attendance, and faculty info.

- **User Authentication:** Secure login/logout for all roles.
- **Profile Management:** View and update personal details.
- **Course & Branch Management:** Add, view, and delete courses/branches.
- **Faculty Assignment:** Assign faculty to courses and branches.
- **Student Performance:** Faculty can record grades and attendance.

---

## 🗂️ Project Structure

```
lab5/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/
│       │       ├── dao/
│       │       ├── model/
│       │       ├── servlet/
│       │       └── util/
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           ├── admin-dashboard.jsp
│           ├── faculty-dashboard.jsp
│           └── student-dashboard.jsp
├── .smarttomcat/
│   └── lab5/
│       └── conf/
│           └── tomcat-users.xml
├── pom.xml
└── README.md
```

---

## ⚙️ Setup & Installation

1. **Clone the repository**
   ```sh
   git clone <your-repo-url>
   cd lab5
   ```

2. **Configure the database**
   - Update DB settings in `src/main/java/com/example/util/DBUtil.java`.

3. **Build the project**
   ```sh
   mvn clean package
   ```

4. **Deploy to Tomcat**
   - Copy the WAR from `target/` to your Tomcat `webapps/` directory, or use SmartTomcat in your IDE.

---

## 🖥️ Usage

- Visit: `http://localhost:8080/lab5/`
- Log in with your credentials.
- Dashboard and features are shown based on your role.

---

## ✨ Animations & UI

EduPlatform features a modern, animated UI using CSS transitions and effects:

- **Animated Navigation:** Smooth transitions between dashboard sections.
- **Interactive Cards:** Hover effects and animated highlights for dashboard widgets.
- **Loading Spinners:** Animated loaders for data fetch operations.
- **Modal Popups:** Fade-in/fade-out modals for user actions.

> *All animations are implemented using CSS3 and JavaScript for a seamless user experience.*

---

## 🔒 Configuration

- **Tomcat Users/Roles:**  
  `.smarttomcat/lab5/conf/tomcat-users.xml`
- **Web Deployment:**  
  `src/main/webapp/WEB-INF/web.xml`

---

## 📄 License

This project is licensed under the Apache License 2.0. See [LICENSE](LICENSE) for details.

---

## 👤 Authors

- Your Name
- Contributors

---

## 📬 Contact

For questions or support, open an issue or email [your-email@example.com](mailto:your-email@example.com).
