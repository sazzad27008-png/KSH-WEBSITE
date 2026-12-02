<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>KH. SAZZAD HOSSAIN | Portfolio</title>

<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700;800;900&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

:root {
    --blue: #58a6ff;
    --cyan: #00e5ff;
    --bg: #05070d;
    --white: #f5f7ff;
}

html {
    scroll-behavior: smooth;
}

body {
    background: var(--bg);
    color: var(--white);
    font-family: 'Outfit', sans-serif;
    overflow-x: hidden;
    cursor: none;
}

/* CUSTOM CURSOR */

.cursor {
    width: 12px;
    height: 12px;
    position: fixed;
    background: var(--cyan);
    border-radius: 50%;
    pointer-events: none;
    z-index: 9999;
    transform: translate(-50%, -50%);
    box-shadow: 0 0 20px var(--cyan),
                0 0 40px var(--blue);
}

.cursor-ring {
    width: 38px;
    height: 38px;
    position: fixed;
    border: 1px solid var(--cyan);
    border-radius: 50%;
    pointer-events: none;
    z-index: 9998;
    transform: translate(-50%, -50%);
    transition: width .2s, height .2s;
}

/* BACKGROUND */

body::before {
    content: "";
    position: fixed;
    inset: 0;
    background:
    radial-gradient(circle at 15% 20%, #123b7040, transparent 35%),
    radial-gradient(circle at 85% 70%, #005d7540, transparent 35%);
    pointer-events: none;
    z-index: -1;
}

#particles {
    position: fixed;
    inset: 0;
    pointer-events: none;
    z-index: -1;
}

.glow {
    position: fixed;
    width: 350px;
    height: 350px;
    border-radius: 50%;
    background: #008cff12;
    filter: blur(90px);
    pointer-events: none;
    z-index: -1;
    transform: translate(-50%, -50%);
}

/* NAVBAR */

nav {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    padding: 22px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #05070dba;
    backdrop-filter: blur(20px);
    border-bottom: 1px solid #ffffff10;
    z-index: 1000;
}

.logo {
    font-family: 'Space Grotesk';
    font-size: 23px;
    font-weight: 800;
    letter-spacing: 2px;
}

.logo span {
    color: var(--cyan);
}

nav a {
    color: #c4d1e5;
    text-decoration: none;
    margin-left: 30px;
    font-size: 14px;
    transition: .3s;
}

nav a:hover {
    color: var(--cyan);
}

/* HERO */

.hero {
    min-height: 100vh;
    padding: 140px 10% 80px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 60px;
}

.hero-text {
    max-width: 650px;
    animation: appear 1.2s ease;
}

.small-title {
    color: var(--cyan);
    letter-spacing: 5px;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 25px;
}

.hero h1 {
    font-family: 'Space Grotesk';
    font-size: clamp(42px, 6.5vw, 85px);
    line-height: 1.08;
    font-weight: 800;
    letter-spacing: -3px;
}

.hero h1 span {
    background: linear-gradient(90deg, #58a6ff, #00e5ff);
    -webkit-background-clip: text;
    color: transparent;
}

.hero-description {
    color: #9ba9bd;
    font-size: 17px;
    line-height: 1.9;
    margin-top: 25px;
}

.hero-buttons {
    display: flex;
    gap: 18px;
    margin-top: 35px;
    flex-wrap: wrap;
}

.btn {
    padding: 14px 27px;
    border-radius: 7px;
    text-decoration: none;
    font-weight: 600;
    transition: .35s;
}

.primary {
    background: linear-gradient(100deg, #1674ed, #00c9e8);
    color: white;
    box-shadow: 0 0 25px #008cff40;
}

.secondary {
    border: 1px solid #ffffff35;
    color: white;
}

.btn:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 35px #008cff50;
}

/* PROFILE IMAGE */

.profile-wrap {
    width: 340px;
    height: 440px;
    position: relative;
    flex-shrink: 0;
    perspective: 1000px;
}

.profile-wrap::before {
    content: "";
    position: absolute;
    inset: -3px;
    background: linear-gradient(135deg, #00e5ff, #1465ff, #9b5cff);
    border-radius: 20px;
    filter: blur(2px);
    animation: borderGlow 4s linear infinite;
}

.profile-img {
    position: relative;
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 18px;
    border: 4px solid #080d19;
    transition: .5s;
}

.profile-wrap:hover .profile-img {
    transform: scale(1.025);
}

@keyframes borderGlow {
    50% { filter: hue-rotate(100deg) blur(5px); }
}

/* INFO */

.info-section {
    padding: 100px 10%;
}

.section-heading {
    text-align: center;
    margin-bottom: 55px;
}

.section-heading p {
    color: var(--cyan);
    letter-spacing: 5px;
    font-size: 12px;
}

.section-heading h2 {
    font-family: 'Space Grotesk';
    font-size: clamp(30px, 5vw, 48px);
    margin-top: 12px;
}

.info-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 22px;
}

.info-card {
    padding: 30px;
    background: linear-gradient(135deg, #111a2b, #080d18);
    border: 1px solid #ffffff13;
    border-radius: 15px;
    transition: .4s;
    position: relative;
    overflow: hidden;
}

.info-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 2px;
    background: linear-gradient(90deg, transparent, var(--cyan));
    transition: .5s;
}

.info-card:hover::before {
    left: 0;
}

.info-card:hover {
    transform: translateY(-8px);
    border-color: #00e5ff70;
    box-shadow: 0 15px 40px #007bff18;
}

.info-card p {
    color: #7f93ad;
    font-size: 13px;
    letter-spacing: 2px;
    margin-bottom: 12px;
}

.info-card h3 {
    font-size: 21px;
    font-weight: 600;
    overflow-wrap: anywhere;
}

/* GALLERY */

.gallery-section {
    padding: 100px 8%;
}

.gallery {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
}

.gallery-item {
    height: 350px;
    position: relative;
    overflow: hidden;
    border-radius: 15px;
    border: 1px solid #ffffff15;
    background: #101827;
    transition: transform .2s, box-shadow .3s;
    transform-style: preserve-3d;
}

.gallery-item img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform .7s;
}

.gallery-item:hover {
    box-shadow: 0 20px 50px #008cff35;
}

.gallery-item:hover img {
    transform: scale(1.09);
}

.gallery-item::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(transparent 60%, #000b);
    pointer-events: none;
}

.gallery-item:nth-child(4),
.gallery-item:nth-child(5) {
    grid-column: span 1;
}

/* FOOTER */

footer {
    padding: 65px 20px;
    text-align: center;
    border-top: 1px solid #ffffff15;
    background: #080c15;
}

footer h2 {
    font-family: 'Space Grotesk';
    font-size: 30px;
}

footer h2 span {
    color: var(--cyan);
}

footer p {
    color: #8090a5;
    margin-top: 15px;
    font-size: 14px;
}

.social {
    margin-top: 25px;
    color: var(--cyan);
    letter-spacing: 3px;
}

/* ANIMATIONS */

@keyframes appear {
    from {
        opacity: 0;
        transform: translateY(35px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.reveal {
    opacity: 0;
    transform: translateY(45px);
    transition: 1s ease;
}

.reveal.active {
    opacity: 1;
    transform: translateY(0);
}

/* RESPONSIVE */

@media(max-width: 850px) {
    .hero {
        flex-direction: column-reverse;
        text-align: center;
        padding-top: 140px;
    }

    .hero-buttons {
        justify-content: center;
    }

    .profile-wrap {
        width: min(300px, 85vw);
        height: 380px;
    }

    .gallery {
        grid-template-columns: repeat(2, 1fr);
    }

    nav {
        padding: 18px 5%;
    }

    nav a {
        margin-left: 12px;
        font-size: 12px;
    }
}

@media(max-width: 520px) {
    .info-grid {
        grid-template-columns: 1fr;
    }

    .gallery {
        grid-template-columns: 1fr;
    }

    .gallery-item {
        height: 390px;
    }

    nav a {
        margin-left: 8px;
        font-size: 11px;
    }

    .logo {
        font-size: 17px;
    }

    body {
        cursor: auto;
    }

    .cursor, .cursor-ring {
        display: none;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        scroll-behavior: auto !important;
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<div class="cursor"></div>
<div class="cursor-ring"></div>
<div class="glow"></div>
<canvas id="particles"></canvas>

<!-- NAVIGATION -->

<nav>
    <div class="logo">SAZZAD<span>.</span></div>
    <div>
        <a href="#home">HOME</a>
        <a href="#about">ABOUT</a>
        <a href="#gallery">GALLERY</a>
    </div>
</nav>

<!-- HERO SECTION -->

<section class="hero" id="home">

    <div class="hero-text">

        <div class="small-title">WELCOME TO MY WORLD</div>

        <h1>
            KH. SAZZAD<br>
            <span>HOSSAIN.</span>
        </h1>

        <p class="hero-description">
            A student with dreams, ambitions and a passion
            for creating something extraordinary.
            Welcome to my personal digital space.
        </p>

        <div class="hero-buttons">
            <a href="#about" class="btn primary">DISCOVER MORE ↗</a>
            <a href="#gallery" class="btn secondary">MY GALLERY</a>
        </div>

    </div>

    <div class="profile-wrap tilt">
        <img src="1000157722.png" class="profile-img"
             alt="Sazzad Profile Photo">
    </div>

</section>

<!-- PERSONAL DETAILS -->

<section class="info-section reveal" id="about">

    <div class="section-heading">
        <p>GET TO KNOW ME</p>
        <h2>Personal Details</h2>
    </div>

    <div class="info-grid">

        <div class="info-card tilt">
            <p>FULL NAME</p>
            <h3>KH. SAZZAD HOSSAIN</h3>
        </div>

        <div class="info-card tilt">
            <p>INSTITUTION</p>
            <h3>RAJSHAHI CANTONMENT PUBLIC SCHOOL AND COLLEGE</h3>
        </div>

        <div class="info-card tilt">
            <p>COLLEGE ROLL</p>
            <h3>194</h3>
        </div>

        <div class="info-card tilt">
            <p>FORM</p>
            <h3>PALASH</h3>
        </div>

    </div>

</section>

<!-- PHOTO GALLERY -->

<section class="gallery-section reveal" id="gallery">

    <div class="section-heading">
        <p>MY BEST MOMENTS</p>
        <h2>Photo Gallery</h2>
    </div>

    <div class="gallery">

        <div class="gallery-item tilt">
            <img src="1000162174.jpg" alt="Photo 1">
        </div>

        <div class="gallery-item tilt">
            <img src="1000159582.png" alt="Photo 2">
        </div>

        <div class="gallery-item tilt">
            <img src="1000157722.png" alt="Photo 3">
        </div>

        <div class="gallery-item tilt">
            <img src="1000156400.png" alt="Photo 4">
        </div>

        <div class="gallery-item tilt">
            <img src="1000151006.jpg" alt="Photo 5">
        </div>

    </div>

</section>

<!-- FOOTER -->

<footer>
    <h2>KH. SAZZAD <span>HOSSAIN.</span></h2>
    <p>Personal Portfolio | Designed With Passion</p>
    <div class="social">DREAM BIG • STAY DIFFERENT</div>
    <p>© 2026 All Rights Reserved.</p>
</footer>

<script>

// CUSTOM CURSOR

const cursor = document.querySelector('.cursor');
const ring = document.querySelector('.cursor-ring');
const glow = document.querySelector('.glow');

let mouseX = 0, mouseY = 0;
let ringX = 0, ringY = 0;

document.addEventListener('mousemove', e => {
    mouseX = e.clientX;
    mouseY = e.clientY;

    cursor.style.left = mouseX + 'px';
    cursor.style.top = mouseY + 'px';

    glow.style.left = mouseX + 'px';
    glow.style.top = mouseY + 'px';
});

function animateCursor() {
    ringX += (mouseX - ringX) * 0.13;
    ringY += (mouseY - ringY) * 0.13;

    ring.style.left = ringX + 'px';
    ring.style.top = ringY + 'px';

    requestAnimationFrame(animateCursor);
}

animateCursor();

// CURSOR HOVER

document.querySelectorAll('a, .gallery-item, .info-card').forEach(el => {
    el.addEventListener('mouseenter', () => {
        ring.style.width = '65px';
        ring.style.height = '65px';
    });

    el.addEventListener('mouseleave', () => {
        ring.style.width = '38px';
        ring.style.height = '38px';
    });
});

// 3D TILT EFFECT

document.querySelectorAll('.tilt').forEach(card => {

    card.addEventListener('mousemove', e => {

        const rect = card.getBoundingClientRect();

        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;

        const centerX = rect.width / 2;
        const centerY = rect.height / 2;

        const rotateX = (centerY - y) / 18;
        const rotateY = (x - centerX) / 18;

        card.style.transform =
            `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale(1.025)`;
    });

    card.addEventListener('mouseleave', () => {
        card.style.transform =
            'perspective(1000px) rotateX(0) rotateY(0) scale(1)';
    });

});

// SCROLL REVEAL

const observer = new IntersectionObserver(entries => {

    entries.forEach(entry => {

        if(entry.isIntersecting) {
            entry.target.classList.add('active');
        }

    });

}, { threshold: 0.12 });

document.querySelectorAll('.reveal').forEach(el => {
    observer.observe(el);
});

// PARTICLE ANIMATION

const canvas = document.getElementById('particles');
const ctx = canvas.getContext('2d');

let particles = [];

function resizeCanvas() {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
}

resizeCanvas();
window.addEventListener('resize', resizeCanvas);

for(let i = 0; i < 65; i++) {
    particles.push({
        x: Math.random() * window.innerWidth,
        y: Math.random() * window.innerHeight,
        size: Math.random() * 2 + 0.5,
        speed: Math.random() * 0.4 + 0.1
    });
}

function animateParticles() {

    ctx.clearRect(0, 0, canvas.width, canvas.height);

    particles.forEach(p => {

        p.y -= p.speed;

        if(p.y < 0) {
            p.y = canvas.height;
            p.x = Math.random() * canvas.width;
        }

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
        ctx.fillStyle = 'rgba(70,180,255,0.55)';
        ctx.fill();

    });

    requestAnimationFrame(animateParticles);
}

animateParticles();

</script>

</body>
</html>
