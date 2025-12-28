JSP Addition Program 🔢
A simple yet professional addition calculator built using JSP (JavaServer Pages) with a clean user interface. This program demonstrates the integration of HTML forms with Java logic in a single JSP file.

🌟 Features
Single JSP File: HTML + Java logic combined

User-Friendly Interface: Clean, modern design

Real-time Calculation: Instant addition results

Input Validation: Both client and server-side validation

Number Persistence: Input values retained after submission

Integer Detection: Automatically identifies integer calculations

Responsive Design: Works on all devices

Error Handling: Graceful error messages

🛠️ Technologies Used
Java Server Pages (JSP)

Jakarta Servlet API (Tomcat 10.1)

HTML5

CSS3 (with modern gradients and animations)

JavaScript (for enhanced UX)

Apache Tomcat 10.1 (Server)

📋 Requirements
Java JDK 8 or higher

Apache Tomcat 10.1

Eclipse IDE (or any Java IDE)

Web browser

🚀 How to Run
Step 1: Setup in Eclipse
Open Eclipse IDE

Create new Dynamic Web Project

Set Target Runtime to Apache Tomcat v10.1

Create addition.jsp in WebContent folder

Copy the JSP code into the file

Step 2: Configure Tomcat
Add Tomcat 10.1 server to Eclipse

Ensure jakarta.servlet API is in build path

Deploy project to Tomcat server

Step 3: Run Application
Right-click project → Run As → Run on Server

Select Tomcat 10.1 server

Open browser: http://localhost:8080/YourProjectName/addition.jsp

📁 Project Structure
text
JSP-Addition-Program/
├── WebContent/
    |---screenshots
│   ├── addition.jsp          # Main JSP file
│   └── WEB-INF/
│       ├── web.xml           # Deployment descriptor
│       └── lib/              # Library folder
├── src/                      # Java source (optional)
└── README.md                 # This file
💻 Code Highlights
HTML Form
html
<form method="get">
    <input type="number" name="num1" placeholder="Enter first number">
    <input type="number" name="num2" placeholder="Enter second number">
    <button type="submit">➕ Add Numbers</button>
</form>
Java Logic (Scriptlet)
jsp
<%
    String num1Str = request.getParameter("num1");
    String num2Str = request.getParameter("num2");
    
    if(num1Str != null && num2Str != null) {
        double num1 = Double.parseDouble(num1Str);
        double num2 = Double.parseDouble(num2Str);
        double sum = num1 + num2;
%>
        <div class="result"><%= num1 %> + <%= num2 %> = <%= sum %></div>
<%
    }
%>
CSS Styling
css
.calculator-box {
    background: white;
    border-radius: 15px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.1);
    padding: 40px;
    max-width: 500px;
    margin: auto;
}
🎯 Learning Objectives
This project demonstrates:

JSP Fundamentals: Mixing HTML with Java code

Form Handling: Processing user input with request.getParameter()

Type Conversion: Converting strings to numbers with Integer.parseInt()/Double.parseDouble()

Session Management: Preserving form values after submission

Error Handling: Graceful handling of invalid inputs

Web Development: Client-server interaction model

🔧 Customization Options
Add More Operations
jsp
<select name="operation">
    <option value="add">Addition (+)</option>
    <option value="subtract">Subtraction (-)</option>
    <option value="multiply">Multiplication (×)</option>
    <option value="divide">Division (÷)</option>
</select>
Add Database Connectivity
jsp
<%@ page import="java.sql.*" %>
<%
    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/db", "user", "pass");
    // Store calculation history
%>
Add Session Tracking
jsp
<%
    session.setAttribute("lastCalculation", num1 + " + " + num2 + " = " + sum);
%>
🚨 Troubleshooting
Issue	Solution
404 Error	Check JSP file location in WebContent folder
500 Error	Verify Tomcat 10.1 uses jakarta.* not javax.*
ClassNotFoundException	Add Tomcat server runtime to build path
Numbers not calculating	Check Integer.parseInt() for valid inputs
Form values not persisting	Ensure value attribute has proper JSP expression
📊 Sample Output
text
Enter the First Number: 38
Enter the Second Number: 16

[Add Numbers Button]

📊 Addition Result
38.0 + 16.0 = 54.0

Integer Calculation: 38 + 16 = 54
✅ Calculation successful | JSP Program
🤝 Contributing
Fork the repository

Create a feature branch

Commit your changes

Push to the branch

Open a Pull Request

📝 License
This project is created for educational purposes. Feel free to use and modify.

🙏 Acknowledgments
Apache Tomcat team for the excellent server

Eclipse Foundation for the IDE

Java Community for continuous support

👨‍💻 Developer
Your Name
Computer Science Student
📍 Chennai, India
✉️ your.email@example.com

⭐ If you find this project helpful, give it a star!

Last Updated: December 2024
Built with ❤️ using JSP and Tomcat 10.1

