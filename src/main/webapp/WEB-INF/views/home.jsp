<%--
  Created by IntelliJ IDEA.
  User: Samartha Bikram Thapa 
  Date: 9/1/2025
  Time: 11:29 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="TalentNest - Grow your career in a supportive ecosystem. Remote jobs, wellness focus, and real growth.">
    <meta name="keywords" content="remote jobs, career growth, mental wellness, flexible work, job search">
    <title>TalentNest – Where Talent Grows</title>

    <!-- Bootstrap 5 CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome 6 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Google Fonts: Poppins & Lora -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Lora:ital@1&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #16a34a;
            --primary-light: #22c55e;
            --secondary: #f97316;
            --text-dark: #1e293b;
            --text-light: #64748b;
            --bg-soft: #f0fdf4;
            --bg-warm: #fef3c7;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            color: var(--text-dark);
            background-color: #fff;
        }

        h1, h2, h3, h4, h5, h6 {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
        }

        p, li, a {
            font-family: 'Poppins', sans-serif;
            color: var(--text-light);
        }

        .navbar-brand {
            font-weight: 700;
            font-size: 1.6rem;
            color: var(--primary) !important;
            display: flex;
            align-items: center;
        }

        .navbar-brand i {
            margin-right: 8px;
            color: var(--secondary);
        }

        .hero-section {
            background: linear-gradient(135deg, var(--primary) 0%, #15803d 100%);
            color: white;
            padding: 140px 0 100px;
            position: relative;
            overflow: hidden;
        }

        .hero-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.08'%3E%3Ccircle cx='30' cy='30' r='2'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
            z-index: 1;
        }

        .hero-content {
            position: relative;
            z-index: 2;
        }

        .hero-title {
            font-size: 3.8rem;
            line-height: 1.15;
            margin-bottom: 1rem;
            opacity: 0;
            transform: translateY(20px);
            animation: fadeInUp 1s ease forwards;
        }

        .hero-subtitle {
            font-size: 1.3rem;
            max-width: 600px;
            margin-bottom: 2.5rem;
            opacity: 0.9;
            opacity: 0;
            transform: translateY(20px);
            animation: fadeInUp 1s ease 0.3s forwards;
        }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .search-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.1);
            margin-top: 2rem;
            border: 1px solid rgba(0,0,0,0.05);
        }

        .search-input {
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 14px 18px;
            font-size: 1rem;
            transition: all 0.3s;
        }

        .search-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(22, 163, 74, 0.1);
        }

        .btn-search {
            background: var(--primary);
            color: white;
            border: none;
            padding: 14px 36px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-search:hover {
            background: #15803d;
            transform: translateY(-3px);
            box-shadow: 0 15px 30px rgba(22, 163, 74, 0.2);
        }

        .features-section {
            padding: 100px 0;
            background: var(--bg-soft);
        }

        .feature-card {
            background: white;
            border-radius: 16px;
            padding: 2rem;
            text-align: center;
            border: none;
            transition: all 0.4s ease;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            height: 100%;
        }

        .feature-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 50px rgba(0,0,0,0.1);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            font-size: 1.8rem;
            color: white;
        }

        .stats-section {
            background: var(--primary);
            color: white;
            padding: 90px 0;
            text-align: center;
        }

        .stat-number {
            font-size: 3.2rem;
            font-weight: 700;
            display: block;
        }

        .stat-label {
            font-size: 1.2rem;
            opacity: 0.9;
        }

        .categories-section {
            padding: 80px 0;
            background: white;
        }

        .category-card {
            border-radius: 14px;
            transition: all 0.3s;
            border: 1px solid #e2e8f0;
            padding: 1.5rem;
            text-align: center;
            height: 100%;
        }

        .category-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1);
            border-color: var(--primary-light);
        }

        .btn-grow {
            background: var(--primary);
            color: white;
            padding: 16px 40px;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
        }

        .btn-grow:hover {
            background: #15803d;
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(22, 163, 74, 0.3);
        }

        .btn-outline-grow {
            border: 2px solid var(--primary);
            color: var(--primary);
            background: transparent;
            padding: 16px 40px;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
        }

        .btn-outline-grow:hover {
            background: var(--primary);
            color: white;
        }

        footer {
            background: var(--text-dark);
            color: #e2e8f0;
            padding: 70px 0 30px;
        }

        .footer-section h5 {
            color: var(--secondary);
            margin-bottom: 1.2rem;
        }

        .footer-section ul li a {
            color: #cbd5e1;
            transition: color 0.3s;
        }

        .footer-section ul li a:hover {
            color: var(--secondary);
        }

        .social-icons a {
            color: #cbd5e1;
            font-size: 1.4rem;
            margin-right: 1rem;
        }

        .social-icons a:hover {
            color: var(--secondary);
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.8rem;
            }

            .hero-subtitle {
                font-size: 1.1rem;
            }

            .search-form {
                flex-direction: column;
            }

            .btn-search {
                width: 100%;
            }

            .footer-section {
                text-align: center;
            }
        }
    </style>
