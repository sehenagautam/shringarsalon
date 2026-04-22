<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Shringar Beauty Salon</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-dashboard.css?v=20260422-1">
</head>
<body class="admin-body">
    <div class="dashboard-shell">
        <aside class="dashboard-sidebar">
            <a class="brand-panel" href="${pageContext.request.contextPath}/home">
                <img src="${pageContext.request.contextPath}/images/logo.png" alt="Shringar Beauty Salon">
                <span>Admin Suite</span>
            </a>

            <nav class="admin-nav" aria-label="Admin navigation">
                <a class="admin-nav-link active" href="${pageContext.request.contextPath}/admin/dashboard">
                    <span class="admin-nav-mark">01</span>
                    <span>Dashboard</span>
                </a>
                <a class="admin-nav-link" href="#bookings">
                    <span class="admin-nav-mark">02</span>
                    <span>Bookings</span>
                </a>
                <a class="admin-nav-link" href="#reports">
                    <span class="admin-nav-mark">03</span>
                    <span>Reports</span>
                </a>
                <a class="admin-nav-link" href="${pageContext.request.contextPath}/home">
                    <span class="admin-nav-mark">04</span>
                    <span>Home</span>
                </a>
                <a class="admin-nav-link" href="${pageContext.request.contextPath}/logout">
                    <span class="admin-nav-mark">05</span>
                    <span>Logout</span>
                </a>
            </nav>

            <div class="sidebar-note">
                <p>Customer records</p>
                <strong>Protected</strong>
                <span>Admin dashboard does not provide delete actions for user information.</span>
            </div>
        </aside>

        <main class="dashboard-main">
            <header class="admin-topbar">
                <div>
                    <p class="eyebrow">Shringar Beauty &amp; Wellness</p>
                    <h1>Admin Dashboard</h1>
                </div>

                <form class="topbar-actions" action="${pageContext.request.contextPath}/admin/dashboard" method="get">
                    <label class="search-box">
                        <span class="search-mark">Search</span>
                        <input type="search" name="keyword" value="${keyword}" placeholder="Customer, email, service, staff">
                    </label>
                    <select class="filter-select" name="status">
                        <option value="">All Status</option>
                        <option value="PENDING" ${status eq 'PENDING' ? 'selected' : ''}>Pending</option>
                        <option value="CONFIRMED" ${status eq 'CONFIRMED' ? 'selected' : ''}>Confirmed</option>
                        <option value="COMPLETED" ${status eq 'COMPLETED' ? 'selected' : ''}>Completed</option>
                        <option value="CANCELLED" ${status eq 'CANCELLED' ? 'selected' : ''}>Cancelled</option>
                    </select>
                    <button class="filter-button" type="submit">Filter</button>
                </form>
            </header>

            <section class="kpi-row" aria-label="Dashboard summary">
                <article class="kpi-card">
                    <span class="kpi-icon booking">BK</span>
                    <div>
                        <p>Total bookings</p>
                        <strong>${totalBookings}</strong>
                        <small class="trend up">All recorded appointments</small>
                    </div>
                </article>

                <article class="kpi-card">
                    <span class="kpi-icon customers">CU</span>
                    <div>
                        <p>Customers</p>
                        <strong>${customerCount}</strong>
                        <small class="trend up">Stored without delete actions</small>
                    </div>
                </article>

                <article class="kpi-card accent">
                    <span class="kpi-icon revenue">NP</span>
                    <div>
                        <p>Revenue</p>
                        <strong>NPR <fmt:formatNumber value="${totalRevenue}" pattern="#,##0.00" /></strong>
                        <small class="trend up">Pending and paid totals</small>
                    </div>
                </article>

                <article class="kpi-card">
                    <span class="kpi-icon services">TD</span>
                    <div>
                        <p>Today / Done</p>
                        <strong>${todayBookings} / ${completedBookings}</strong>
                        <small class="trend">Today bookings and completed count</small>
                    </div>
                </article>
            </section>

            <section class="dashboard-content">
                <div class="content-stack wide-stack">
                    <article class="dashboard-card service-table-card" id="bookings">
                        <div class="card-header">
                            <div>
                                <p class="eyebrow">Appointment Management</p>
                                <h2>Booking Records</h2>
                            </div>
                            <span class="text-link">Search + status filter enabled</span>
                        </div>

                        <table class="service-table">
                            <thead>
                                <tr>
                                    <th>Customer</th>
                                    <th>Service</th>
                                    <th>Date</th>
                                    <th>Status</th>
                                    <th>Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty bookings}">
                                        <tr>
                                            <td colspan="5">No bookings matched the current filter.</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach items="${bookings}" var="booking" varStatus="loop">
                                            <tr>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${loop.index % 3 == 0}">
                                                            <img src="${pageContext.request.contextPath}/public/client_makeup.png" alt="${booking.userName}">
                                                        </c:when>
                                                        <c:when test="${loop.index % 3 == 1}">
                                                            <img src="${pageContext.request.contextPath}/public/client_nails.png" alt="${booking.userName}">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img src="${pageContext.request.contextPath}/public/client_hair.png" alt="${booking.userName}">
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <span>${booking.userName}<br><small>${booking.userEmail}</small></span>
                                                </td>
                                                <td>${booking.serviceName}<br><small>${empty booking.staffName ? 'Any available staff' : booking.staffName}</small></td>
                                                <td>${booking.bookingDateLabel}<br><small>${booking.bookingTimeLabel}</small></td>
                                                <td>
                                                    <span class="status-pill ${booking.bookingStatus eq 'PENDING' ? 'warning' : 'strong'}">
                                                        ${booking.bookingStatus}
                                                    </span>
                                                </td>
                                                <td>
                                                    NPR <fmt:formatNumber value="${booking.paymentAmount}" pattern="#,##0.00" />
                                                    <c:if test="${booking.blackFridayDiscount}">
                                                        <br><small>Black Friday</small>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </article>

                    <article class="dashboard-card service-table-card" id="reports">
                        <div class="card-header">
                            <div>
                                <p class="eyebrow">Growth And Decline</p>
                                <h2>Monthly Statistics</h2>
                            </div>
                            <span class="text-link">No graph, table only</span>
                        </div>

                        <table class="service-table">
                            <thead>
                                <tr>
                                    <th>Period</th>
                                    <th>Bookings</th>
                                    <th>Revenue</th>
                                    <th>Growth / Decline</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${monthlyReport}" var="row">
                                    <tr>
                                        <td>${row.periodLabel}</td>
                                        <td>${row.totalBookings}</td>
                                        <td>NPR <fmt:formatNumber value="${row.totalRevenue}" pattern="#,##0.00" /></td>
                                        <td><span class="status-pill ${row.trendClass == 'trend-down' ? 'warning' : 'strong'}">${row.growthLabel}</span></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </article>

                    <article class="dashboard-card service-table-card">
                        <div class="card-header">
                            <div>
                                <p class="eyebrow">Annual Performance</p>
                                <h2>Yearly Statistics</h2>
                            </div>
                            <span class="text-link">Indexed report summary</span>
                        </div>

                        <table class="service-table">
                            <thead>
                                <tr>
                                    <th>Year</th>
                                    <th>Bookings</th>
                                    <th>Revenue</th>
                                    <th>Growth / Decline</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach items="${yearlyReport}" var="row">
                                    <tr>
                                        <td>${row.periodLabel}</td>
                                        <td>${row.totalBookings}</td>
                                        <td>NPR <fmt:formatNumber value="${row.totalRevenue}" pattern="#,##0.00" /></td>
                                        <td><span class="status-pill ${row.trendClass == 'trend-down' ? 'warning' : 'strong'}">${row.growthLabel}</span></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </article>
                </div>

                <div class="content-stack side-stack">
                    <article class="dashboard-card schedule-card">
                        <div class="card-header compact">
                            <div>
                                <p class="eyebrow">Filtered Result</p>
                                <h2>Recent Queue</h2>
                            </div>
                        </div>

                        <div class="timeline">
                            <c:choose>
                                <c:when test="${empty bookings}">
                                    <article class="timeline-item">
                                        <div>
                                            <h3>No queue data</h3>
                                            <p>Bookings will appear here after search or as records are created.</p>
                                        </div>
                                    </article>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach items="${bookings}" var="booking" end="4">
                                        <article class="timeline-item">
                                            <time>${booking.bookingTimeLabel}</time>
                                            <div>
                                                <h3>${booking.userName}</h3>
                                                <p>${booking.serviceName} on ${booking.bookingDateLabel}</p>
                                            </div>
                                            <span class="status-pill ${booking.bookingStatus eq 'PENDING' ? 'warning' : 'strong'}">${booking.bookingStatus}</span>
                                        </article>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </article>

                    <article class="dashboard-card quick-card">
                        <p class="eyebrow">Discount Rule</p>
                        <h2>Black Friday Auto Pricing</h2>
                        <p>
                            When an appointment is booked for the final Friday of November, payment is
                            reduced automatically on the server side before the payment row is stored.
                        </p>
                    </article>

                    <article class="dashboard-card service-table-card">
                        <div class="card-header compact">
                            <div>
                                <p class="eyebrow">Services</p>
                                <h2>Featured Menu</h2>
                            </div>
                        </div>

                        <table class="service-table">
                            <tbody>
                                <c:forEach items="${featuredServices}" var="service" varStatus="loop">
                                    <tr>
                                        <td>
                                            <c:choose>
                                                <c:when test="${loop.index == 0}">
                                                    <img src="${pageContext.request.contextPath}/public/client_makeup.png" alt="${service.serviceName}">
                                                </c:when>
                                                <c:when test="${loop.index == 1}">
                                                    <img src="${pageContext.request.contextPath}/public/hair_popular_services.png" alt="${service.serviceName}">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="${pageContext.request.contextPath}/public/nail.png" alt="${service.serviceName}">
                                                </c:otherwise>
                                            </c:choose>
                                            <span>${service.serviceName}</span>
                                        </td>
                                        <td>NPR <fmt:formatNumber value="${service.servicePrice}" pattern="#,##0.00" /></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </article>
                </div>
            </section>
        </main>
    </div>
</body>
</html>
