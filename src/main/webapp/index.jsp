
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SecureBank | Online Banking</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f5f7fb;
            color: #172033;
        }

        /* Navigation */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 8%;
            background: #ffffff;
            box-shadow: 0 2px 15px rgba(0,0,0,0.05);
        }

        .logo {
            font-size: 25px;
            font-weight: 800;
            color: #1456c0;
        }

        .logo span {
            color: #172033;
        }

        .nav-links {
		    display: flex;
		    align-items: center;
		    gap: 30px;
		}
		
		.nav-links a {
		    position: relative;
		    text-decoration: none;
		    color: #46536b;
		    font-weight: 600;
		    padding: 8px 0;
		    transition: color 0.3s ease;
		}

        /* Animated underline */
		.nav-links a::after {
		    content: "";
		    position: absolute;
		    left: 0;
		    bottom: 0;
		    width: 0;
		    height: 2px;
		    background: #1456c0;
		    transition: width 0.3s ease;
		}
		
		.nav-links a:hover {
		    color: #1456c0;
		}
		
		.nav-links a:hover::after {
		    width: 100%;
		}

        .nav-buttons {
            display: flex;
            gap: 12px;
        }

        .btn {
            padding: 11px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 700;
            transition: 0.3s;
            display: inline-block;
            cursor: pointer;
        }

        .login-btn {
            color: #1456c0;
            border: 1px solid #1456c0;
        }

        .register-btn {
            color: white;
            background: #1456c0;
            border: 1px solid #1456c0;
        }

        .btn:hover {
            transform: translateY(-2px);
            opacity: 0.9;
        }

        /* Hero section */
        .hero {
            min-height: 540px;
            padding: 85px 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 50px;
            background: linear-gradient(120deg, #eaf2ff, #f8faff);
        }

        .hero-content {
            max-width: 600px;
        }

        .tag {
            display: inline-block;
            padding: 8px 15px;
            background: #dceaff;
            color: #1456c0;
            border-radius: 30px;
            font-size: 13px;
            font-weight: 700;
            margin-bottom: 22px;
        }

        .hero h1 {
            font-size: 52px;
            line-height: 1.15;
            margin-bottom: 22px;
            color: #152747;
        }

        .hero h1 span {
            color: #1456c0;
        }

        .hero p {
            color: #64748b;
            line-height: 1.8;
            font-size: 17px;
            margin-bottom: 30px;
        }

        .hero-image {
            width: 43%;
            min-width: 300px;
            max-width: 480px;
            background: linear-gradient(145deg, #1456c0, #092d70);
            border-radius: 28px;
            padding: 35px;
            color: white;
            box-shadow: 0 20px 45px rgba(20,86,192,0.22);
        }

        .card-top {
            display: flex;
            justify-content: space-between;
            margin-bottom: 55px;
        }

        .card-chip {
            width: 45px;
            height: 35px;
            background: #e9c979;
            border-radius: 8px;
        }

        .card-number {
            font-size: 20px;
            letter-spacing: 3px;
            margin-bottom: 25px;
        }

        .card-bottom {
            display: flex;
            justify-content: space-between;
            align-items: end;
        }

        .card-bottom small {
            opacity: 0.75;
        }

        /* Statistics */
        .stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            padding: 35px 8%;
            background: white;
        }

        .stat {
            text-align: center;
        }

        .stat h2 {
            font-size: 27px;
            color: #1456c0;
            margin-bottom: 7px;
        }

        .stat p {
            color: #64748b;
        }

        /* Services */
        .services {
            padding: 80px 8%;
            text-align: center;
        }

        .section-heading {
            font-size: 34px;
            margin-bottom: 12px;
        }

        .section-description {
            color: #64748b;
            margin-bottom: 45px;
        }

        .service-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }

        .service-card {
            background: white;
            padding: 35px 25px;
            border-radius: 15px;
            text-align: left;
            box-shadow: 0 5px 25px rgba(0,0,0,0.04);
            transition: 0.3s;
        }

        .service-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 12px 30px rgba(20,86,192,0.10);
        }

        .service-icon {
            width: 55px;
            height: 55px;
            display: grid;
            place-items: center;
            border-radius: 13px;
            background: #eaf2ff;
            font-size: 25px;
            margin-bottom: 20px;
        }

        .service-card h3 {
            margin-bottom: 12px;
        }

        .service-card p {
            color: #64748b;
            line-height: 1.7;
        }

        /* Security section */
        .security {
            margin: 10px 8% 75px;
            padding: 50px;
            border-radius: 20px;
            background: #102b57;
            color: white;
            text-align: center;
        }

        .security h2 {
            font-size: 30px;
            margin-bottom: 15px;
        }

        .security p {
            color: #d0dcf0;
            line-height: 1.8;
            max-width: 700px;
            margin: auto;
        }

        
		/* Footer */
		footer {
		    width: 100%;
		    box-sizing: border-box;
		    background: #172033;
		    color: #ffffff;
		    text-align: center;
		    padding: 35px 20px;
		    margin-top: 50px;
		}
		
		footer h3 {
		    font-size: 24px;
		    margin-bottom: 12px;
		    color: #ffffff;
		}
		
		footer p {
		    font-size: 14px;
		    line-height: 1.7;
		    margin: 8px 0;
		    color: #cbd5e1;
		    overflow-wrap: anywhere;
		}
		
		footer strong {
		    color: #60a5fa;
		    font-weight: 600;
		}
		#bubbles {
		    position: fixed;
		    inset: 0;
		    width: 100%;
		    height: 100%;
		    z-index: -1;              /* behind the content */
		    pointer-events: none;     /* doesn't block clicks */
		}
		/* Tablet */
		@media (max-width: 768px) {
		    footer {
		        padding: 30px 18px;
		    }
		
		    footer h3 {
		        font-size: 22px;
		    }
		
		    footer p {
		        font-size: 13px;
		    }
		}
		
		/* Mobile */
		@media (max-width: 480px) {
		    footer {
		        padding: 25px 15px;
		        margin-top: 35px;
		    }
		
		    footer h3 {
		        font-size: 20px;
		    }
		
		    footer p {
		        font-size: 12px;
		        line-height: 1.8;
		    }
		}

        /* Responsive design */
        @media(max-width: 850px) {
            .hero {
                flex-direction: column;
                align-items: flex-start;
            }

            .hero h1 {
                font-size: 40px;
            }

            .hero-image {
                width: 100%;
            }

            .nav-links {
                display: none;
            }

            .service-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 550px) {
            .navbar {
                padding: 18px 5%;
            }

            .logo {
                font-size: 20px;
            }

            .nav-buttons {
                gap: 7px;
            }

            .btn {
                padding: 9px 12px;
                font-size: 13px;
            }

            .hero {
                padding: 60px 6%;
            }

            .hero h1 {
                font-size: 34px;
            }

            .hero-image {
                min-width: 0;
            }

            .stats {
                grid-template-columns: 1fr;
            }

            .service-grid {
                grid-template-columns: 1fr;
            }

            .security {
                margin: 10px 5% 50px;
                padding: 35px 20px;
            }
        }
        
		
    </style>