</head>
<body>

<!-- Navigation -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/' />">
            <i class="fas fa-seedling"></i>TalentNest
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="<c:url value='/' />">Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/jobs' />">Remote Jobs</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/wellness' />">Career Wellness</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/success-stories' />">Success Stories</a>
                </li>
            </ul>

            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/auth/login' />">Log In</a>
                </li>
                <li class="nav-item">
                    <a class="btn btn-success ms-2 px-4" href="<c:url value='/auth/register' />">Join Free</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <div class="hero-content">
                    <h1 class="hero-title">Grow Your Career, Not Just Your Resume</h1>
                    <p class="hero-subtitle">
                        Join a nurturing community of professionals who value balance, growth, and meaningful work.
                        Find remote jobs that support your life, not disrupt it.
                    </p>

                    <div class="search-container">
                        <h5 class="text-dark mb-3 fw-normal">Search Remote Opportunities</h5>
                        <form class="search-form" action="<c:url value='/jobs/search' />" method="GET">
                            <div class="flex-grow-1">
                                <label for="jobTitle" class="form-label text-muted small">Job Title or Skill</label>
                                <input type="text" class="form-control search-input" id="jobTitle"
                                       name="jobTitle" placeholder="e.g. UX Designer, DevOps Engineer">
                            </div>
                            <div class="flex-grow-1">
                                <label for="location" class="form-label text-muted small">Location (Optional)</label>
                                <input type="text" class="form-control search-input" id="location"
                                       name="location" placeholder="e.g. Canada, Remote">
                            </div>
                            <div>
                                <button type="submit" class="btn-search">
                                    <i class="fas fa-leaf"></i> Find Jobs
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-lg-6 d-none d-lg-block text-center">
                <i class="fas fa-users-cog" style="font-size: 14rem; opacity: 0.15; color: white;"></i>
                <div style="position: absolute; bottom: 20px; right: 60px;">
                    <i class="fas fa-leaf" style="color: #22c55e; font-size: 2rem;"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section class="features-section">
    <div class="container">
        <div class="row text-center mb-5">
            <div class="col-lg-8 mx-auto">
                <h2 class="fw-bold mb-3">Why TalentNest?</h2>
                <p class="lead text-muted">
                    We believe careers should grow like plants — with care, light, and the right environment.
                </p>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-laptop-house"></i>
                    </div>
                    <h4 class="mb-3">Truly Remote Jobs</h4>
                    <p class="text-muted">
                        Hand-vetted remote roles that offer flexibility, trust, and sustainable work-life balance.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-brain"></i>
                    </div>
                    <h4 class="mb-3">Career Wellness</h4>
                    <p class="text-muted">
                        Mental health resources, burnout prevention tools, and mindful career planning.
                    </p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h4 class="mb-3">Growth Pathways</h4>
                    <p class="text-muted">
                        Personalized learning paths, mentorship matching, and skill development plans.
                    </p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row">
            <div class="col-md-3 col-6">
                <span class="stat-number">38K+</span>
                <span class="stat-label">Remote Jobs</span>
            </div>
            <div class="col-md-3 col-6">
                <span class="stat-number">8.5K+</span>
                <span class="stat-label">Wellness Companies</span>
            </div>
            <div class="col-md-3 col-6">
                <span class="stat-number">750K+</span>
                <span class="stat-label">Happy Members</span>
            </div>
            <div class="col-md-3 col-6">
                <span class="stat-number">92%</span>
                <span class="stat-label">Work-Life Balance</span>
            </div>
        </div>
    </div>
</section>

