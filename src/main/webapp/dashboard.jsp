<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLEncoder" %>
<%
    // Example: replace with real values from session or request
    String studentName = (String) (session.getAttribute("studentName") != null ? session.getAttribute("studentName") : "Kunduru Subhashini");
    String username = (String) (session.getAttribute("username") != null ? session.getAttribute("username") : "subhashini");
    String avatar = "https://ui-avatars.com/api/?name=" + URLEncoder.encode(studentName, "UTF-8") + "&background=6A11CB&color=fff&size=128";
%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <title>Student Dashboard</title>

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- Font Awesome -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

  <!-- Chart.js -->
  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>

  <style>
    :root{
      --accent-1: linear-gradient(135deg,#6A11CB 0%,#2575FC 100%); /* purple -> blue */
      --accent-2: linear-gradient(135deg,#ff9966 0%,#ff5e62 100%); /* orange */
      --accent-3: linear-gradient(135deg,#56ab2f 0%,#a8e063 100%); /* green */
      --card-bg: rgba(255,255,255,0.95);
      --glass: rgba(255,255,255,0.08);
      --muted: #6c757d;
    }

    html,body{height:100%;}
    body{
      margin:0;
      font-family: "Poppins", "Segoe UI", Roboto, Arial;
      background: linear-gradient(180deg,#f6f7fb 0%, #eef2ff 100%);
      -webkit-font-smoothing:antialiased;
    }

    /* Layout */
    .dashboard {
      display: grid;
      grid-template-columns: 260px 1fr;
      min-height:100vh;
    }

    /* Sidebar */
    .sidebar {
      background: var(--accent-1);
      color: #fff;
      padding: 28px 18px;
      display:flex;
      flex-direction:column;
      gap:18px;
      position:sticky;
      top:0;
      height:100vh;
    }
    .brand {
      display:flex;
      gap:12px;
      align-items:center;
      margin-bottom:8px;
    }
    .brand .logo {
      width:48px;
      height:48px;
      border-radius:10px;
      background:linear-gradient(135deg,#fff3 0%,#fff1 100%);
      display:flex;
      align-items:center;
      justify-content:center;
      box-shadow: 0 6px 18px rgba(0,0,0,0.15);
    }
    .brand h3 { margin:0; font-size:18px; font-weight:600; color:#fff; }

    .nav-link {
      color: rgba(255,255,255,0.92);
      padding:10px 12px;
      border-radius:8px;
      display:flex;
      align-items:center;
      gap:10px;
      text-decoration:none;
      transition:background .18s ease, transform .08s ease;
      font-weight:500;
    }
    .nav-link:hover { background: rgba(255,255,255,0.08); transform:translateX(4px); }
    .nav-link.active { background: rgba(0,0,0,0.12); box-shadow: inset 0 0 15px rgba(0,0,0,0.06); }

    .sidebar .profile {
      margin-top:auto;
      padding-top:10px;
      border-top:1px solid rgba(255,255,255,0.06);
      display:flex;
      gap:10px;
      align-items:center;
    }
    .sidebar .profile img{width:44px; height:44px; border-radius:10px; border:2px solid rgba(255,255,255,0.12);}
    .profile .meta { font-size:13px; }
    .profile .meta .name { font-weight:600; }
    .profile .meta .role { color: #fff9; font-size:12px; }

    /* Main area */
    .main {
      padding:28px;
    }

    .topbar {
      display:flex;
      justify-content:space-between;
      align-items:center;
      gap:12px;
      margin-bottom:24px;
    }
    .search {
      flex:1;
      max-width:520px;
      display:flex;
      align-items:center;
      gap:8px;
      background:var(--card-bg);
      padding:8px 12px;
      border-radius:12px;
      box-shadow: 0 6px 20px rgba(18,38,63,0.04);
      border:1px solid rgba(16,24,40,0.04);
    }
    .search input {
      border:0; outline:0; background:transparent; width:100%;
    }

    .quick-icons { display:flex; gap:8px; align-items:center; }

    /* Cards */
    .cards {
      display:grid;
      grid-template-columns: repeat(4, 1fr);
      gap:16px;
      margin-bottom:22px;
    }
    .card {
      background: var(--card-bg);
      padding:18px;
      border-radius:12px;
      border:1px solid rgba(16,24,40,0.04);
      box-shadow: 0 6px 20px rgba(16,24,40,0.04);
      display:flex;
      gap:12px;
      align-items:center;
    }
    .card .icon {
      width:56px;
      height:56px;
      border-radius:12px;
      display:flex;
      align-items:center;
      justify-content:center;
      color:#fff;
      font-size:20px;
      flex-shrink:0;
      box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    }
    .card .body { flex:1; }
    .card .body .title { font-size:13px; color:var(--muted); }
    .card .body .value { font-size:20px; font-weight:700; margin-top:4px; }

    /* Two-column layout below */
    .grid-2 {
      display:grid;
      grid-template-columns: 1fr 420px;
      gap:18px;
      align-items:start;
    }

    /* Profile / Activity right column */
    .profile-card {
      background: linear-gradient(180deg, rgba(255,255,255,0.98), rgba(255,255,255,0.95));
      border-radius:12px;
      padding:18px;
      box-shadow: 0 10px 30px rgba(10,20,40,0.06);
      border:1px solid rgba(16,24,40,0.04);
    }

    .recent-activity { margin-top:12px; }
    .activity-item { display:flex; gap:10px; align-items:flex-start; padding:8px 0; border-bottom:1px dashed rgba(0,0,0,0.04); }
    .activity-item:last-child{ border-bottom:0; }

    /* Table */
    .table-card {
      margin-top:18px;
      background:var(--card-bg);
      padding:14px;
      border-radius:12px;
      border:1px solid rgba(16,24,40,0.04);
    }
    .course-badge { font-weight:600; padding:6px 9px; border-radius:8px; font-size:12px; color:#fff; }

    /* Responsive */
    @media (max-width: 1100px){
      .cards { grid-template-columns: repeat(2, 1fr); }
      .grid-2 { grid-template-columns: 1fr; }
      .dashboard { grid-template-columns: 1fr; }
      .sidebar { position:relative; height:auto; flex-direction:row; gap:8px; padding:12px; overflow:auto; }
      .sidebar .profile { display:none; }
      .main { padding:16px; }
    }
  </style>
</head>
<body>

<div class="dashboard">

  <!-- SIDEBAR -->
  <aside class="sidebar">
    <div class="brand">
      <div class="logo"><i class="fa-solid fa-graduation-cap fa-lg"></i></div>
      <div>
        <h3>StudySphere</h3>
        <div style="font-size:12px;opacity:0.95">Student Panel</div>
      </div>
    </div>

    <nav>
      <a href="#" class="nav-link active"><i class="fa-solid fa-chart-simple"></i> Dashboard</a>
      <a href="#" class="nav-link"><i class="fa-solid fa-book-open"></i> Courses</a>
      <a href="#" class="nav-link"><i class="fa-solid fa-calendar-check"></i> Attendance</a>
      <a href="#" class="nav-link"><i class="fa-solid fa-file-pen"></i> Assignments</a>
      <a href="#" class="nav-link"><i class="fa-solid fa-message"></i> Messages</a>
      <a href="#" class="nav-link"><i class="fa-solid fa-gear"></i> Settings</a>
    </nav>

    <div class="profile">
      <img src="<%= avatar %>" alt="avatar">
      <div class="meta">
        <div class="name"><%= studentName %></div>
        <div class="role">@<%= username %></div>
      </div>
    </div>
  </aside>

  <!-- MAIN -->
  <main class="main">

    <!-- TOPBAR -->
    <div class="topbar">
      <div class="search">
        <i class="fa fa-magnifying-glass" style="color:var(--muted)"></i>
        <input type="search" placeholder="Search courses, assignments, messages..." />
      </div>
      <div class="quick-icons">
        <button class="btn btn-sm" style="background:var(--accent-2); color:#fff; border-radius:10px;">
          <i class="fa-solid fa-plus"></i> New
        </button>
        <div style="width:12px"></div>
        <div class="dropdown">
          <button class="btn btn-sm" style="background:transparent; border:0;">
            <i class="fa-solid fa-bell" style="font-size:18px; color:#444;"></i>
          </button>
        </div>
      </div>
    </div>

    <!-- STAT CARDS -->
    <section class="cards">
      <div class="card">
        <div class="icon" style="background:linear-gradient(135deg,#6A11CB,#2575FC);"><i class="fa-solid fa-chart-line"></i></div>
        <div class="body">
          <div class="title">GPA</div>
          <div class="value">8.6</div>
        </div>
      </div>

      <div class="card">
        <div class="icon" style="background:linear-gradient(135deg,#ff9966,#ff5e62);"><i class="fa-solid fa-book"></i></div>
        <div class="body">
          <div class="title">Courses Enrolled</div>
          <div class="value">6</div>
        </div>
      </div>

      <div class="card">
        <div class="icon" style="background:linear-gradient(135deg,#00b09b,#96c93d);"><i class="fa-solid fa-calendar-days"></i></div>
        <div class="body">
          <div class="title">Attendance</div>
          <div class="value">92%</div>
        </div>
      </div>

      <div class="card">
        <div class="icon" style="background:linear-gradient(135deg,#f7971e,#ffd200);"><i class="fa-solid fa-trophy"></i></div>
        <div class="body">
          <div class="title">Rank</div>
          <div class="value">12</div>
        </div>
      </div>
    </section>

    <!-- MAIN GRID: Charts + Profile/Activity -->
    <div class="grid-2">

      <!-- Left column: charts + table -->
      <div>
        <div class="card" style="margin-bottom:16px;">
          <div style="width:60%; padding-right:12px;">
            <h5 style="margin:0 0 6px 0;">Performance (Last 6 months)</h5>
            <div style="color:var(--muted); font-size:13px;">Trend of marks across recent semesters</div>
            <canvas id="lineChart" style="max-width:100%; margin-top:12px;"></canvas>
          </div>

          <div style="width:40%; text-align:center; border-left:1px solid rgba(0,0,0,0.04); padding-left:14px;">
            <h6 style="margin-bottom:6px;">Current Semester</h6>
            <div style="font-size:22px; font-weight:700;">82%</div>
            <div style="color:var(--muted); margin-top:8px;">Overall average</div>
            <div style="margin-top:14px;">
              <div style="display:inline-block; padding:6px 10px; background:linear-gradient(90deg,#6A11CB,#2575FC); color:#fff; border-radius:8px; font-weight:600;">View Transcript</div>
            </div>
          </div>
        </div>

        <div class="table-card">
          <div style="display:flex; justify-content:space-between; align-items:center;">
            <h5 style="margin:0">Enrolled Courses</h5>
            <div style="font-size:13px; color:var(--muted)">Showing active courses</div>
          </div>

          <div style="overflow:auto; margin-top:12px;">
            <table class="table table-borderless align-middle">
              <thead>
                <tr>
                  <th>Course</th>
                  <th>Instructor</th>
                  <th>Progress</th>
                  <th>Schedule</th>
                </tr>
              </thead>
              <tbody>
                <tr>
                  <td>
                    <div style="font-weight:700">Data Structures</div>
                    <div style="font-size:12px; color:var(--muted)">CS201</div>
                  </td>
                  <td>Prof. Reddy</td>
                  <td><div class="progress" style="height:8px;"><div class="progress-bar" role="progressbar" style="width:70%"></div></div></td>
                  <td>Mon/Wed 10:00 - 11:15</td>
                </tr>
                <tr>
                  <td>
                    <div style="font-weight:700">Web Technologies</div>
                    <div style="font-size:12px; color:var(--muted)">CS302</div>
                  </td>
                  <td>Dr. Sharma</td>
                  <td><div class="progress" style="height:8px;"><div class="progress-bar bg-success" role="progressbar" style="width:84%"></div></div></td>
                  <td>Tue/Thu 12:00 - 13:15</td>
                </tr>
                <tr>
                  <td>
                    <div style="font-weight:700">Database Systems</div>
                    <div style="font-size:12px; color:var(--muted)">CS303</div>
                  </td>
                  <td>Prof. Rao</td>
                  <td><div class="progress" style="height:8px;"><div class="progress-bar bg-info" role="progressbar" style="width:56%"></div></div></td>
                  <td>Fri 09:00 - 11:00</td>
                </tr>
              </tbody>
            </table>
          </div>

        </div>
      </div>

      <!-- Right column: profile + activity -->
      <aside>
        <div class="profile-card">
          <div style="display:flex; gap:12px; align-items:center;">
            <img src="<%= avatar %>" alt="avatar" style="width:84px; height:84px; border-radius:12px; object-fit:cover; border:4px solid rgba(0,0,0,0.04);">
            <div>
              <h5 style="margin:0;"><%= studentName %></h5>
              <div style="color:var(--muted); margin-top:4px;">@<%= username %></div>
              <div style="margin-top:8px; display:flex; gap:8px;">
                <div style="background:linear-gradient(90deg,#6A11CB,#2575FC); color:#fff; padding:6px 10px; border-radius:8px; font-weight:600;">View Profile</div>
                <div style="background:linear-gradient(90deg,#56ab2f,#a8e063); color:#fff; padding:6px 10px; border-radius:8px; font-weight:600;">Message Mentor</div>
              </div>
            </div>
          </div>

          <div class="recent-activity">
            <h6 style="margin-top:14px; margin-bottom:8px;">Recent Activity</h6>

            <div class="activity-item">
              <div style="width:44px; height:44px; background:linear-gradient(135deg,#ff9966,#ff5e62); border-radius:10px; display:flex; align-items:center; justify-content:center; color:#fff;">
                <i class="fa-solid fa-file-lines"></i>
              </div>
              <div>
                <div style="font-weight:600">Assignment Submitted</div>
                <div style="color:var(--muted); font-size:13px;">Web Technologies — 2 hours ago</div>
              </div>
            </div>

            <div class="activity-item">
              <div style="width:44px; height:44px; background:linear-gradient(135deg,#6A11CB,#2575FC); border-radius:10px; display:flex; align-items:center; justify-content:center; color:#fff;">
                <i class="fa-solid fa-bell"></i>
              </div>
              <div>
                <div style="font-weight:600">New Announcement</div>
                <div style="color:var(--muted); font-size:13px;">Exam schedule released — 1 day ago</div>
              </div>
            </div>

            <div class="activity-item">
              <div style="width:44px; height:44px; background:linear-gradient(135deg,#00b09b,#96c93d); border-radius:10px; display:flex; align-items:center; justify-content:center; color:#fff;">
                <i class="fa-solid fa-check"></i>
              </div>
              <div>
                <div style="font-weight:600">Attendance Marked</div>
                <div style="color:var(--muted); font-size:13px;">Data Structures — Today</div>
              </div>
            </div>

          </div>
        </div>
      </aside>

    </div>

  </main>

</div>

<!-- Bootstrap bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
  // Line chart sample (Performance)
  const ctx = document.getElementById('lineChart').getContext('2d');
  const lineChart = new Chart(ctx, {
    type: 'line',
    data: {
      labels: ['Mar','Apr','May','Jun','Jul','Aug'],
      datasets: [{
        label: 'Marks (%)',
        data: [72, 78, 80, 76, 85, 82],
        borderWidth: 3,
        fill: true,
        tension: 0.35,
        backgroundColor: (ctx) => {
          const g = ctx.createLinearGradient(0,0,0,200);
          g.addColorStop(0, 'rgba(96, 50, 234, 0.20)');
          g.addColorStop(1, 'rgba(96,50,234,0.02)');
          return g;
        },
        borderColor: '#6A11CB',
        pointBackgroundColor: '#fff',
        pointBorderColor: '#6A11CB',
        pointRadius: 4
      }]
    },
    options: {
      plugins: { legend:{ display:false } },
      scales: {
        y: { beginAtZero:false, ticks:{ stepSize: 5, color: '#666' } },
        x: { ticks:{ color: '#666' } }
      },
      maintainAspectRatio: false
    }
  });

  // (Optional) small UI interactivity: highlight active nav
  document.querySelectorAll('.nav-link').forEach(function(a){
    a.addEventListener('click', function(e){
      document.querySelectorAll('.nav-link').forEach(n=>n.classList.remove('active'));
      this.classList.add('active');
    });
  });

</script>

</body>
</html>