</head>

<body>
	<canvas id="bubbles" aria-hidden="true"></canvas>
    <!-- Navigation -->
    <header class="navbar">

        <div class="logo">
            Secure<span>Bank.</span>
        </div>

        <nav class="nav-links">
            <a href="#home">Home</a>
            <a href="#services">Services</a>
            <a href="#security">Security</a>
        </nav>

        <div class="nav-buttons">
            <a href="login" class="btn login-btn">Login</a>
            <a href="register" class="btn register-btn">Register</a>
        </div>

    </header>


    <!-- Hero Section -->
    <section class="hero" id="home">

        <div class="hero-content">

            <span class="tag">YOUR MONEY. YOUR CONTROL.</span>

            <h1>
                Banking Made
                <span>Simple & Secure.</span>
            </h1>

            <p>
                Manage your money anytime, anywhere.
                Enjoy convenient online banking with easy deposits,
                withdrawals, account management and transaction history.
            </p>

            <a href="register" class="btn register-btn">
                Get Started &#8594;
            </a>

            <a href="login" class="btn login-btn">
                Sign In
            </a>

        </div>


        <!-- Banking Card -->
        <div class="hero-image">

            <div class="card-top">
                <h3>SecureBank</h3>
                <div class="card-chip"></div>
            </div>

            <p style="opacity:0.75;">ACCOUNT BALANCE</p>

            <h2 style="font-size: 36px; margin: 10px 0 35px;">
			    &#8377; XX,XXX.XX
			</h2>

            <div class="card-number">
                **** **** **** 1234
            </div>

            <div class="card-bottom">
                <div>
                    <small>ACCOUNT HOLDER</small>
                    <h4>YOUR NAME</h4>
                </div>

                <div>
                    <small>ACCOUNT TYPE</small>
                    <h4>SAVINGS</h4>
                </div>
            </div>

        </div>

    </section>


    <!-- Highlights -->
    <section class="stats">

        <div class="stat">
            <h2>24/7</h2>
            <p>Online Access</p>
        </div>

        <div class="stat">
            <h2>Easy</h2>
            <p>Money Management</p>
        </div>

        <div class="stat">
            <h2>Secure</h2>
            <p>Account Access</p>
        </div>

    </section>


    <!-- Services -->
    <section class="services" id="services">

        <h2 class="section-heading">Banking Services</h2>

        <p class="section-description">
            Everything you need to manage your bank account.
        </p>

        <div class="service-grid">

            <div class="service-card">
                <div class="service-icon">&#128179;</div>
                <h3>Account Management</h3>
                <p>
                    View your account details and check your
                    available account balance.
                </p>
            </div>

            <div class="service-card">
                <div class="service-icon">&#128176;</div>
                <h3>Money Deposit</h3>
                <p>
                    Add money to your account and keep track
                    of your updated balance.
                </p>
            </div>

            <div class="service-card">
                <div class="service-icon">&#127975;</div>
                <h3>Money Withdrawal</h3>
                <p>
                    Withdraw money conveniently while
                    maintaining your account balance.
                </p>
            </div>

            <div class="service-card">
                <div class="service-icon">&#128202;</div>
                <h3>Transaction History</h3>
                <p>
                    View your previous deposits and withdrawals
                    in one place.
                </p>
            </div>

            <div class="service-card">
                <div class="service-icon">&#128272;</div>
                <h3>Secure Login</h3>
                <p>
                    Access your personal banking dashboard
                    using your registered credentials.
                </p>
            </div>

            <div class="service-card">
                <div class="service-icon">&#9889;</div>
                <h3>Quick Access</h3>
                <p>
                    Access your banking services through
                    a simple and user-friendly interface.
                </p>
            </div>

        </div>

    </section>


    <!-- Security -->
    <section class="security" id="security">

        <h2>Your Banking, Your Confidence.</h2>

        <p>
            Access your account through a secure login and
            manage your banking activities conveniently.
            Always protect your password and never share
            your login credentials with anyone.
        </p>

    </section>


    <!-- Footer -->
    <footer>
	    <h3>SecureBank.</h3>
	
	    <p>
	        Online Banking Management System
	    </p>
	
	    <p>
	        Developed by <strong>Nalamasa Bharath</strong>
	    </p>
	
	    <p>
	        &copy; 2026 SecureBank. Academic project demonstration.
	    </p>
	</footer>
	<script>
    const canvas = document.getElementById("bubbles");
    const ctx = canvas.getContext("2d");
    let balls = [];

    function setup() {
        canvas.width = window.innerWidth;
        canvas.height = window.innerHeight;
        const count = window.innerWidth < 550 ? 12 : 25;

        balls = Array.from({ length: count }, () => {
            const angle = Math.random() * Math.PI * 2;   // any direction
            const speed = 0.3 + Math.random() * 0.6;
            return {
                x: Math.random() * canvas.width,
                y: Math.random() * canvas.height,
                dx: Math.cos(angle) * speed,
                dy: Math.sin(angle) * speed,
                r: 12 + Math.random() * 28               // size
            };
        });
    }

    function drawBall(b) {
        const shine = ctx.createRadialGradient(
            b.x - b.r * 0.35, b.y - b.r * 0.35, b.r * 0.1,
            b.x, b.y, b.r
        );
        shine.addColorStop(0, "rgba(255, 255, 255, 0.9)");
        shine.addColorStop(0.4, "rgba(186, 230, 253, 0.25)");
        shine.addColorStop(1, "rgba(96, 165, 250, 0.3)");

        ctx.fillStyle = shine;
        ctx.beginPath();
        ctx.arc(b.x, b.y, b.r, 0, Math.PI * 2);
        ctx.fill();
    }

    function draw() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);

        for (const b of balls) {
            b.x += b.dx;
            b.y += b.dy;
            if (b.x < b.r) b.dx = Math.abs(b.dx);        // bounce off edges
            if (b.x > canvas.width - b.r) b.dx = -Math.abs(b.dx);
            if (b.y < b.r) b.dy = Math.abs(b.dy);
            if (b.y > canvas.height - b.r) b.dy = -Math.abs(b.dy);
            drawBall(b);
        }

        requestAnimationFrame(draw);                     // repeat forever
    }

    window.addEventListener("resize", setup);
    setup();
    draw();
</script>
</body>
</html>
