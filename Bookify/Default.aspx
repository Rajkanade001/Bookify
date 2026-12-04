<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" MasterPageFile="~/Bookify.master" %>

<asp:Content ContentPlaceHolderID="MainContent" runat="server">

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,500;0,600;0,700;1,400;1,500&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<div id="preloader">
    <div class="preloader-inner">
        <span class="loader-text">Loading the magic...</span>
        <div class="loader-bar"></div>
    </div>
</div>

<div class="cursor-dot"></div>
<div class="cursor-ring"></div>

<style>
    /* ==========================================================================
       1. GLOBAL VARIABLES & TYPOGRAPHY
       ========================================================================== */
    :root {
        --bg-cream: #FDFBF7;
        --bg-dark: #121212;
        --text-dark: #1A1A1A;
        --text-light: #FDFBF7;
        --text-muted: #888888;
        --accent-gold: #D4AF37;
        --accent-sage: #C2D5C4;
        --accent-peach: #F4CDB8;
        --ease-smooth: cubic-bezier(0.16, 1, 0.3, 1);
        --ease-snappy: cubic-bezier(0.85, 0, 0.15, 1);
        --section-padding: 160px 0;
    }
    
    body {
        background-color: var(--bg-cream);
        color: var(--text-dark);
        font-family: 'Plus Jakarta Sans', sans-serif;
        margin: 0; padding: 0; overflow-x: hidden; cursor: none;
    }

    h1, h2, h3, h4, h5 { font-family: 'Playfair Display', serif; margin: 0; font-weight: 500; }
    p { line-height: 1.8; color: var(--text-muted); font-size: 1.1rem; }
    a { text-decoration: none; color: inherit; cursor: none; }
    
    /* Common Containers */
    .container-xl { max-width: 1400px; margin: 0 auto; padding: 0 5%; }
    .text-center { text-align: center; }
    .mb-small { margin-bottom: 20px; }
    .mb-large { margin-bottom: 60px; }

    /* ==========================================================================
       2. PRELOADER
       ========================================================================== */
    #preloader {
        position: fixed; top: 0; left: 0; width: 100%; height: 100%;
        background-color: var(--bg-dark); z-index: 10000;
        display: flex; justify-content: center; align-items: center;
        animation: fadeOutLoader 1s var(--ease-smooth) forwards 2s;
    }
    .preloader-inner { text-align: center; }
    .loader-text { font-family: 'Playfair Display', serif; color: var(--accent-gold); font-size: 2rem; font-style: italic; }
    .loader-bar { width: 0%; height: 2px; background: var(--text-light); margin-top: 20px; animation: progress 1.5s var(--ease-smooth) forwards 0.2s; }
    
    @keyframes fadeOutLoader { to { opacity: 0; visibility: hidden; } }
    @keyframes progress { to { width: 100%; } }

    /* ==========================================================================
       3. ADVANCED CURSOR
       ========================================================================== */
    .cursor-dot {
        width: 8px; height: 8px; background: var(--text-dark); border-radius: 50%;
        position: fixed; top: 0; left: 0; pointer-events: none; z-index: 10001;
        transform: translate(-50%, -50%); transition: opacity 0.3s, background 0.3s;
    }
    .cursor-ring {
        width: 45px; height: 45px; border: 1px solid rgba(0,0,0,0.5); border-radius: 50%;
        position: fixed; top: 0; left: 0; pointer-events: none; z-index: 10000;
        transform: translate(-50%, -50%); transition: width 0.3s, height 0.3s, border-color 0.3s, background 0.3s;
    }
    
    /* Cursor Dark Mode Swap */
    .dark-section .cursor-dot { background: var(--text-light); }
    .dark-section .cursor-ring { border-color: rgba(255,255,255,0.5); }
    
    /* Hover state */
    body:hover .cursor-ring.hover-active {
        width: 90px; height: 90px; background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(5px); border-color: transparent; mix-blend-mode: difference;
    }

    /* ==========================================================================
       4. HERO SECTION (Cinematic Parallax)
       ========================================================================== */
    .hero {
        position: relative; height: 100vh; width: 100vw; overflow: hidden;
        display: flex; align-items: center; justify-content: center;
        background-color: var(--bg-dark);
    }
    .hero-bg {
        position: absolute; top: -10%; left: -10%; width: 120%; height: 120%;
        background: url('https://images.unsplash.com/photo-1481627834876-b7833e8f5570?q=80&w=2500&auto=format&fit=crop') center/cover no-repeat;
        filter: brightness(0.4) contrast(1.1); transform: scale(1);
    }
    
    .hero-content {
        position: relative; z-index: 2; text-align: center; color: var(--text-light);
        max-width: 1100px; padding: 0 5%;
    }

    .hero-tag {
        font-size: 0.9rem; letter-spacing: 4px; text-transform: uppercase;
        color: var(--accent-gold); margin-bottom: 30px; display: inline-block;
        opacity: 0; transform: translateY(20px); transition: 1s var(--ease-smooth) 2.2s;
    }
    .hero-tag.show { opacity: 1; transform: translateY(0); }

    .hero-title { font-size: clamp(3rem, 7vw, 7.5rem); line-height: 1.05; font-weight: 400; margin-bottom: 40px; }
    .hero-title i { color: var(--accent-sage); font-style: italic; }
    
    /* Word Reveal Animation classes */
    .word-wrap { display: inline-block; overflow: hidden; vertical-align: bottom; }
    .word-inner { display: inline-block; transform: translateY(110%); transition: transform 1.2s var(--ease-smooth); }
    .word-inner.revealed { transform: translateY(0); }

    .btn-premium {
        display: inline-flex; align-items: center; justify-content: center;
        padding: 20px 50px; border-radius: 100px;
        background: var(--text-light); color: var(--text-dark); font-size: 1.1rem; font-weight: 600;
        transition: transform 0.4s var(--ease-smooth), box-shadow 0.4s var(--ease-smooth);
        opacity: 0; transform: translateY(20px);
    }
    .btn-premium.show { opacity: 1; transform: translateY(0); transition-delay: 2.8s; }
    .btn-premium:hover { transform: translateY(-5px) scale(1.02) !important; box-shadow: 0 20px 40px rgba(255,255,255,0.2); }

    /* ==========================================================================
       5. DUAL INFINITE MARQUEE
       ========================================================================== */
    .marquee-wrapper {
        background: var(--bg-dark); color: var(--text-light);
        padding: 50px 0; overflow: hidden; position: relative; z-index: 10;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    .marquee-row { display: flex; width: max-content; margin-bottom: 20px; }
    .marquee-row:last-child { margin-bottom: 0; }
    
    .marquee-content { display: flex; animation: scrollLeft 30s linear infinite; }
    .marquee-content.reverse { animation: scrollRight 30s linear infinite; }
    
    .marquee-item {
        font-family: 'Playfair Display', serif; font-size: 4rem; font-style: italic;
        padding: 0 40px; white-space: nowrap; line-height: 1;
    }
    .marquee-item .outline { -webkit-text-stroke: 1px var(--text-light); color: transparent; font-style: normal; }

    @keyframes scrollLeft { 0% { transform: translateX(0); } 100% { transform: translateX(-50%); } }
    @keyframes scrollRight { 0% { transform: translateX(-50%); } 100% { transform: translateX(0); } }

    /* ==========================================================================
       6. EXPANDING CATEGORIES (HOVER ACCORDION)
       ========================================================================== */
    .categories-section { padding: var(--section-padding); background: var(--bg-cream); }
    .accordion-container {
        display: flex; height: 60vh; min-height: 500px; gap: 20px; width: 100%;
    }
    .acc-item {
        flex: 1; position: relative; border-radius: 30px; overflow: hidden;
        transition: flex 0.8s var(--ease-smooth); cursor: pointer;
    }
    .acc-item:hover { flex: 4; }
    
    .acc-bg {
        position: absolute; top: 0; left: 0; width: 100%; height: 100%;
        object-fit: cover; transition: transform 0.8s var(--ease-smooth); filter: brightness(0.6);
    }
    .acc-item:hover .acc-bg { transform: scale(1.05); filter: brightness(0.8); }
    
    .acc-content {
        position: absolute; bottom: 40px; left: 40px; color: white;
        opacity: 0; transform: translateY(20px); transition: 0.5s var(--ease-smooth);
        transition-delay: 0s; white-space: nowrap;
    }
    .acc-item:hover .acc-content { opacity: 1; transform: translateY(0); transition-delay: 0.3s; }
    .acc-content h3 { font-size: 2.5rem; margin-bottom: 10px; }

    /* ==========================================================================
       7. PHILOSOPHY / ABOUT (SPLIT SCROLL)
       ========================================================================== */
    .split-section { display: flex; padding: 100px 5%; max-width: 1600px; margin: 0 auto; flex-wrap: wrap; }
    .split-left { width: 45%; position: relative; padding-right: 5%; }
    .split-right { width: 55%; padding-top: 10vh; }
    
    .sticky-img-wrap {
        position: sticky; top: 120px; height: 75vh; width: 100%;
        border-radius: 20px; overflow: hidden; box-shadow: 0 30px 60px rgba(0,0,0,0.1);
    }
    .sticky-img { width: 100%; height: 100%; object-fit: cover; }
    
    .phil-block { margin-bottom: 15vh; }
    .phil-num { font-family: 'Playfair Display', serif; font-size: 5rem; color: var(--accent-sage); line-height: 1; margin-bottom: 20px; }
    .phil-title { font-size: 3rem; margin-bottom: 20px; line-height: 1.1; }

    /* ==========================================================================
       8. INTERACTIVE 3D BOOKS (TRENDING)
       ========================================================================== */
    .books-section { padding: var(--section-padding); background: var(--bg-dark); color: white; }
    .book-grid {
        display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 50px; margin-top: 80px; perspective: 1200px;
    }
    
    .book-card {
        text-align: center; position: relative; transform-style: preserve-3d;
        transition: transform 0.2s linear; /* Smooth mouse tracking */
    }
    .book-cover-wrap {
        border-radius: 15px; overflow: hidden; margin-bottom: 25px;
        box-shadow: 0 20px 40px rgba(0,0,0,0.4); pointer-events: none;
    }
    .book-cover-wrap img { width: 100%; display: block; }
    .book-card h4 { font-size: 1.5rem; margin-bottom: 5px; font-family: 'Plus Jakarta Sans', sans-serif;}
    .book-card p { color: var(--accent-gold); font-family: 'Playfair Display', serif; font-style: italic; margin: 0; }

    /* ==========================================================================
       9. STATS COUNTER
       ========================================================================== */
    .stats-section { padding: 100px 5%; background: var(--accent-sage); color: var(--text-dark); display: flex; justify-content: space-around; flex-wrap: wrap; text-align: center; gap: 40px;}
    .stat-number { font-family: 'Playfair Display', serif; font-size: 6rem; display: block; margin-bottom: 10px; line-height: 1; }
    .stat-label { text-transform: uppercase; letter-spacing: 3px; font-size: 1rem; font-weight: 600; }

    /* ==========================================================================
       10. TESTIMONIALS MASONRY
       ========================================================================== */
    .testimonial-section { padding: var(--section-padding); background: var(--bg-cream); }
    .test-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px; margin-top: 60px; }
    .test-card {
        background: white; padding: 40px; border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.03); border: 1px solid rgba(0,0,0,0.05);
    }
    .test-card:nth-child(2) { transform: translateY(40px); } /* Offset middle column */
    .quote-icon { font-size: 3rem; color: var(--accent-peach); line-height: 1; margin-bottom: 20px; font-family: 'Playfair Display', serif; }
    .test-text { font-size: 1.2rem; font-style: italic; color: var(--text-dark); margin-bottom: 30px; }
    .test-author { font-weight: 600; font-size: 1rem; text-transform: uppercase; letter-spacing: 1px; color: var(--text-muted); }

    /* ==========================================================================
       11. MEGA FOOTER / CTA
       ========================================================================== */
    .mega-footer {
        background: var(--bg-dark); color: white; position: relative; overflow: hidden;
        padding-top: 150px; border-top-left-radius: 50px; border-top-right-radius: 50px; text-align: center;
    }
    .footer-cta h2 { font-size: clamp(3rem, 6vw, 6rem); margin-bottom: 30px; font-style: italic; }
    .btn-outline {
        border: 1px solid rgba(255,255,255,0.3); color: white; padding: 20px 50px; border-radius: 100px;
        font-size: 1.1rem; display: inline-block; transition: 0.4s; margin-top: 20px;
    }
    .btn-outline:hover { background: white; color: var(--bg-dark); }
    
    .footer-huge-text {
        font-family: 'Playfair Display', serif; font-size: 18vw; line-height: 0.75;
        color: rgba(255,255,255,0.02); font-weight: 700; margin-top: 100px; pointer-events: none;
    }

    /* ==========================================================================
       12. ANIMATION UTILITY CLASSES (Triggered by JS)
       ========================================================================== */
    .reveal-up { opacity: 0; transform: translateY(50px); transition: 1s var(--ease-smooth); }
    .reveal-up.active { opacity: 1; transform: translateY(0); }
    
    .scale-up { opacity: 0; transform: scale(0.9); transition: 1s var(--ease-smooth); }
    .scale-up.active { opacity: 1; transform: scale(1); }

    /* Responsive */
    @media (max-width: 992px) {
        .split-left, .split-right { width: 100%; padding: 0; }
        .sticky-img-wrap { position: relative; top: 0; height: 50vh; margin-bottom: 50px; }
        .accordion-container { flex-direction: column; height: 100vh; }
        .acc-item:hover { flex: 2; }
        .test-grid { grid-template-columns: 1fr; }
        .test-card:nth-child(2) { transform: translateY(0); }
    }
