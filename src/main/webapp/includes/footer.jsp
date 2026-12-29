    </main>

    <footer class="main-footer">
        <div class="container footer-content">
            <div class="footer-col">
                <div class="brand-logo">
                    <i class="fa-solid fa-ticket"></i>
                    <span>Event<strong>Pass</strong></span>
                </div>
                <p>Enterprise Event Ticket Booking System built with Java, JSP, Servlets, JDBC, and MySQL for TY B.Sc. IT Semester 5.</p>
            </div>
            <div class="footer-col">
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="${pageContext.request.contextPath}/events">Upcoming Events</a></li>
                    <li><a href="${pageContext.request.contextPath}/login">User Sign In</a></li>
                    <li><a href="${pageContext.request.contextPath}/register">Create Account</a></li>
                    <li><a href="${pageContext.request.contextPath}/admin/login">Admin Console</a></li>
                </ul>
            </div>
            <div class="footer-col">
                <h4>Project Information</h4>
                <p><strong>Course:</strong> TY B.Sc. IT (Semester 5)</p>
                <p><strong>Subject:</strong> Advanced Java (USIT503)</p>
                <p><strong>Architecture:</strong> MVC (Model-View-Controller)</p>
                <p><strong>Database:</strong> MySQL / Apache Tomcat 9/10</p>
            </div>
        </div>
        <div class="footer-bottom">
            <div class="container">
                <p>&copy; 2026 Event Ticket Booking System. Academic Project by TY B.Sc. IT Student. All Rights Reserved.</p>
            </div>
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
