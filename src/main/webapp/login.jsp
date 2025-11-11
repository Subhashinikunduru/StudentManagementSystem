<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.Objects"%>
<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500&display=swap" rel="stylesheet">

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<!-- Bootstrap CSS (CDN) -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

<style>
    body{
        margin:0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #ff9a9e, #fad0c4);
        display:flex;
        justify-content:center;
        align-items:center;
        height:100vh;
    }
    .container{
        background:white;
        width:360px;
        padding:26px;
        border-radius:12px;
        box-shadow:0 4px 15px rgba(0,0,0,0.2);
    }
    .container h2{
        text-align:center;
        margin-bottom:18px;
        color:#333;
    }
    .input-field{
        display:flex;
        align-items:center;
        margin-bottom:14px;
        border:1px solid #ccc;
        padding:10px;
        border-radius:8px;
        background:#fafafa;
    }
    .input-field i{
        margin-right:10px;
        color:#444;
    }
    .input-field input{
        border:none;
        outline:none;
        width:100%;
        background:transparent;
        font-size:15px;
    }
    .btn{
        width:100%;
        padding:12px;
        border:none;
        background:#ff6f61;
        color:#fff;
        border-radius:8px;
        font-size:16px;
        cursor:pointer;
        opacity:0.5;
    }
    .btn:enabled{
        opacity:1;
    }
    .alert-inline { margin-bottom: 12px; }
</style>

<!-- Bootstrap JS (CDN) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
function validateLogin(){
    let username = document.getElementById("username").value.trim();
    let password = document.getElementById("password").value.trim();

    document.getElementById("loginBtn").disabled = !(username !== "" && password !== "");
}

// Auto-show bootstrap modal if server set loginSuccess attribute
function showSuccessModalIfNeeded() {
    // JSP will inject a small script call below if loginSuccess is true.
}
</script>

</head>
<body onload="validateLogin();">

<div class="container">
    <h2>Login</h2>

    <!-- Show server-side error if present -->
    <%
        String loginError = (String) request.getAttribute("loginError");
        Boolean loginSuccess = (Boolean) request.getAttribute("loginSuccess");
        String usernameDisplay = (String) request.getAttribute("usernameDisplay");
        String avatarUrl = (String) request.getAttribute("avatarUrl");
    %>

    <c:if test="${not empty loginError}">
        <!-- If you don't have JSTL, use scriptlet below -->
    </c:if>

    <% if (loginError != null) { %>
        <div class="alert alert-danger alert-inline" role="alert">
            <%= loginError %>
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login" method="post" oninput="validateLogin()">

        <div class="input-field">
            <i class="fa fa-user"></i>
            <input type="text" id="username" name="username" placeholder="Username" value="<%= request.getParameter("username") == null ? "" : request.getParameter("username") %>">
        </div>

        <div class="input-field">
            <i class="fa fa-lock"></i>
            <input type="password" id="password" name="password" placeholder="Password">
        </div>

        <button type="submit" class="btn" id="loginBtn" disabled>Login</button>

    </form>
</div>

<!-- Bootstrap Success Modal -->
<div class="modal fade" id="welcomeModal" tabindex="-1" aria-labelledby="welcomeModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header border-0">
        <h5 class="modal-title" id="welcomeModalLabel">Welcome</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body text-center">
        <img id="avatarImg" src="" alt="avatar" class="rounded-circle mb-3" style="width:100px;height:100px;object-fit:cover;">
        <h5 id="welcomeText"></h5>
      </div>
      <div class="modal-footer border-0">
        <a href="<%= request.getContextPath() %>/dashboard.jsp" class="btn btn-primary">Go to Home</a>
      </div>
    </div>
  </div>
</div>

<!-- If loginSuccess is set by servlet, populate and show modal -->
<% if (loginSuccess != null && loginSuccess) { 
       // safe fallback values
       String display = usernameDisplay != null ? usernameDisplay : request.getParameter("username");
       String avatar = avatarUrl != null ? avatarUrl : ("https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(display == null ? "" : display, "UTF-8") + "&background=4A90E2&color=fff&size=128");
%>
<script>
    (function(){
        // fill modal content
        document.getElementById('avatarImg').src = '<%= avatar %>';
        document.getElementById('welcomeText').innerText = 'Welcome, <%= display.replaceAll("'", "\\\\'") %>!';
        // show modal
        var myModal = new bootstrap.Modal(document.getElementById('welcomeModal'), { keyboard: false });
        myModal.show();
    })();
</script>
<% } %>

</body>
</html>