</style>

<section class="hero dark-section">
    <div class="hero-bg parallax-bg" data-speed="0.3"></div>
    <div class="hero-content">
        <span class="hero-tag">A New Chapter</span>
        <h1 class="hero-title split-text">Curate your mind. <br/> <i>Elevate</i> your shelf.</h1>
        <p class="split-text mb-large" style="font-size: 1.2rem; color: #ccc; max-width: 700px; margin-left: auto; margin-right: auto;">
            Join a premium network of bibliophiles. Exchange stories, discover rare editions, and give your books the second life they deserve.
        </p>
        <a href="Books.aspx" class="btn-premium magnetic">Enter Library</a>
    </div>
</section>

<div class="marquee-wrapper dark-section">
    <div class="marquee-row">
        <div class="marquee-content">
            <div class="marquee-item">LITERATURE <span class="outline">FICTION</span> PHILOSOPHY <span>✦</span> HISTORY <span class="outline">POETRY</span> <span>✦</span></div>
            <div class="marquee-item">LITERATURE <span class="outline">FICTION</span> PHILOSOPHY <span>✦</span> HISTORY <span class="outline">POETRY</span> <span>✦</span></div>
        </div>
    </div>
    <div class="marquee-row">
        <div class="marquee-content reverse">
            <div class="marquee-item">EXCHANGE <span class="outline">DISCOVER</span> CONNECT <span>✦</span> SUSTAIN <span class="outline">READ</span> <span>✦</span></div>
            <div class="marquee-item">EXCHANGE <span class="outline">DISCOVER</span> CONNECT <span>✦</span> SUSTAIN <span class="outline">READ</span> <span>✦</span></div>
        </div>
    </div>
