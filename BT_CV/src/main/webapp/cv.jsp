<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>CV - Trương Ngọc Ý Nhi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #E8F4FA; /* nền nhạt */
            background-image:
                repeating-linear-gradient(
                    0deg,
                    transparent,
                    transparent 186px,
                    white 186px,
                    white 189px
                ),
                repeating-linear-gradient(
                    90deg,
                    transparent,
                    transparent 186px,
                    white 186px,
                    white 189px
                );
            padding: 2rem;
        }

        .cv-box {
            background: #fff;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 8px rgba(0,0,0,0.08);
        }

        .cv-box-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .cv-box-header h5 {
            margin: 0;
            font-size: 18px;
            font-weight: 600;
            color: #2979FF;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .cv-box hr {
            margin: 8px 0 15px 0;
            border-top: 2px solid #cccccc;
        }

        .cv-subtitle {
            font-weight: 600;
            color: #2979FF;
        }

        .cv-badge {
            background: #E8F4FA;
            color: #2979FF;
            padding: 2px 10px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 500;
            margin-left: 10px;
        }

        .cv-role {
            font-weight: 600;
            margin: 4px 0;
            color: black;
        }

        h2.cv-name {
            font-size: 32px;
            font-weight: 700;
            color: #2979FF;
            margin-bottom: 1rem;
        }

        .profile-img {
            width: 160px;
            height: 160px;
            border-radius: 50%;
            object-fit: cover;
        }

        .contact-info p {
            margin: 2px 0;
        }

        .cv-box p,
        .cv-box li {
            color: #878787;
            font-size: 15px;
        }

        .cv-box ul {
            list-style: none;
            padding-left: 1rem;
        }
        .cv-box ul li::before {
            content: "- ";
            color: #878787;
            font-weight: bold;
        }
        .badge-custom {
            background-color: #E8F4FA;
            color: #2979FF;
            border-radius: 50px;
            padding: 6px 10px;
            font-size: 14px;
        }

        .gap-4 { gap: 1.5rem; }
    </style>
