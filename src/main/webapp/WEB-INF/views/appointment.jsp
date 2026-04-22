<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Appointment - Shringar Beauty Salon</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=20260422-1">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/service-pages.css?v=20260422-1">
</head>
<body>
    <%@ include file="partials/site-navbar.jspf" %>

    <div class="main-container">
        <div class="appointment-title">
            <h1>Book Appointment</h1>
        </div>

        <div class="appointment-main">
            <div class="appointment-intro">
                <p>
                    Fill in your details below to book an appointment at Shringar. Bookings are handled
                    on the server side and appear in both the user and admin dashboards.
                </p>
            </div>

            <c:if test="${not empty param.message}">
                <div class="appt-alert appt-alert--success">${param.message}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="appt-alert appt-alert--error">${error}</div>
            </c:if>
            <c:set var="chosenServiceId" value="${not empty selectedServiceId ? selectedServiceId : param.serviceId}" />

            <form action="${pageContext.request.contextPath}/appointment" method="post">
                <div class="appointment-wrapper">
                    <div class="appt-form">
                        <div class="appt-group">
                            <label>Full Name</label>
                            <input type="text" value="${currentUser.userName}" readonly>
                        </div>
                        <div class="appt-group">
                            <label>Phone Number</label>
                            <input type="text" value="${currentUser.userPhone}" readonly>
                        </div>
                        <div class="appt-group">
                            <label>Email Address</label>
                            <input type="text" value="${currentUser.userEmail}" readonly>
                        </div>
                        <div class="appt-group">
                            <label>Service Type</label>
                            <select name="serviceId">
                                <option value="">-- Select Service --</option>
                                <c:forEach items="${services}" var="service">
                                    <option value="${service.serviceId}"
                                        ${service.serviceId eq chosenServiceId ? 'selected' : ''}>
                                        ${service.serviceName} - NPR <fmt:formatNumber value="${service.servicePrice}" pattern="#,##0.00" />
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="appt-group">
                            <label>Stylist Preference</label>
                            <select name="staffId">
                                <option value="">-- Any Available Specialist --</option>
                                <c:forEach items="${staffMembers}" var="staff">
                                    <option value="${staff.staffId}"
                                        ${staff.staffId eq selectedStaffId ? 'selected' : ''}>
                                        ${staff.staffName} - ${staff.staffSpecialization}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="appt-group">
                            <label>Booking Date</label>
                            <input type="date" name="bookingDate" min="${todayDate}"
                                value="${not empty bookingDate ? bookingDate : todayDate}">
                        </div>
                        <div class="appt-group">
                            <label>Booking Time</label>
                            <select name="bookingTime">
                                <option value="">-- Select Time --</option>
                                <option value="09:30" ${bookingTime eq '09:30' ? 'selected' : ''}>9:30 AM</option>
                                <option value="10:30" ${bookingTime eq '10:30' ? 'selected' : ''}>10:30 AM</option>
                                <option value="11:30" ${bookingTime eq '11:30' ? 'selected' : ''}>11:30 AM</option>
                                <option value="13:00" ${bookingTime eq '13:00' ? 'selected' : ''}>1:00 PM</option>
                                <option value="14:00" ${bookingTime eq '14:00' ? 'selected' : ''}>2:00 PM</option>
                                <option value="15:00" ${bookingTime eq '15:00' ? 'selected' : ''}>3:00 PM</option>
                                <option value="16:00" ${bookingTime eq '16:00' ? 'selected' : ''}>4:00 PM</option>
                                <option value="17:00" ${bookingTime eq '17:00' ? 'selected' : ''}>5:00 PM</option>
                            </select>
                        </div>
                        <div class="appt-group">
                            <label>Payment Method</label>
                            <select name="paymentMethod">
                                <option value="">-- Select Payment --</option>
                                <option value="CASH" ${paymentMethod eq 'CASH' ? 'selected' : ''}>Cash</option>
                                <option value="CARD" ${paymentMethod eq 'CARD' ? 'selected' : ''}>Card</option>
                                <option value="ONLINE" ${paymentMethod eq 'ONLINE' ? 'selected' : ''}>Online</option>
                            </select>
                        </div>
                    </div>

                    <div class="calendar-section">
                        <label>Appointment Note</label>
                        <div class="calendar-box">
                            <p class="appt-helper">
                                Booking status starts as <strong>Pending</strong> so the admin can review the
                                appointment. Customer information remains visible on the admin dashboard and is not
                                managed through delete actions.
                            </p>
                        </div>

                        <div class="time-label">Black Friday Offer</div>
                        <div class="calendar-box">
                            <p class="appt-helper">
                                If your appointment date falls on the final Friday of November, a
                                <strong>25% Black Friday discount</strong> is applied automatically to the payment amount.
                            </p>
                        </div>

                        <div class="time-label">Booking Summary</div>
                        <div class="calendar-box">
                            <p class="appt-helper">
                                After booking, you can track upcoming appointments, previous visits, and spending
                                from your user dashboard.
                            </p>
                            <p class="appt-helper">
                                Admin can search by customer, email, phone, service, or staff from the dashboard filter.
                            </p>
                        </div>
                    </div>
                </div>

                <button class="appt-submit" type="submit">BOOK APPOINTMENT</button>
            </form>

            <div class="appt-info-row">
                <div class="appt-info-box">
                    <h4>Our Location</h4>
                    <p>Kamalpokhari, Kathmandu, Nepal</p>
                </div>
                <div class="appt-info-box">
                    <h4>Opening Hours</h4>
                    <p>Sunday - Saturday<br>9:30 AM - 7:00 PM</p>
                </div>
                <div class="appt-info-box">
                    <h4>Dashboard Access</h4>
                    <p>User and admin dashboards<br>with reports and history</p>
                </div>
            </div>
        </div>
    </div>

    <%@ include file="partials/site-footer.jspf" %>
</body>
</html>