</div>

<section class="categories-section">
    <div class="container-xl">
        <div class="text-center mb-large reveal-up">
            <h2 style="font-size: 4rem; margin-bottom: 10px;">Explore Universes</h2>
            <p>Dive into curated genres selected by our experts.</p>
        </div>
        
        <div class="accordion-container scale-up">
            <div class="acc-item magnetic-wrap">
                <img src="https://images.unsplash.com/photo-1512820790803-83ca734da794?q=80&w=1000&auto=format&fit=crop" class="acc-bg" alt="Fiction">
                <div class="acc-content">
                    <h3>Fiction & Fantasy</h3>
                    <p>Lose yourself in new worlds.</p>
                </div>
            </div>
            <div class="acc-item magnetic-wrap">
                <img src="https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?q=80&w=1000&auto=format&fit=crop" class="acc-bg" alt="Philosophy">
                <div class="acc-content">
                    <h3>Philosophy</h3>
                    <p>Expand your understanding.</p>
                </div>
            </div>
            <div class="acc-item magnetic-wrap">
                <img src="https://images.unsplash.com/photo-1544947950-fa07a98d237f?q=80&w=1000&auto=format&fit=crop" class="acc-bg" alt="Design">
                <div class="acc-content">
                    <h3>Art & Design</h3>
                    <p>Aesthetic inspiration daily.</p>
                </div>
            </div>
            <div class="acc-item magnetic-wrap">
                <img src="https://images.unsplash.com/photo-1532012197267-da84d127e765?q=80&w=1000&auto=format&fit=crop" class="acc-bg" alt="Science">
                <div class="acc-content">
                    <h3>Science & Nature</h3>
                    <p>Discover the real magic.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="split-section">
    <div class="split-left">
        <div class="sticky-img-wrap scale-up">
            <img src="https://images.unsplash.com/photo-1495446815901-a7297e633e8d?q=80&w=1200&auto=format&fit=crop" class="sticky-img" alt="Library">
        </div>
    </div>
    <div class="split-right">
        <div class="phil-block reveal-up">
            <div class="phil-num">01</div>
            <h2 class="phil-title">The Tactile Joy.</h2>
            <p>We believe in the scent of old paper, the weight of a hardcover, and the physical turning of pages. Digital screens are for information; physical books are for immersion.</p>
        </div>
        <div class="phil-block reveal-up">
            <div class="phil-num">02</div>
            <h2 class="phil-title">Zero Waste Reading.</h2>
            <p>Millions of books sit unread on shelves. Our elegant exchange system ensures that great literature continues to move, reducing paper waste and fostering a sustainable community.</p>
        </div>
        <div class="phil-block reveal-up">
            <div class="phil-num">03</div>
            <h2 class="phil-title">Absolute Quality.</h2>
            <p>Every book on Bookify is manually verified. We reject damaged copies. When you receive a book from our platform, it is guaranteed to be in a condition worthy of your collection.</p>
        </div>
    </div>
