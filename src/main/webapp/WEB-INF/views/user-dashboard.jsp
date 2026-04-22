<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - Shringar</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard-user.css?v=20260422-1">
</head>
<body>
    <div class="dash-layout">
        <aside class="dash-side">
            <div class="dash-logo-slot"></div>
            <nav aria-label="User navigation">
                <ul>
                    <li><a class="active" href="${pageContext.request.contextPath}/user/dashboard"><span class="nav-ico">01</span> Dashboard</a></li>
                    <li><a href="${pageContext.request.contextPath}/appointment"><span class="nav-ico">02</span> Book Appointment</a></li>
                    <li><a href="${pageContext.request.contextPath}/home"><span class="nav-ico">03</span> Home</a></li>
                    <li><a href="${pageContext.request.contextPath}/logout"><span class="nav-ico">04</span> Log Out</a></li>
                </ul>
            </nav>
        </aside>

        <main class="dash-main">
            <div class="dash-topbar">
                <div class="dash-topbar-links">
                    <a class="active" href="${pageContext.request.contextPath}/user/dashboard">Overview</a>
                    <a href="${pageContext.request.contextPath}/appointment">Appointment</a>
                    <a href="${pageContext.request.contextPath}/home">Salon Home</a>
                </div>
                <div class="dash-topbar-tools">
                    <span class="ico">User</span>
                    <a class="signout" href="${pageContext.request.contextPath}/logout">Sign out</a>
                </div>
            </div>

            <section class="dash-hero">
                <h1>Welcome back, ${currentUser.userName}</h1>
                <p>
                    View your upcoming appointments, past bookings, and overall spending from one
                    professional dashboard.
                </p>
                <div class="dash-actions">
                    <a class="btn-mauve" href="${pageContext.request.contextPath}/appointment">Book New Appointment</a>
                    <a class="btn-soft" href="${pageContext.request.contextPath}/home">Explore Services</a>
                </div>
            </section>

            <c:if test="${not empty param.message}">
                <section class="dash-card">
                    <h2>Update</h2>
                    <p class="muted">${param.message}</p>
                </section>
            </c:if>

            <div class="dash-grid">
                <section class="dash-card">
                    <h2>Profile Summary</h2>
                    <div class="dash-profile-row">
                        <div class="dash-avatar-slot"></div>
                        <div>
                            <div class="dash-info-line"><strong>Name:</strong> ${currentUser.userName}</div>
                            <div class="dash-info-line"><strong>Email:</strong> ${currentUser.userEmail}</div>
                            <div class="dash-info-line"><strong>Phone:</strong> ${currentUser.userPhone}</div>
                            <div class="dash-info-line"><strong>Total Bookings:</strong> ${currentUser.totalBookings}</div>
                        </div>
                    </div>
                </section>

                <section class="dash-card">
                    <h2>Booking Snapshot</h2>
                    <div class="dash-info-line"><strong>Upcoming:</strong> ${fn:length(upcomingBookings)}</div>
                    <div class="dash-info-line"><strong>Previous:</strong> ${fn:length(previousBookings)}</div>
                    <div class="dash-info-line">
                        <strong>Total Spent:</strong>
                        NPR <fmt:formatNumber value="${totalSpent}" pattern="#,##0.00" />
                    </div>
                    <p class="muted">Your spending is calculated from completed or past appointment payments.</p>
                    <div class="progress-bar"><span style="width:${fn:length(upcomingBookings) gt 0 ? 70 : 35}%"></span></div>
                    <p class="muted">Keep booking consistently to maintain your self-care routine.</p>
                </section>
            </div>

            <div class="dash-grid">
                <section class="dash-card">
                    <h2>Upcoming Appointments</h2>
                    <c:choose>
                        <c:when test="${empty upcomingBookings}">
                            <p class="muted">No upcoming appointments yet.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${upcomingBookings}" var="booking">
                                <article class="dash-appt">
                                    <div class="date-box">
                                        ${booking.bookingDateLabel}<br>${booking.bookingTimeLabel}
                                    </div>
                                    <div>
                                        <div class="appt-title">${booking.serviceName}</div>
                                        <p class="muted">
                                            ${empty booking.staffName ? 'Any available stylist' : booking.staffName}
                                            | ${booking.bookingStatus}
                                        </p>
                                        <p class="muted">
                                            NPR <fmt:formatNumber value="${booking.paymentAmount}" pattern="#,##0.00" />
                                            <c:if test="${booking.blackFridayDiscount}"> | Black Friday Discount</c:if>
                                        </p>
                                    </div>
                                </article>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </section>

                <section class="dash-card">
                    <h2>Previous Bookings</h2>
                    <c:choose>
                        <c:when test="${empty previousBookings}">
                            <p class="muted">No previous appointments yet.</p>
                        </c:when>
                        <c:otherwise>
                            <c:forEach items="${previousBookings}" var="booking">
                                <article class="dash-appt">
                                    <div class="date-box">
                                        ${booking.bookingDateLabel}<br>${booking.bookingTimeLabel}
                                    </div>
                                    <div>
                                        <div class="appt-title">${booking.serviceName}</div>
                                        <p class="muted">
                                            ${booking.categoryName} | ${booking.bookingStatus}
                                        </p>
                                        <p class="muted">
                                            NPR <fmt:formatNumber value="${booking.paymentAmount}" pattern="#,##0.00" />
                                        </p>
                                    </div>
                                </article>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </section>
            </div>

            <section class="dash-card">
                <h2>Recommended Services</h2>
                <div class="chips">
                    <c:forEach items="${recommendedServices}" var="service">
                        <a href="${pageContext.request.contextPath}/appointment?serviceId=${service.serviceId}">
                            ${service.serviceName} - NPR <fmt:formatNumber value="${service.servicePrice}" pattern="#,##0" />
                        </a>
                    </c:forEach>
                </div>
            </section>
        </main>
    </div>
</body>
</html>
