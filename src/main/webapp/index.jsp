<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>SkillHub Training Management Portal</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <style>

        body{
            font-family:'Poppins',sans-serif;
        }

        .hero-bg{
            background:linear-gradient(135deg,#0f172a,#1d4ed8,#06b6d4);
        }

        .glass{
            background:rgba(255,255,255,.1);
            backdrop-filter:blur(20px);
            border:1px solid rgba(255,255,255,.15);
        }

        .blob{
            position:absolute;
            border-radius:9999px;
            filter:blur(70px);
            opacity:.35;
            animation:float 10s ease-in-out infinite;
        }

        .blob2{
            animation-delay:2s;
        }

        .blob3{
            animation-delay:4s;
        }

        @keyframes float{
            0%,100%{
                transform:translateY(0px) translateX(0px);
            }
            50%{
                transform:translateY(-40px) translateX(20px);
            }
        }

        .fade-up{
            animation:fadeUp 1s ease;
        }

        @keyframes fadeUp{
            from{
                opacity:0;
                transform:translateY(60px);
            }
            to{
                opacity:1;
                transform:translateY(0);
            }
        }

        .card-hover{
            transition:.5s;
        }

        .card-hover:hover{
            transform:translateY(-15px) scale(1.05);
            box-shadow:0 30px 50px rgba(0,0,0,.35);
        }

        .glow{
            box-shadow:0 0 35px rgba(59,130,246,.6);
        }

    </style>

</head>

<body class="hero-bg min-h-screen overflow-x-hidden text-white">

<!-- Animated Background -->
<div class="blob bg-cyan-400 w-96 h-96 top-10 left-10"></div>
<div class="blob blob2 bg-purple-500 w-80 h-80 bottom-0 right-0"></div>
<div class="blob blob3 bg-pink-500 w-72 h-72 top-1/2 left-1/2"></div>

<div class="relative z-10">

    <!-- Header -->
    <header class="py-8">

        <div class="max-w-7xl mx-auto px-8 flex justify-between items-center">

            <h1 class="text-4xl font-extrabold tracking-wide">
                🚀 SkillHub
            </h1>

            <div class="flex items-center gap-4">
                <a href="${pageContext.request.contextPath}/login" class="px-6 py-3 rounded-full bg-white text-blue-700 font-semibold hover:bg-blue-600 hover:text-white duration-300 shadow-xl">Login</a>
                <a href="${pageContext.request.contextPath}/register-student" class="px-6 py-3 rounded-full bg-transparent border border-white text-white font-semibold hover:bg-white hover:text-blue-700 duration-300">Sign Up</a>
            </div>

        </div>

    </header>

    <!-- Hero -->

    <section class="max-w-7xl mx-auto px-8 py-20">

        <div class="grid lg:grid-cols-2 gap-16 items-center">

            <!-- Left -->

            <div class="fade-up">

                <h2 class="text-6xl font-extrabold leading-tight mb-8">

                    Build Your
                    <span class="text-cyan-300">
Future Skills
</span>

                    Today

                </h2>

                <p class="text-xl text-gray-200 leading-9 mb-10">

                    SkillHub Training Academy empowers students and professionals with industry-focused technology, business, leadership and professional development programmes.

                    Learn from expert trainers, track your progress, and earn certifications that matter.

                </p>

                <div class="flex flex-wrap gap-6">
                    <a href="${pageContext.request.contextPath}/login" class="bg-cyan-400 hover:bg-cyan-300 text-slate-900 font-bold px-8 py-4 rounded-full duration-300 shadow-2xl glow">Login to Portal</a>
                    <a href="${pageContext.request.contextPath}/register-student" class="border border-white px-8 py-4 rounded-full hover:bg-white hover:text-blue-900 duration-300">Sign Up</a>
                    <a href="#features" class="border border-white px-8 py-4 rounded-full hover:bg-white hover:text-blue-900 duration-300">Explore Features</a>
                </div>

            </div>

            <!-- Right -->

            <div class="fade-up">

                <div class="glass rounded-3xl p-10 shadow-2xl">

                    <img
                            src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=900&q=80"
                            class="rounded-3xl w-full h-96 object-cover">

                    <div class="grid grid-cols-3 gap-6 mt-8">

                        <div class="text-center">
                            <h3 class="text-4xl font-bold text-cyan-300">150+</h3>
                            <p>Courses</p>
                        </div>

                        <div class="text-center">
                            <h3 class="text-4xl font-bold text-green-300">5K+</h3>
                            <p>Students</p>
                        </div>

                        <div class="text-center">
                            <h3 class="text-4xl font-bold text-yellow-300">98%</h3>
                            <p>Success</p>
                        </div>

                    </div>

                </div>

            </div>

        </div>

    </section>

    <!-- Features -->

    <section id="features" class="max-w-7xl mx-auto px-8 py-16">

        <h2 class="text-center text-5xl font-bold mb-16">

            Why Choose SkillHub?

        </h2>

        <div class="grid md:grid-cols-2 lg:grid-cols-4 gap-8">

            <div class="glass rounded-3xl p-8 text-center card-hover">

                <div class="text-6xl mb-6">
                    📚
                </div>

                <h3 class="text-2xl font-bold mb-4">
                    Diverse Courses
                </h3>

                <p class="text-gray-200">

                    Technology, Business, Leadership and Professional Development Courses.

                </p>

            </div>

            <div class="glass rounded-3xl p-8 text-center card-hover">

                <div class="text-6xl mb-6">
                    👨‍🏫
                </div>

                <h3 class="text-2xl font-bold mb-4">
                    Expert Trainers
                </h3>

                <p class="text-gray-200">

                    Learn from highly qualified industry professionals.

                </p>

            </div>

            <div class="glass rounded-3xl p-8 text-center card-hover">

                <div class="text-6xl mb-6">
                    📈
                </div>

                <h3 class="text-2xl font-bold mb-4">
                    Track Progress
                </h3>

                <p class="text-gray-200">

                    Monitor attendance, achievements and certifications.

                </p>

            </div>

            <div class="glass rounded-3xl p-8 text-center card-hover">

                <div class="text-6xl mb-6">
                    🔐
                </div>

                <h3 class="text-2xl font-bold mb-4">
                    Secure Portal
                </h3>

                <p class="text-gray-200">

                    Modern authentication keeps your information safe.

                </p>

            </div>

        </div>

    </section>

    <!-- CTA -->

    <section class="max-w-5xl mx-auto px-8 py-20">

        <div class="glass rounded-[40px] text-center p-16 shadow-2xl">

            <h2 class="text-5xl font-bold mb-8">

                Ready to Begin Your Learning Journey?

            </h2>

            <p class="text-xl text-gray-200 mb-10">

                Join thousands of learners advancing their careers through SkillHub.

            </p>

            <div class="inline-flex gap-4">
                <a href="${pageContext.request.contextPath}/login" class="inline-block bg-gradient-to-r from-cyan-400 to-blue-500 hover:scale-110 duration-300 px-12 py-5 rounded-full text-xl font-bold shadow-2xl">🚀 Login Now</a>
                <a href="${pageContext.request.contextPath}/register-student" class="inline-block bg-white text-blue-700 px-8 py-5 rounded-full font-bold hover:bg-gray-100 duration-200">📝 Sign Up</a>
            </div>

        </div>

    </section>

    <!-- Footer -->

    <footer class="py-8 border-t border-white/20">

        <div class="text-center text-gray-300">

            © 2026 SkillHub Training Academy • Designed with ❤️ using Tailwind CSS

        </div>

    </footer>

</div>

</body>
</html>