</section>

<section class="books-section dark-section">
    <div class="container-xl">
        <div class="text-center reveal-up">
            <h2 style="font-size: 4rem; margin-bottom: 20px;">Trending Editions</h2>
            <p style="color: #aaa;">Most requested books by our community this week.</p>
        </div>

        <div class="book-grid">
            <a href="#" class="book-card reveal-up">
                <div class="book-cover-wrap"><img src="https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=600" alt="Book"></div>
                <h4>The Alchemist</h4><p>Paulo Coelho</p>
            </a>
            <a href="#" class="book-card reveal-up" style="transition-delay: 0.1s;">
                <div class="book-cover-wrap"><img src="https://images.unsplash.com/photo-1512820790803-83ca734da794?w=600" alt="Book"></div>
                <h4>Atomic Habits</h4><p>James Clear</p>
            </a>
            <a href="#" class="book-card reveal-up" style="transition-delay: 0.2s;">
                <div class="book-cover-wrap"><img src="https://images.unsplash.com/photo-1589829085413-56de8ae18c73?w=600" alt="Book"></div>
                <h4>Nature Code</h4><p>Daniel Shiffman</p>
            </a>
            <a href="#" class="book-card reveal-up" style="transition-delay: 0.3s;">
                <div class="book-cover-wrap"><img src="https://images.unsplash.com/photo-1532012197267-da84d127e765?w=600" alt="Book"></div>
                <h4>Design Systems</h4><p>Alla Kholmatova</p>
            </a>
        </div>
    </div>
