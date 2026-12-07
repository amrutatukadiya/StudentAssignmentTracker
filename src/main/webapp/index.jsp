<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Assignment Tracker</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #eef2f3 0%, #d9e2ec 100%);
            min-height: 100vh;
            color: #1f2933;
        }

        /* Navbar */
        .navbar {
            background-color: #1e293b;
            color: white;
            padding: 16px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
        }
        .navbar h1 { font-size: 20px; letter-spacing: 0.5px; }
        .nav-btn {
            background: #3b82f6;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
        }
        .nav-btn:hover { background: #2563eb; }

        /* Screen 1: Home / Landing Page */
        .home-section {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 65px);
            padding: 20px;
        }
        .hero-card {
            background: white;
            max-width: 650px;
            width: 100%;
            padding: 45px 40px;
            border-radius: 14px;
            text-align: center;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }
        .badge-tag {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 18px;
        }
        .hero-card h2 {
            font-size: 32px;
            color: #0f172a;
            margin-bottom: 14px;
        }
        .hero-card p {
            color: #475569;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 28px;
        }
        .features {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 32px;
            flex-wrap: wrap;
        }
        .feature-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            color: #334155;
        }
        .start-btn {
            background: #2563eb;
            color: white;
            border: none;
            padding: 14px 32px;
            font-size: 16px;
            font-weight: 600;
            border-radius: 8px;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
            transition: transform 0.15s, background 0.2s;
        }
        .start-btn:hover {
            background: #1d4ed8;
            transform: translateY(-2px);
        }

        /* Screen 2: Tracker Dashboard */
        .tracker-section {
            max-width: 1000px;
            margin: 35px auto;
            padding: 0 20px;
            display: none;
        }
        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            margin-bottom: 25px;
        }
        .card h3 {
            margin-bottom: 16px;
            color: #1e293b;
            font-size: 18px;
        }
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
            gap: 12px;
        }
        input, select {
            padding: 10px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }
        input:focus, select:focus { border-color: #3b82f6; }
        .add-btn {
            background: #10b981;
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }
        .add-btn:hover { background: #059669; }

        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
        }
        th {
            background-color: #1e293b;
            color: white;
        }
        tr:hover { background-color: #f8fafc; }
        .delete-link {
            color: #ef4444;
            text-decoration: none;
            font-weight: 600;
            padding: 5px 10px;
            border-radius: 4px;
            background: #fee2e2;
        }
        .delete-link:hover { background: #fecaca; }
    </style>
</head>
<body>

    <!-- Top Navigation Bar -->
    <div class="navbar">
        <h1>Student Assignment Tracker</h1>
        <button class="nav-btn" id="toggleBtn" onclick="showHome()">Home</button>
    </div>

    <!-- PAGE 1: HOME PAGE -->
    <div id="homePage" class="home-section">
        <div class="hero-card">
            <span class="badge-tag">Academic Task Management Portal</span>
            <h2>Welcome to Student Assignment Tracker</h2>
            <p>
                Organize your coursework, monitor upcoming submission deadlines, and track assignment progress all in one clean dashboard.
            </p>
            <div class="features">
                <div class="feature-box">+ Add Assignments</div>
                <div class="feature-box">Track Deadlines</div>
                <div class="feature-box">Update Status Live</div>
            </div>
            <button class="start-btn" onclick="showTracker()">Open Assignment Tracker &rarr;</button>
        </div>
    </div>

    <!-- PAGE 2: TRACKER PAGE -->
    <div id="trackerPage" class="tracker-section">

        <!-- Add Assignment Card -->
        <div class="card">
            <h3>Add New Assignment</h3>
            <form action="tasks" method="post" class="form-grid" onsubmit="stayOnTracker()">
                <input type="hidden" name="action" value="add"/>
                <input type="text" name="studentName" placeholder="Student Name" required/>
                <input type="text" name="subject" placeholder="Subject (e.g. FSD)" required/>
                <input type="text" name="taskTitle" placeholder="Assignment Title" required/>
                <input type="date" name="deadline" required/>
                <select name="status">
                    <option value="PENDING">PENDING</option>
                    <option value="COMPLETED">COMPLETED</option>
                </select>
                <button type="submit" class="add-btn">+ Add Task</button>
            </form>
        </div>

        <!-- Assignments Table Card -->
        <div class="card">
            <div class="table-header">
                <h3>All Assignments</h3>
                <input type="text" id="search" onkeyup="filterTable()" placeholder="Search student or subject..." style="width: 260px;"/>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student Name</th>
                        <th>Subject</th>
                        <th>Title</th>
                        <th>Deadline</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <c:forEach var="t" items="${taskList}">
                        <tr>
                            <td>${t.id}</td>
                            <td><strong>${t.studentName}</strong></td>
                            <td>${t.subject}</td>
                            <td>${t.taskTitle}</td>
                            <td>${t.deadline}</td>
                            <td>
                                <form action="tasks" method="post" style="margin:0;" onsubmit="stayOnTracker()">
                                    <input type="hidden" name="action" value="update"/>
                                    <input type="hidden" name="id" value="${t.id}"/>
                                    <select name="status" onchange="stayOnTracker(); this.form.submit()">
                                        <option value="PENDING" ${t.status == 'PENDING' ? 'selected' : ''}>PENDING</option>
                                        <option value="COMPLETED" ${t.status == 'COMPLETED' ? 'selected' : ''}>COMPLETED</option>
                                    </select>
                                </form>
                            </td>
                            <td>
                                <a href="tasks?action=delete&id=${t.id}" class="delete-link"
                                   onclick="stayOnTracker(); return confirm('Delete this assignment?')">Delete</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        function showTracker() {
            document.getElementById("homePage").style.display = "none";
            document.getElementById("trackerPage").style.display = "block";
            document.getElementById("toggleBtn").innerText = "← Back to Home";
            document.getElementById("toggleBtn").onclick = showHome;
            sessionStorage.setItem("activeView", "tracker");
        }

        function showHome() {
            document.getElementById("trackerPage").style.display = "none";
            document.getElementById("homePage").style.display = "flex";
            document.getElementById("toggleBtn").innerText = "Go to Tracker →";
            document.getElementById("toggleBtn").onclick = showTracker;
            sessionStorage.setItem("activeView", "home");
        }

        function stayOnTracker() {
            sessionStorage.setItem("activeView", "tracker");
        }

        // Page reload hone par (Add / Update / Delete ke baad) tracker page hi khula rahega
        window.onload = function () {
            if (sessionStorage.getItem("activeView") === "tracker") {
                showTracker();
            } else {
                showHome();
            }
        };

        function filterTable() {
            let q = document.getElementById("search").value.toLowerCase();
            let rows = document.querySelectorAll("#tableBody tr");
            rows.forEach(r => {
                r.style.display = r.innerText.toLowerCase().includes(q) ? "" : "none";
            });
        }
    </script>

</body>
</html>