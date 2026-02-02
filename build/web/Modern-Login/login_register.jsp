<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login-register.css">
        <title>Login | Register</title>
    </head>

    <body>

        <div class="container" id="container">

            <!-- ================= SIGN UP ================= -->
            <div class="form-container sign-up">
                <form action="register" method="post">
                    <h1>Create Account</h1>

                    <div class="social-icons">
                        <a href="#" class="icon"><i class="fa-brands fa-google-plus-g"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-github"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-linkedin-in"></i></a>
                    </div>

                    <span>or use your email for registration</span>

                    <input type="text" name="username" placeholder="Name" required>
                    <input type="email" name="email" placeholder="Email" required>
                    <input type="password" name="password" placeholder="Password" required>

                    <button type="submit" name="action"  >Sign Up</button>

                    <c:if test="${not empty registerError}">
                        <p style="color:red">${registerError}</p>
                    </c:if>
                </form>
            </div>

            <!-- ================= SIGN IN ================= -->
            <div class="form-container sign-in">
                <form action="login" method="post">
                    <h1>Sign In</h1>

                    <div class="social-icons">
                        <a href="#" class="icon"><i class="fa-brands fa-google-plus-g"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-github"></i></a>
                        <a href="#" class="icon"><i class="fa-brands fa-linkedin-in"></i></a>
                    </div>

                    <span>or use your email password</span>

                    <input type="email" name="email" placeholder="Email" required>
                    <input type="password" name="password" placeholder="Password" required>

                    <a href="#">Forget Your Password?</a>
                    <div class="nho">
                    <input type="checkbox" name="remember" value="1">
                    <label class="remember-link">Remember me</label>
                     </div>

                    <button type="submit" name="action"   >Sign In</button>

                    <c:if test="${not empty loginError}">
                        <p style="color:red">${loginError}</p>
                    </c:if>
                </form>
            </div>

            <!-- ================= TOGGLE ================= -->
            <div class="toggle-container">
                <div class="toggle">
                    <div class="toggle-panel toggle-left">
                        <h1>Welcome Back!</h1>
                        <p>Enter your personal details to use all of site features</p>
                        <button class="hidden" id="login">Sign In</button>
                    </div>

                    <div class="toggle-panel toggle-right">
                        <h1>Hello, Friend!</h1>
                        <p>Register with your personal details to use all of site features</p>
                        <button class="hidden" id="register">Sign Up</button>
                    </div>
                </div>
            </div>

        </div>

        <script src="${pageContext.request.contextPath}/js/script.js"></script>

    </body>
</html>
