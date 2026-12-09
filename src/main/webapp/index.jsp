<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.time.Year" %>
<%
    String brandPrefix = " RJCloud ";
    String brandSuffix = "Forge Technologies ";
    String fullBrand = brandPrefix + brandSuffix;
    String motto = "Learn Today. Innovate Tomorrow. Lead the Future.";
    String mottoBanner = "Learn Today &bull; Innovate Tomorrow &bull; Lead the Future";
    String mobileDisplay = "+91 9951737896";
    String whatsappNumber = "+91 9951737896";
    String email = "rjcloudforge@gmail.com";
    int currentYear = Year.now().getValue();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= fullBrand %> | <%= motto %></title>
    <style>
        :root {
            --primary-orange: #E87524;
            --primary-hover: #cf6317;
            --bg-white: #FFFFFF;
            --charcoal: #263238;
            --charcoal-dark: #1c2529;
            --card-bg: #F8F9FA;
            --text-muted: #546E7A;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            background-color: var(--bg-white);
            color: var(--charcoal);
            line-height: 1.6;
        }

        /* Top Navigation Bar */
        header {
            background-color: var(--charcoal);
            color: var(--bg-white);
            padding: 1rem 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--bg-white);
            text-decoration: none;
        }

        .logo span {
            color: var(--primary-orange);
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 1.8rem;
        }

        nav a {
            text-decoration: none;
            color: var(--bg-white);
            font-weight: 500;
            font-size: 0.95rem;
            transition: color 0.3s ease;
        }

        nav a:hover {
            color: var(--primary-orange);
        }

        /* Sub-header Motto Strip */
        .motto-strip {
            background-color: var(--charcoal-dark);
            color: var(--bg-white);
            text-align: center;
            padding: 0.65rem 1rem;
            font-size: 0.85rem;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        /* Hero Section */
        .hero {
            background-color: var(--charcoal);
            color: var(--bg-white);
            text-align: center;
            padding: 4.5rem 6% 5rem;
        }

        .badge {
            display: inline-block;
            background-color: rgba(232, 117, 36, 0.15);
            color: var(--primary-orange);
            border: 1px solid rgba(232, 117, 36, 0.4);
            padding: 0.35rem 1rem;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 0.8px;
            margin-bottom: 1.5rem;
        }

        .hero h1 {
            font-size: 2.3rem;
            font-weight: 700;
            margin-bottom: 0.4rem;
        }

        .hero .brand-highlight {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--primary-orange);
            margin-bottom: 0.8rem;
        }

        .hero h2 {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 1.2rem;
            color: #ECEFF1;
        }

        .hero p {
            max-width: 720px;
            margin: 0 auto 2.2rem;
            color: #CFD8DC;
            font-size: 1.05rem;
        }

        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .btn-orange {
            background-color: var(--primary-orange);
            color: var(--bg-white);
            padding: 0.8rem 1.8rem;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .btn-orange:hover {
            background-color: var(--primary-hover);
            transform: translateY(-2px);
        }

        .btn-outline {
            background-color: transparent;
            color: var(--bg-white);
            border: 1.5px solid var(--bg-white);
            padding: 0.8rem 1.8rem;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }

        .btn-outline:hover {
            background-color: var(--bg-white);
            color: var(--charcoal);
        }

        /* About Section */
        .about-section {
            padding: 4rem 6% 2rem;
            text-align: center;
            max-width: 900px;
            margin: 0 auto;
        }

        .section-heading {
            font-size: 2rem;
            color: var(--charcoal);
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .section-sub {
            color: var(--text-muted);
            font-size: 0.98rem;
            margin-bottom: 1rem;
        }

        .about-desc {
            color: var(--charcoal);
            font-size: 1.05rem;
        }

        /* Courses / Training Programs Section */
        .courses-section {
            padding: 3rem 6% 4.5rem;
            max-width: 1150px;
            margin: 0 auto;
        }

        .courses-section .section-heading {
            text-align: center;
            margin-bottom: 2.2rem;
        }

        .courses-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.4rem;
        }

        .course-card {
            background-color: var(--card-bg);
            border: 1px solid #E0E6ED;
            border-radius: 10px;
            padding: 1.6rem 1.5rem;
            text-align: center;
            box-shadow: 0 2px 6px rgba(38, 50, 56, 0.04);
            transition: transform 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
        }

        .course-card:hover {
            transform: translateY(-4px);
            border-color: var(--primary-orange);
            box-shadow: 0 6px 16px rgba(232, 117, 36, 0.12);
        }

        .course-icon {
            font-size: 2rem;
            margin-bottom: 0.6rem;
            display: block;
        }

        .course-card h3 {
            color: var(--charcoal);
            font-size: 1.15rem;
            font-weight: 700;
            margin-bottom: 0.35rem;
        }

        .course-card p {
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        /* Why Choose Section */
        .why-section {
            background-color: var(--card-bg);
            border-top: 1px solid #ECEFF1;
            padding: 3.2rem 6%;
            text-align: center;
        }

        .why-section h2 {
            font-size: 1.8rem;
            color: var(--charcoal);
            margin-bottom: 0.6rem;
        }

        .why-section p {
            color: var(--text-muted);
            font-size: 1.05rem;
            font-weight: 500;
        }

        /* Footer CTA & Contact */
        footer {
            background-color: var(--charcoal);
            color: var(--bg-white);
            text-align: center;
            padding-top: 3.5rem;
        }

        .footer-cta h2 {
            font-size: 1.9rem;
            margin-bottom: 1rem;
            font-weight: 700;
        }

        .footer-phone {
            display: block;
            font-size: 1.7rem;
            font-weight: 800;
            color: var(--primary-orange);
            text-decoration: none;
            margin-bottom: 0.5rem;
        }

        .footer-email {
            display: block;
            font-size: 1.15rem;
            color: var(--bg-white);
            text-decoration: none;
            margin-bottom: 1.2rem;
        }

        .footer-email:hover {
            color: var(--primary-orange);
        }

        .btn-whatsapp {
            display: inline-block;
            background-color: rgba(232, 117, 36, 0.16);
            color: var(--primary-orange);
            border: 1px solid var(--primary-orange);
            padding: 0.5rem 1.4rem;
            border-radius: 20px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            margin-bottom: 3rem;
            transition: all 0.3s ease;
        }

        .btn-whatsapp:hover {
            background-color: var(--primary-orange);
            color: var(--bg-white);
        }

        .footer-bottom {
            background-color: var(--charcoal-dark);
            padding: 1.2rem 1rem;
            font-size: 0.9rem;
            color: #CFD8DC;
        }

        @media (max-width: 768px) {
            header {
                flex-direction: column;
                gap: 0.8rem;
            }
            .courses-grid {
                grid-template-columns: 1fr;
            }
            .hero h1 {
                font-size: 1.9rem;
            }
            .hero .brand-highlight {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>

    <header>
        <a href="index.jsp" class="logo"><%= brandPrefix %><span><%= brandSuffix %></span></a>
        <nav>
            <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#courses">Courses</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </nav>
    </header>

    <div class="motto-strip">
        <%= mottoBanner %>
    </div>

    <section id="home" class="hero">
        <div class="badge">CLOUD COMPUTING | DEVOPS | AUTOMATION</div>
        <h1>Welcome to</h1>
        <div class="brand-highlight"><%= fullBrand %></div>
        <h2>Cloud Computing &amp; DevOps Training Institute</h2>
        <p>Empowering the next generation of Cloud &amp; DevOps engineers. Build practical skills, gain real-world experience and transform your career.</p>
        <div class="hero-buttons">
            <a href="#courses" class="btn-orange">Explore Our Courses</a>
            <a href="#contact" class="btn-outline">Enquire Now</a>
        </div>
    </section>

    <section id="about" class="about-section">
        <h2 class="section-heading">About <%= fullBrand %></h2>
        <p class="section-sub">Your Journey Towards Technology Excellence</p>
        <p class="about-desc">Practical, industry-oriented training in Linux, Cloud Computing, DevOps and Automation.</p>
    </section>

    <section id="courses" class="courses-section">
        <h2 class="section-heading">Our Training Programs</h2>
        <div class="courses-grid">
            <div class="course-card">
                <span class="course-icon">&#128039;</span>
                <h3>Linux Administration</h3>
                <p>Enterprise Linux server management, shell scripting, networking, and security.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#9881;&#65039;</span>
                <h3>Ansible Automation</h3>
                <p>Infrastructure configuration management, playbooks, roles, and IT automation.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#128230;</span>
                <h3>Docker &amp; Podman</h3>
                <p>Containerization, rootless containers, image optimization, and multi-container apps.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#9096;</span>
                <h3>Kubernetes &amp; Red Hat OpenShift</h3>
                <p>Container orchestration, Helm charts, enterprise clusters, and production deployments.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#128295;</span>
                <h3>Jenkins CI/CD</h3>
                <p>Automated build pipelines, Declarative Jenkinsfiles, and continuous delivery workflows.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#128256;</span>
                <h3>Git, GitHub &amp; GitHub Actions</h3>
                <p>Version control strategies, collaborative workflows, and automated GitHub CI/CD pipelines.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#9889;</span>
                <h3>Apache Kafka</h3>
                <p>Distributed event streaming, real-time data pipelines, brokers, and topic architecture.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#128202;</span>
                <h3>Prometheus &amp; Grafana</h3>
                <p>Full-stack observability, metrics collection, alerting rules, and live dashboards.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#128640;</span>
                <h3>DevOps Engineering</h3>
                <p>End-to-end IaC with Terraform, cloud provisioning, and automated release engineering.</p>
            </div>
            <div class="course-card">
                <span class="course-icon">&#9729;&#65039;</span>
                <h3>Cloud &amp; AI / MLOps</h3>
                <p>Cloud infrastructure architecture, model deployment pipelines, and scalable AI workflows.</p>
            </div>
        </div>
    </section>

    <section class="why-section">
        <h2>Why Choose <%= fullBrand %>?</h2>
        <p>Hands-on Learning &bull; Real-World Projects &bull; Industry-Relevant Skills</p>
    </section>

    <footer id="contact">
        <div class="footer-cta">
            <h2>Start Your IT Career Journey Today!</h2>
            <a href="tel:+<%= whatsappNumber %>" class="footer-phone"><%= mobileDisplay %></a>
            <a href="mailto:<%= email %>" class="footer-email"><%= email %></a>
            <a href="https://wa.me/<%= whatsappNumber %>?text=Hello%20RJCloud%20Forge,%20I%20would%20like%20to%20enquire%20about%20your%20courses." target="_blank" class="btn-whatsapp">WhatsApp Enquiries</a>
        </div>
        <div class="footer-bottom">
            &copy; <%= currentYear %> <%= fullBrand %>. All Rights Reserved.
        </div>
    </footer>

</body>
</html>
