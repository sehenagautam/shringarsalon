<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shringar Beauty &amp; Wellness</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/index.css?v=20260422-1">
</head>
<body>
    <div class="page-shell">
        <%@ include file="partials/site-navbar.jspf" %>

        <main>
            <section class="home-banner" id="home">
                <img class="banner-image" src="${pageContext.request.contextPath}/public/mainhomepage.png"
                    alt="Woman posing after salon styling">
                <div class="banner-copy">
                    <p class="section-tag">Beauty Salon</p>
                    <h1>
                        <span>Beauty begins the</span>
                        <span>moment you decide to be</span>
                        <span>yourself.</span>
                    </h1>
                    <p class="banner-text">
                        Shringar brings together elegant hair, makeup, and nail services with a full
                        appointment system, user dashboard, and admin management built for Milestone 1.
                    </p>
                    <div class="banner-actions">
                        <a class="primary-button" href="${pageContext.request.contextPath}/appointment">Book Now</a>
                        <c:choose>
                            <c:when test="${empty currentUser}">
                                <a class="secondary-button" href="${pageContext.request.contextPath}/register">Create Account</a>
                            </c:when>
                            <c:when test="${currentUser.userRole eq 'ADMIN'}">
                                <a class="secondary-button" href="${pageContext.request.contextPath}/admin/dashboard">Open Admin</a>
                            </c:when>
                            <c:otherwise>
                                <a class="secondary-button" href="${pageContext.request.contextPath}/user/dashboard">My Dashboard</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </section>

            <section class="intro" id="about">
                <p class="section-tag">Welcome To Shringar</p>
                <h2>Elevating Hair, Makeup &amp; Nail Beauty</h2>
                <p>
                    Our salon experience combines premium beauty services with a smoother customer flow.
                    Clients can register, book appointments, and track upcoming or previous visits from a
                    professional dashboard.
                </p>
                <p>
                    On the admin side, appointments can be reviewed with search filters, monthly and yearly
                    growth reports, and service-focused insights, all without graphs or user deletion actions.
                </p>
            </section>

            <section class="feature-section">
                <img class="feature-background" src="${pageContext.request.contextPath}/public/boxtextbg.png"
                    alt="Salon interior background">
                <div class="feature-overlay">
                    <article class="feature-card">
                        <span class="feature-icon">01</span>
                        <h3>Server-Side Booking Flow</h3>
                        <p>
                            Registration, login, booking, dashboard data, search filters, and reports are all
                            handled on the server side with JSP, Servlets, and MySQL.
                        </p>
                    </article>

                    <article class="feature-card">
                        <span class="feature-icon">02</span>
                        <h3>Responsive Client Experience</h3>
                        <p>
                            Customers get a polished UI for booking appointments, checking upcoming visits,
                            and reviewing previous salon services from one place.
                        </p>
                    </article>

                    <article class="feature-card">
                        <span class="feature-icon">03</span>
                        <h3>Admin Visibility &amp; Reports</h3>
                        <p>
                            Admin can review appointments, search records, and read monthly or yearly growth
                            and decline statistics without changing or deleting customer information.
                        </p>
                    </article>
                </div>
            </section>

            <section class="services" id="services">
                <div class="section-heading">
                    <p class="section-tag">Service Highlights</p>
                    <h2>Popular Services</h2>
                </div>

                <div class="services-row">
                    <c:forEach items="${featuredServices}" var="service" varStatus="loop" begin="0" end="2">
                        <a class="service-card" href="${pageContext.request.contextPath}/appointment?serviceId=${service.serviceId}">
                            <c:choose>
                                <c:when test="${loop.index == 0}">
                                    <img src="${pageContext.request.contextPath}/public/makeup_popular_services.png" alt="${service.serviceName}">
                                </c:when>
                                <c:when test="${loop.index == 1}">
                                    <img src="${pageContext.request.contextPath}/public/hair_popular_services.png" alt="${service.serviceName}">
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/public/nail.png" alt="${service.serviceName}">
                                </c:otherwise>
                            </c:choose>
                        </a>
                    </c:forEach>
                </div>
            </section>

            <section class="reviews">
                <div class="section-heading">
                    <p class="section-tag">Service Menu</p>
                    <h2>Ready For Appointment Booking</h2>
                </div>

                <div class="reviews-list">
                    <c:forEach items="${featuredServices}" var="service">
                        <article class="review-card">
                            <img class="review-avatar" src="${pageContext.request.contextPath}/public/client_makeup.png" alt="${service.serviceName}">
                            <div class="review-content">
                                <h3>${service.serviceName}</h3>
                                <p>
                                    ${service.categoryName} service with an estimated duration of
                                    ${service.serviceDuration} minutes. Price:
                                    NPR <fmt:formatNumber value="${service.servicePrice}" pattern="#,##0.00" />
                                </p>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </section>

            <section class="cta-banner" id="appointment">
                <img class="cta-background" src="${pageContext.request.contextPath}/public/elevate_your_beauty_experience.png"
                    alt="Salon chairs and mirrors">
                <div class="cta-content">
                    <h2>Want to elevate your beauty experience?</h2>
                    <p>
                        Black Friday bookings are discounted automatically on the eligible November Friday,
                        and every appointment is visible inside the user and admin dashboards.
                    </p>
                    <a class="primary-button" href="${pageContext.request.contextPath}/appointment">Book Now!</a>
                </div>
            </section>

            <section class="gallery" id="gallery">
                <div class="section-heading">
                    <p class="section-tag">Salon Team</p>
                    <h2>Meet Our Specialists</h2>
                </div>

                <div class="gallery-layout">
                    <div class="gallery-grid">
                        <c:forEach items="${staffMembers}" var="staff" varStatus="loop" begin="0" end="3">
                            <figure class="gallery-card">
                                <c:choose>
                                    <c:when test="${loop.index == 0}">
                                        <img src="${pageContext.request.contextPath}/public/portfolio_three.png" alt="${staff.staffName}">
                                    </c:when>
                                    <c:when test="${loop.index == 1}">
                                        <img src="${pageContext.request.contextPath}/public/portfolio_five.png" alt="${staff.staffName}">
                                    </c:when>
                                    <c:when test="${loop.index == 2}">
                                        <img src="${pageContext.request.contextPath}/public/portfolio_one.png" alt="${staff.staffName}">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${pageContext.request.contextPath}/public/portfolio_two.png" alt="${staff.staffName}">
                                    </c:otherwise>
                                </c:choose>
                            </figure>
                        </c:forEach>
                    </div>

                    <a class="gallery-link" href="${pageContext.request.contextPath}/appointment">Book With Our Team</a>
                </div>
            </section>
        </main>

        <%@ include file="partials/site-footer.jspf" %>
    </div>
</body>
</html>