</section>

<section class="stats-section" id="stats-trigger">
    <div>
        <span class="stat-number" data-target="150000">0</span>
        <span class="stat-label">Books Swapped</span>
    </div>
    <div>
        <span class="stat-number" data-target="45000">0</span>
        <span class="stat-label">Happy Readers</span>
    </div>
    <div>
        <span class="stat-number" data-target="1200">0</span>
        <span class="stat-label">Trees Saved</span>
    </div>
</section>

<section class="testimonial-section">
    <div class="container-xl">
        <h2 class="text-center reveal-up" style="font-size: 4rem; margin-bottom: 50px;">Words from Readers</h2>
        
        <div class="test-grid">
            <div class="test-card reveal-up">
                <div class="quote-icon">“</div>
                <p class="test-text">Bookify changed how I read. I traded my old college novels for beautiful hardcover classics. The quality is unmatched.</p>
                <div class="test-author">— Sarah Jenkins</div>
            </div>
            <div class="test-card reveal-up" style="transition-delay: 0.1s;">
                <div class="quote-icon">“</div>
                <p class="test-text">The aesthetic of the platform is gorgeous, but the community is even better. I found a rare first edition here.</p>
                <div class="test-author">— David Chen</div>
            </div>
            <div class="test-card reveal-up" style="transition-delay: 0.2s;">
                <div class="quote-icon">“</div>
                <p class="test-text">Sustainable, fast, and elegant. I no longer buy new books; I just exchange them here. A brilliant concept.</p>
                <div class="test-author">— Emma Watson</div>
            </div>
        </div>
    </div>
