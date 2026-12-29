/**
 * Event Ticket Booking System - Client JavaScript Utilities
 * TY B.Sc. IT Semester 5 Advanced Java Project
 */

// User registration form validation
function validateRegisterForm() {
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;
    const phone = document.getElementById("phone").value;

    if (password.length < 6) {
        alert("Password must contain at least 6 characters.");
        return false;
    }

    if (password !== confirmPassword) {
        alert("Password and Confirm Password do not match!");
        return false;
    }

    if (!/^[0-9]{10}$/.test(phone)) {
        alert("Please enter a valid 10-digit mobile phone number.");
        return false;
    }

    return true;
}

// Booking form confirmation validation
function validateBookingForm() {
    const quantity = parseInt(document.getElementById("quantity").value, 10);
    if (isNaN(quantity) || quantity <= 0) {
        alert("Please choose at least 1 ticket.");
        return false;
    }
    return confirm("Confirm booking for " + quantity + " ticket(s)?");
}

// Auto-dismiss alerts after 5 seconds
document.addEventListener("DOMContentLoaded", function () {
    const alerts = document.querySelectorAll(".alert");
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.opacity = "0";
            alert.style.transition = "opacity 0.5s ease";
            setTimeout(function () { alert.remove(); }, 500);
        }, 5000);
    });
});
