<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Student Registration</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500&display=swap" rel="stylesheet">

    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        :root{
            --primary-grad: linear-gradient(135deg,#74ebd5 0%,#ACB6E5 100%);
            --btn-grad: linear-gradient(90deg,#4A90E2,#6A11CB);
            --card-bg: rgba(255,255,255,0.96);
            --muted: #6c757d;
        }

        html,body { height:100%; margin:0; font-family:'Poppins',sans-serif; -webkit-font-smoothing:antialiased; }
        body{
            background: var(--primary-grad);
            display:flex;
            align-items:center;
            justify-content:center;
            padding:28px;
        }

        .container{
            width:420px;
            background: var(--card-bg);
            border-radius:14px;
            padding:28px;
            box-shadow: 0 12px 40px rgba(18,38,63,0.12);
            border: 1px solid rgba(0,0,0,0.04);
        }

        .logo {
            display:flex;
            align-items:center;
            gap:12px;
            margin-bottom:6px;
        }
        .logo .icon{
            width:52px; height:52px; border-radius:12px;
            display:flex; align-items:center; justify-content:center;
            font-size:22px; color:#fff;
            background: linear-gradient(135deg,#4A90E2,#6A11CB);
            box-shadow: 0 8px 20px rgba(74,144,226,0.18);
        }
        .logo h1 { margin:0; font-size:20px; color:#222; }

        h2 { margin:8px 0 18px 0; font-size:18px; color:#222; text-align:center; }

        .input-field{
            display:flex;
            align-items:center;
            gap:12px;
            padding:10px;
            border-radius:10px;
            margin-bottom:14px;
            background:#fbfdff;
            border:1px solid rgba(16,24,40,0.04);
            transition: box-shadow .12s ease, transform .06s ease;
        }
        .input-field:focus-within{
            box-shadow: 0 6px 18px rgba(74,144,226,0.12);
            transform: translateY(-1px);
            border-color: rgba(74,144,226,0.6);
        }
        .input-field i { color:#4A4A4A; width:20px; text-align:center; font-size:16px; }
        .input-field input{
            border:0; outline:0; width:100%; background:transparent; font-size:15px;
        }

        .btn {
            width:100%;
            padding:12px;
            border-radius:10px;
            border:0;
            font-weight:600;
            font-size:15px;
            color:#fff;
            cursor:pointer;
            background: var(--btn-grad);
            box-shadow: 0 12px 30px rgba(74,144,226,0.12);
            opacity:0.55;
            transition: opacity .12s ease, transform .08s ease;
        }
        .btn:enabled { opacity:1; }
        .btn:active { transform: translateY(1px); }

        .note { text-align:center; color:var(--muted); font-size:13px; margin-top:10px; }

        .error {
            color:#b00020;
            font-size:13px;
            margin-top:6px;
            display:none;
        }

        @media (max-width:480px){
            .container { width:100%; padding:18px; border-radius:12px; }
        }
    </style>

    <script>
        // validate on input and show simple mobile hint
        function validateForm(){
            var username = (document.getElementById('username').value || '').trim();
            var fullname = (document.getElementById('fullname').value || '').trim();
            var password = (document.getElementById('password').value || '').trim();
            var mobile = (document.getElementById('mobile').value || '').trim();

            var mobileValid = /^\d{10}$/.test(mobile);

            // show mobile error text
            var mobileErr = document.getElementById('mobileErr');
            if(mobile.length > 0 && !mobileValid){
                mobileErr.style.display = 'block';
            } else {
                mobileErr.style.display = 'none';
            }

            var submitBtn = document.getElementById('submitBtn');
            if(username !== '' && fullname !== '' && password !== '' && mobileValid){
                submitBtn.disabled = false;
            } else {
                submitBtn.disabled = true;
            }
        }

        // keep button disabled on page load until input triggers validation
        window.addEventListener('DOMContentLoaded', function(){
            validateForm();
        });
    </script>
</head>
<body>

<div class="container">
    <div class="logo">
        <div class="icon"><i class="fa-solid fa-graduation-cap"></i></div>
        <div>
            <h1>StudySphere</h1>
            <div style="font-size:12px; color: #6b7280;">Create your student account</div>
        </div>
    </div>

    <h2>Register</h2>

    <!-- use scriptlet for contextPath to avoid EL issues in some setups -->
    <form action="<%= request.getContextPath() %>/register" method="post" oninput="validateForm()">

        <div class="input-field">
            <i class="fa fa-user"></i>
            <input type="text" id="username" name="username" placeholder="Username" autocomplete="username" />
        </div>

        <div class="input-field">
            <i class="fa fa-id-card"></i>
            <input type="text" id="fullname" name="fullname" placeholder="Full name" autocomplete="name" />
        </div>

        <div class="input-field">
            <i class="fa fa-lock"></i>
            <input type="password" id="password" name="password" placeholder="Password" autocomplete="new-password" />
        </div>

        <div class="input-field">
            <i class="fa fa-phone"></i>
            <input type="text" id="mobile" name="mobile" placeholder="Mobile number (10 digits)" inputmode="numeric" />
        </div>

        <div id="mobileErr" class="error">Mobile must be exactly 10 digits.</div>

        <button type="submit" id="submitBtn" class="btn" disabled>Register</button>

        <div class="note">All fields are required — password is stored securely on server.</div>
    </form>
</div>

</body>
</html>
