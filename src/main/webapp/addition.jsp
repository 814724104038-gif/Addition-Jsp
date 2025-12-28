<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Addition Program in JSP</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            margin: 0;
            padding: 40px 20px;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .calculator-box {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 100%;
            max-width: 500px;
            border: 1px solid #e0e0e0;
        }
        
        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 10px;
            font-size: 28px;
        }
        
        .subtitle {
            text-align: center;
            color: #7f8c8d;
            margin-bottom: 30px;
            font-size: 16px;
        }
        
        .input-section {
            margin-bottom: 25px;
        }
        
        .input-label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #34495e;
            font-size: 16px;
        }
        
        .input-box {
            width: 100%;
            padding: 14px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            transition: border 0.3s;
            background: #f8f9fa;
        }
        
        .input-box:focus {
            border-color: #3498db;
            outline: none;
            background: white;
        }
        
        .submit-btn {
            background: linear-gradient(to right, #3498db, #2980b9);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            width: 100%;
            margin-top: 10px;
            transition: all 0.3s;
        }
        
        .submit-btn:hover {
            background: linear-gradient(to right, #2980b9, #1f6396);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(41, 128, 185, 0.3);
        }
        
        .result-section {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px dashed #eee;
            display: none;
            animation: fadeIn 0.8s;
        }
        
        .result-section.show {
            display: block;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .result-title {
            color: #27ae60;
            font-size: 22px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .calculation-box {
            background: #e8f8f1;
            border-radius: 10px;
            padding: 25px;
            border-left: 5px solid #27ae60;
            margin-bottom: 20px;
        }
        
        .calculation {
            font-size: 24px;
            color: #2c3e50;
            text-align: center;
            margin-bottom: 10px;
        }
        
        .answer {
            font-size: 36px;
            font-weight: bold;
            color: #27ae60;
            text-align: center;
            display: block;
            margin-top: 10px;
        }
        
        .integer-calculation {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
            text-align: center;
            color: #7f8c8d;
            font-size: 16px;
        }
        
        .footer-note {
            text-align: center;
            margin-top: 25px;
            color: #95a5a6;
            font-size: 14px;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .reset-link {
            display: inline-block;
            margin-top: 15px;
            color: #3498db;
            text-decoration: none;
            font-weight: bold;
        }
        
        .reset-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="calculator-box">
        <h2>Addition Program in JSP</h2>
        <p class="subtitle">Enter two numbers to perform addition</p>
        
        <form method="get">
            <div class="input-section">
                <label class="input-label">Enter the First Number:</label>
                <input type="number" class="input-box" name="num1" 
                       placeholder="Enter the first number"
                       value="<%= request.getParameter("num1") != null ? request.getParameter("num1") : "" %>"
                       step="any" required>
            </div>
            
            <div class="input-section">
                <label class="input-label">Enter the Second Number:</label>
                <input type="number" class="input-box" name="num2" 
                       placeholder="Enter the second number"
                       value="<%= request.getParameter("num2") != null ? request.getParameter("num2") : "" %>"
                       step="any" required>
            </div>
            
            <button type="submit" class="submit-btn">➕ Add Numbers</button>
        </form>
        
        <%-- Java Logic --%>
        <%
            String num1Str = request.getParameter("num1");
            String num2Str = request.getParameter("num2");
            
            boolean showResult = false;
            double num1 = 0, num2 = 0, sum = 0;
            boolean isInteger = false;
            int intNum1 = 0, intNum2 = 0, intSum = 0;
            
            if (num1Str != null && num2Str != null && 
                !num1Str.trim().isEmpty() && !num2Str.trim().isEmpty()) {
                try {
                    num1 = Double.parseDouble(num1Str);
                    num2 = Double.parseDouble(num2Str);
                    sum = num1 + num2;
                    showResult = true;
                    
                    // Check if both are integers
                    if (num1 == (int)num1 && num2 == (int)num2) {
                        isInteger = true;
                        intNum1 = (int)num1;
                        intNum2 = (int)num2;
                        intSum = intNum1 + intNum2;
                    }
                } catch (NumberFormatException e) {
                    // Error handled by browser validation
                }
            }
        %>
        
        <%-- Display Results --%>
        <% if (showResult) { %>
            <div class="result-section show">
                <div class="result-title">📊 Addition Result</div>
                
                <div class="calculation-box">
                    <div class="calculation">
                        <%= num1 %> + <%= num2 %> =
                    </div>
                    <span class="answer"><%= sum %></span>
                </div>
                
                <% if (isInteger) { %>
                    <div class="integer-calculation">
                        <strong>Integer Calculation:</strong><br>
                        <%= intNum1 %> + <%= intNum2 %> = <strong><%= intSum %></strong>
                    </div>
                <% } %>
                
                <div class="footer-note">
                    ✅ Calculation successful | JSP Program
                    <br>
                    <a href="<%= request.getRequestURI() %>" class="reset-link">
                        🔄 Calculate with new numbers
                    </a>
                </div>
            </div>
        <% } else if (num1Str != null || num2Str != null) { %>
            <%-- Show empty result section if form was submitted but invalid --%>
            <div class="result-section show">
                <div style="text-align: center; color: #e74c3c; padding: 20px;">
                    ⚠️ Please enter valid numbers in both fields
                </div>
            </div>
        <% } %>
    </div>
    
    <script>
        // Focus first input on page load
        window.addEventListener('load', function() {
            document.querySelector('input[name="num1"]').focus();
        });
        
        // Show loading state on submit
        document.querySelector('form').addEventListener('submit', function() {
            const btn = document.querySelector('.submit-btn');
            btn.innerHTML = '⏳ Calculating...';
            btn.disabled = true;
            
            setTimeout(() => {
                btn.innerHTML = '➕ Add Numbers';
                btn.disabled = false;
            }, 1000);
        });
    </script>
</body>
</html>