</section>

<footer class="mega-footer dark-section">
    <div class="container-xl text-center reveal-up">
        <h2>Your next adventure awaits.</h2>
        <p style="color: #888; max-width: 600px; margin: 0 auto 40px auto; font-size: 1.2rem;">Join the fastest growing community of aesthetic readers and book collectors.</p>
        <a href="Register.aspx" class="btn-outline magnetic">Become a Member</a>
    </div>
    <div class="footer-huge-text">BOOKIFY</div>
</footer>

<script>
    document.addEventListener("DOMContentLoaded", () => {

        // --- 1. ADVANCED CURSOR LOGIC ---
        const cursorDot = document.querySelector('.cursor-dot');
        const cursorRing = document.querySelector('.cursor-ring');
        let mouseX = window.innerWidth / 2, mouseY = window.innerHeight / 2;
        let ringX = mouseX, ringY = mouseY;

        window.addEventListener('mousemove', (e) => {
            mouseX = e.clientX; mouseY = e.clientY;
            cursorDot.style.left = `${mouseX}px`; cursorDot.style.top = `${mouseY}px`;
        });

        // Smooth Lerp for ring
        const renderCursor = () => {
            ringX += (mouseX - ringX) * 0.15;
            ringY += (mouseY - ringY) * 0.15;
            cursorRing.style.transform = `translate(-50%, -50%) translate(${ringX}px, ${ringY}px)`;
            requestAnimationFrame(renderCursor);
        };
        renderCursor();

        // Cursor Dark/Light mode detection based on hovered section
        const darkSections = document.querySelectorAll('.dark-section');
        window.addEventListener('mousemove', (e) => {
            let isDark = false;
            darkSections.forEach(sec => {
                const rect = sec.getBoundingClientRect();
                if (e.clientX >= rect.left && e.clientX <= rect.right && e.clientY >= rect.top && e.clientY <= rect.bottom) {
                    isDark = true;
                }
            });
            if (isDark) { document.body.classList.add('dark-section'); }
            else { document.body.classList.remove('dark-section'); }
        });

        // Magnetic & Hover active states
        document.querySelectorAll('a, button, .magnetic, .magnetic-wrap, .acc-item').forEach(el => {
            el.addEventListener('mouseenter', () => cursorRing.classList.add('hover-active'));
            el.addEventListener('mouseleave', () => cursorRing.classList.remove('hover-active'));
        });

        // --- 2. VANILLA JS TEXT SPLITTER (For Hero Animations) ---
        const splitElements = document.querySelectorAll('.split-text');
        splitElements.forEach(el => {
            const text = el.innerText;
            el.innerHTML = ''; // Clear original
            const words = text.split(' ');
            words.forEach((word, i) => {
                const wrap = document.createElement('span');
                wrap.className = 'word-wrap';
                const inner = document.createElement('span');
                inner.className = 'word-inner';
                inner.innerHTML = word + '&nbsp;';
                // Add staggered delay
                inner.style.transitionDelay = `${2.4 + (i * 0.1)}s`;
                wrap.appendChild(inner);
                el.appendChild(wrap);
            });
        });

        // Trigger Hero text reveal after preloader
        setTimeout(() => {
            document.querySelector('.hero-tag').classList.add('show');
            document.querySelector('.btn-premium').classList.add('show');
            document.querySelectorAll('.word-inner').forEach(word => word.classList.add('revealed'));
        }, 100);

        // --- 3. SCROLL REVEAL (Intersection Observer) ---
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('active');
                    if (entry.target.id === 'stats-trigger') { startCounters(); }
                }
            });
        }, { threshold: 0.15 });

        document.querySelectorAll('.reveal-up, .scale-up, #stats-trigger').forEach(el => observer.observe(el));

        // --- 4. 3D BOOK HOVER EFFECT ---
        const bookCards = document.querySelectorAll('.book-card');
        bookCards.forEach(card => {
            card.addEventListener('mousemove', (e) => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left; // x position within the element.
                const y = e.clientY - rect.top;  // y position within the element.

                const centerX = rect.width / 2;
                const centerY = rect.height / 2;

                const rotateX = ((y - centerY) / centerY) * -15; // Max 15 deg tilt
                const rotateY = ((x - centerX) / centerX) * 15;

                card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale3d(1.05, 1.05, 1.05)`;
            });

            card.addEventListener('mouseleave', () => {
                card.style.transform = `perspective(1000px) rotateX(0deg) rotateY(0deg) scale3d(1, 1, 1)`;
            });
        });

        // --- 5. BACKGROUND PARALLAX ---
        window.addEventListener('scroll', () => {
            const parallaxBgs = document.querySelectorAll('.parallax-bg');
            parallaxBgs.forEach(bg => {
                const speed = bg.getAttribute('data-speed') || 0.3;
                bg.style.transform = `translateY(${window.scrollY * speed}px) scale(1.1)`;
            });
        });

        // --- 6. NUMBER COUNTER LOGIC ---
        let counted = false;
        function startCounters() {
            if (counted) return;
            counted = true;
            document.querySelectorAll('.stat-number').forEach(counter => {
                const target = +counter.getAttribute('data-target');
                const speed = 60;
                const inc = target / speed;
                let count = 0;

                const updateCount = setInterval(() => {
                    count += inc;
                    if (count >= target) {
                        counter.innerText = target.toLocaleString() + '+';
                        clearInterval(updateCount);
                    } else {
                        counter.innerText = Math.ceil(count).toLocaleString();
                    }
                }, 30);
            });
        }
    });
</script>

</asp:Content>