<!-- Categories Section -->
<section class="categories-section">
    <div class="container">
        <div class="row text-center mb-5">
            <div class="col-lg-8 mx-auto">
                <h2 class="fw-bold">Popular Remote Fields</h2>
                <p class="lead text-muted">Discover opportunities in growing, flexible industries</p>
            </div>
        </div>

        <div class="row g-3">
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-tech' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-code text-success mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Tech</h6>
                        <small class="text-muted">10,200 jobs</small>
                    </div>
                </a>
            </div>
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-design' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-paint-brush text-info mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Design</h6>
                        <small class="text-muted">4,100 jobs</small>
                    </div>
                </a>
            </div>
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-customer-support' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-headset text-warning mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Support</h6>
                        <small class="text-muted">6,300 jobs</small>
                    </div>
                </a>
            </div>
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-marketing' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-bullseye text-primary mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Marketing</h6>
                        <small class="text-muted">5,700 jobs</small>
                    </div>
                </a>
            </div>
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-writing' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-pen-fancy text-danger mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Writing</h6>
                        <small class="text-muted">3,900 jobs</small>
                    </div>
                </a>
            </div>
            <div class="col-lg-2 col-md-4 col-6">
                <a href="<c:url value='/jobs?category=remote-education' />" class="text-decoration-none">
                    <div class="card category-card">
                        <i class="fas fa-graduation-cap text-purple mb-2" style="font-size: 2rem;"></i>
                        <h6 class="mb-1">Education</h6>
                        <small class="text-muted">2,800 jobs</small>
                    </div>
                </a>
            </div>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="py-5" style="background: linear-gradient(to right, var(--bg-soft), var(--bg-warm));">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6">
                <h2 class="fw-bold mb-3">Ready to Grow?</h2>
                <p class="lead text-muted mb-4">
                    Join thousands of professionals who found not just jobs, but purpose, balance, and community.
                </p>
                <div class="d-flex gap-3 flex-wrap">
                    <a href="<c:url value='/auth/register?type=jobseeker' />" class="btn-grow">
                        <i class="fas fa-user-plus"></i> Join as Talent
                    </a>
                    <a href="<c:url value='/auth/register?type=employer' />" class="btn-outline-grow">
                        <i class="fas fa-building"></i> Hire Mindfully
                    </a>
                </div>
            </div>
            <div class="col-lg-6 d-none d-lg-block text-center">
                <i class="fas fa-tree" style="font-size: 10rem; opacity: 0.1; color: var(--primary);"></i>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer>
    <div class="container">
        <div class="row">
            <div class="col-lg-4 mb-4">
                <h5><i class="fas fa-seedling me-2"></i>TalentNest</h5>
                <p class="text-muted">
                    A job platform that nurtures talent, not just fills roles. Grow with purpose.
                </p>
                <div class="social-icons mt-3">
                    <a href="#"><i class="fab fa-linkedin"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-tiktok"></i></a>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <div class="footer-section">
                    <h5>For You</h5>
                    <ul>
                        <li><a href="<c:url value='/jobs' />">Find Remote Jobs</a></li>
                        <li><a href="<c:url value='/wellness' />">Mental Wellness</a></li>
                        <li><a href="<c:url value='/skills' />">Skill Builder</a></li>
                        <li><a href="<c:url value='/community' />">Member Community</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <div class="footer-section">
                    <h5>For Employers</h5>
                    <ul>
                        <li><a href="<c:url value='/post-job' />">Post a Job</a></li>
                        <li><a href="<c:url value='/employer-wellness' />">Wellness Score</a></li>
                        <li><a href="<c:url value='/pricing' />">Pricing</a></li>
                        <li><a href="<c:url value='/support' />">Support</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <div class="footer-section">
                    <h5>About</h5>
                    <ul>
                        <li><a href="<c:url value='/about' />">Our Mission</a></li>
                        <li><a href="<c:url value='/team' />">Team</a></li>
                        <li><a href="<c:url value='/impact' />">Social Impact</a></li>
                        <li><a href="<c:url value='/press' />">Press</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-lg-2 col-md-6 mb-4">
                <div class="footer-section">
                    <h5>Support</h5>
                    <ul>
                        <li><a href="<c:url value='/help' />">Help Center</a></li>
                        <li><a href="<c:url value='/contact' />">Contact Us</a></li>
                        <li><a href="<c:url value='/privacy' />">Privacy</a></li>
                        <li><a href="<c:url value='/terms' />">Terms</a></li>
                    </ul>
                </div>
            </div>
        </div>

        <hr class="my-4 border-secondary">

        <div class="row">
            <div class="col-md-6">
                <p class="text-muted">&copy; 2025 TalentNest. All rights reserved.</p>
            </div>
            <div class="col-md-6 text-md-end">
                <p class="text-muted">Grown with <i class="fas fa-heart text-danger"></i> for human potential</p>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap JS Bundle -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>

<!-- Custom JS -->
<script>
    // Typewriter effect
    function typeWriter(el, text, speed = 80) {
        let i = 0;
        el.textContent = '';
        const timer = setInterval(() => {
            if (i < text.length) {
                el.textContent += text.charAt(i);
                i++;
            } else {
                clearInterval(timer);
            }
        }, speed);
    }

    window.addEventListener('load', () => {
        const title = document.querySelector('.hero-title');
        if (title) {
            const text = title.textContent;
            title.textContent = '';
            typeWriter(title, text, 70);
        }
    });

    // Animate stats on scroll
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                const nums = entry.target.querySelectorAll('.stat-number');
                nums.forEach(num => {
                    const end = parseInt(num.textContent.replace(/[^0-9]/g, ''));
                    let start = 0;
                    const step = end / 50;
                    const timer = setInterval(() => {
                        start += step;
                        if (start >= end) {
                            num.textContent = num.textContent.replace(/[\d,]+/, end.toLocaleString());
                            clearInterval(timer);
                        } else {
                            num.textContent = num.textContent.replace(/[\d,]+/, Math.floor(start).toLocaleString());
                        }
                    }, 30);
                });
            }
        });
    }, { threshold: 0.5 });

    const statsSec = document.querySelector('.stats-section');
    if (statsSec) observer.observe(statsSec);

    // Parallax effect
    window.addEventListener('scroll', () => {
        const hero = document.querySelector('.hero-section');
        if (hero) {
            hero.style.backgroundPositionY = `${window.scrollY * 0.5}px`;
        }
    });
</script>

</body>
</html>