</head>
<body>
<div class="container">
<%
    Person p = (Person) request.getAttribute("person");
    if (p == null) {
%>
    <div class="alert alert-warning">Không tìm thấy dữ liệu CV. Vui lòng mở qua Servlet /cv.</div>
<%
    } else {
%>

    <div class="cv-box mb-5">
        <div class="row g-4 align-items-start">
            <!-- Ảnh -->
            <div class="col-md-3 text-center">
                <img src="<%= p.getAvatar() %>" alt="Ảnh cá nhân" class="profile-img">
            </div>
            <div class="col-md-9">
                <h2 class="cv-name"><%= p.getFullName() %></h2>
                <h7 style="color: #2979FF; font-size: 15px"><%= p.getTitle() %></h7><hr>
                <div class="row">
                    <div class="col-md-6 contact-info">
                        <p class="p-2"><i class="bi bi-calendar-event"> </i> <%= p.getDob() %></p>
                        <p class="p-2"><i class="bi bi-envelope"> </i> <%= p.getEmail() %></p>
                        <p class="p-2"><i class="bi bi-geo-alt"> </i> <%= p.getAddress() %></p>
                    </div>
                    <div class="col-md-6 contact-info">
                        <p class="p-2"><i class="bi bi-telephone"></i> <%= p.getPhone() %></p>
                        <p class="p-2"><i class="bi bi-facebook"></i> <%= p.getFacebook() %></p>
                        <p class="p-2"><i class="bi bi-person"></i> <%= p.getGender() %></p>
                    </div>
                </div>
            </div>
        </div>

        <hr>
        <div class="mt-3 text-justify">
            <p><%= p.getObjective() %></p>
        </div>
    </div>

    <!-- Hai cột -->
    <div class="row g-4">
        <!-- Cột trái -->
        <div class="col-md-6 d-flex flex-column gap-4">

            <!-- Học vấn -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-mortarboard"></i> Học vấn</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <%
                    List<Education> eds = p.getEducation();
                    if (eds != null) {
                        for (Education e : eds) {
                %>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="cv-subtitle"><%= e.getSchool() %></span>
                        <span class="cv-badge"><%= e.getPeriod() %></span>
                    </div>
                    <p class="cv-role"><%= e.getMajor() %></p>
                    <p><%= e.getResult() %></p>
                <%
                        }
                    }
                %>
            </div>

            <!-- Kinh nghiệm -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-briefcase"></i> Kinh nghiệm</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <%
                    List<Experience> exps = p.getExperience();
                    if (exps != null) {
                        for (Experience ex : exps) {
                %>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="cv-subtitle"><%= ex.getCompany() %></span>
                        <span class="cv-badge"><%= ex.getPeriod() %></span>
                    </div>
                    <p class="cv-role"><%= ex.getPosition() %></p>
                    <ul>
                        <%
                            if (ex.getDetails() != null) {
                                for (String d : ex.getDetails()) {
                        %>
                            <li><%= d %></li>
                        <%
                                }
                            }
                        %>
                    </ul>
                    <br>
                <%
                        }
                    }
                %>
            </div>

            <!-- Hoạt động -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-star"></i> Hoạt động</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <%
                    List<Activity> acts = p.getActivities();
                    if (acts != null) {
                        for (Activity a : acts) {
                %>
                    <div class="d-flex justify-content-between align-items-center">
                        <span class="cv-subtitle"><%= a.getOrganization() %></span>
                        <span class="cv-badge"><%= a.getPeriod() %></span>
                    </div>
                    <p class="cv-role"><%= a.getRole() %></p>
                    <ul>
                        <%
                            if (a.getDetails() != null) {
                                for (String d : a.getDetails()) {
                        %>
                            <li><%= d %></li>
                        <%
                                }
                            }
                        %>
                    </ul>
                    <br>
                <%
                        }
                    }
                %>
            </div>

        </div>

        <!-- Cột phải -->
        <div class="col-md-6 d-flex flex-column gap-4">

            <!-- Kỹ năng -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-pencil-square"></i> Kỹ năng</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <ul>
                    <%
                        List<Skill> sks = p.getSkills();
                        if (sks != null) {
                            for (Skill s : sks) {
                    %>
                        <p class="cv-role"><%= s.getCategory() %>:</p>
                        <%
                            if (s.getDetails() != null) {
                                for (String d : s.getDetails()) {
                        %>
                            <li><%= d %></li>
                        <%
                                }
                            }
                        %>
                    <%
                            }
                        }
                    %>
                </ul>
            </div>

            <!-- Danh hiệu -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-award"></i> Danh hiệu & Giải thưởng</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <%
                    List<Award> aws = p.getAwards();
                    if (aws != null) {
                        for (Award aw : aws) {
                %>
                    <p>
                        <span class="cv-badge"><%= aw.getPeriod() %></span>
                    </p>
                    <ul>
                    <%
                        if (aw.getTitles() != null) {
                            for (String t : aw.getTitles()) {
                    %>
                        <li><%= t %></li>
                    <%
                            }
                        }
                    %>
                    </ul>
                <%
                        }
                    }
                %>
            </div>

            <!-- Sở thích -->
            <div class="cv-box">
                <div class="cv-box-header">
                    <h5><i class="bi bi-heart"></i> Sở thích</h5>
                    <span class="badge-custom">
                        <i class="bi bi-three-dots-vertical"></i>
                    </span>
                </div>
                <hr>
                <%
                    List<Hobby> hbs = p.getHobbies();
                    if (hbs != null) {
                        for (Hobby hb : hbs) {
                %>
                    <p class="cv-role"><%= hb.getCategory() %>:</p>
                    <ul>
                        <%
                            if (hb.getDetails() != null) {
                                for (String d : hb.getDetails()) {
                        %>
                            <li><%= d %></li>
                        <%
                                }
                            }
                        %>
                    </ul>
                <%
                        }
                    }
                %>
            </div>

        </div>
    </div>

<% } %>
</div>
</body>
</html>
