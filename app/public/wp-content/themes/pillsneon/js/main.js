/**
 * PillsNeon Theme JS
 * Version: 1.1.2
 */

document.addEventListener('DOMContentLoaded', () => {
    // 1. Reveal on Scroll
    const reveals = document.querySelectorAll('.reveal');
    const revealObserver = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('active');
            }
        });
    }, { threshold: 0.1 });

    reveals.forEach(reveal => revealObserver.observe(reveal));

    // 2. Header Scroll Effect
    const header = document.querySelector('.site-header');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            header.classList.add('scrolled');
        } else {
            header.classList.remove('scrolled');
        }
    });

    // 3. Hero Slide Parallax
    const heroBg = document.querySelector('.hero-slide-bg');
    if (heroBg) {
        window.addEventListener('scroll', () => {
            const scrolled = window.scrollY;
            heroBg.style.transform = `translateY(${scrolled * 0.4}px) scale(${1 + scrolled * 0.0005})`;
        });
    }

    // 4. Form Validation & UI feedback
    const collabForm = document.getElementById('collab-form');
    if (collabForm) {
        collabForm.addEventListener('submit', (e) => {
            const btn = collabForm.querySelector('button');
            btn.textContent = 'Отправка...';
            btn.style.opacity = '0.7';
        });
    }

    // 5. Check URL params for status notifications
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('status') === 'success') {
        alert('Запрос успешно отправлен! Мы свяжемся с вами в ближайшее время.');
        // Clear param without reload
        window.history.replaceState({}, document.title, window.location.pathname);
    }

    // 6. Hero Carousel Auto-scroll and Indicators
    const carouselWrapper = document.getElementById('carousel-wrapper');
    if (carouselWrapper) {
        const slides = carouselWrapper.querySelectorAll('.carousel-slide');
        const indicators = document.querySelectorAll('.indicator-dot');
        
        if (slides.length > 1) {
            let currentIndex = 0;
            const scrollInterval = 5000; // 5 seconds
            let isTransitioning = false; // Flag to prevent multiple rapid scrolls
            
            function scrollToSlide(index) {
                if (index < 0 || index >= slides.length || isTransitioning) return;
                
                isTransitioning = true;
                currentIndex = index;
                
                // Scroll wrapper
                const slideWidth = slides[0].offsetWidth;
                carouselWrapper.scrollTo({
                    left: slideWidth * currentIndex,
                    behavior: 'smooth'
                });
                
                // Update indicators
                indicators.forEach((ind, i) => {
                    if (i === currentIndex) {
                        ind.classList.add('active');
                    } else {
                        ind.classList.remove('active');
                    }
                });

                // Reset transitioning flag after animation completes
                setTimeout(() => {
                    isTransitioning = false;
                }, 600); // adjust timing according to smooth scroll duration
            }

            // Next slide
            function nextSlide() {
                let next = currentIndex + 1;
                if (next >= slides.length) {
                    next = 0;
                }
                scrollToSlide(next);
            }

            // Auto scroll
            let autoScrollTimer = setInterval(nextSlide, scrollInterval);

            // Handle indicator clicks
            indicators.forEach((indicator) => {
                indicator.addEventListener('click', (e) => {
                    // Prevent default to avoid jumping if it's an anchor, though it's a div here
                    e.preventDefault();
                    if(isTransitioning) return;
                    clearInterval(autoScrollTimer);
                    const index = parseInt(e.target.getAttribute('data-index'));
                    scrollToSlide(index);
                    autoScrollTimer = setInterval(nextSlide, scrollInterval);
                });
            });

            // Pause on hover
            carouselWrapper.addEventListener('mouseenter', () => clearInterval(autoScrollTimer));
            carouselWrapper.addEventListener('mouseleave', () => autoScrollTimer = setInterval(nextSlide, scrollInterval));

            // Sync indicators on manual scroll
            let isScrolling;
            carouselWrapper.addEventListener('scroll', () => {
                // If the scroll was triggered by our code (isTransitioning), don't interfere
                if (isTransitioning) return;

                window.clearTimeout(isScrolling);
                isScrolling = setTimeout(() => {
                    const scrollLeft = carouselWrapper.scrollLeft;
                    if(slides.length > 0) {
                        const slideWidth = slides[0].offsetWidth;
                        // Protect against division by zero just in case
                        if(slideWidth > 0) {
                             const newIndex = Math.round(scrollLeft / slideWidth);
                             if (newIndex !== currentIndex && newIndex >= 0 && newIndex < slides.length) {
                                 currentIndex = newIndex;
                                 indicators.forEach((ind, i) => {
                                     if (i === currentIndex) {
                                         ind.classList.add('active');
                                     } else {
                                         ind.classList.remove('active');
                                     }
                                 });
                                 // Update auto-scroll timer to prevent immediate jump after manual scroll
                                 clearInterval(autoScrollTimer);
                                 autoScrollTimer = setInterval(nextSlide, scrollInterval);
                             }
                        }
                    }
                }, 100); // 100ms delay to wait for scroll to end
            });
            
            // Fix window resize to correctly align active slide
            window.addEventListener('resize', () => {
                if (slides.length > 0) {
                    const slideWidth = slides[0].offsetWidth;
                    carouselWrapper.scrollTo({
                        left: slideWidth * currentIndex,
                        behavior: 'auto' // instant scroll
                    });
                }
            });
            
            // Initial styling for the first indicator
            if(indicators.length > 0) {
                indicators.forEach(ind => ind.classList.remove('active'));
                indicators[0].classList.add('active');
            }
        }
    }

    // 7. Mobile Menu Toggle
    const menuToggle = document.querySelector('.menu-toggle');
    const mainNav = document.querySelector('.main-nav');
    
    if (menuToggle && mainNav) {
        menuToggle.addEventListener('click', () => {
            menuToggle.classList.toggle('active');
            mainNav.classList.toggle('active');
            document.body.classList.toggle('no-scroll'); // Prevent scroll when menu is open
        });

        // Close menu when a link is clicked
        const navLinks = mainNav.querySelectorAll('a');
        navLinks.forEach(link => {
            link.addEventListener('click', () => {
                menuToggle.classList.remove('active');
                mainNav.classList.remove('active');
                document.body.classList.remove('no-scroll');
            });
        });
    }

    // 8. Custom Select Implementation
    const nativeSelects = document.querySelectorAll('select');
    nativeSelects.forEach(select => {
        const wrapper = document.createElement('div');
        wrapper.className = 'custom-select-wrapper';
        
        const trigger = document.createElement('div');
        trigger.className = 'custom-select-trigger';
        trigger.textContent = select.options[select.selectedIndex].textContent;
        
        const optionsContainer = document.createElement('div');
        optionsContainer.className = 'custom-options';
        
        Array.from(select.options).forEach((option, index) => {
            const customOption = document.createElement('div');
            customOption.className = 'custom-option' + (index === select.selectedIndex ? ' selected' : '');
            customOption.textContent = option.textContent;
            customOption.setAttribute('data-value', option.value);
            
            customOption.addEventListener('click', () => {
                const prevSelected = optionsContainer.querySelector('.custom-option.selected');
                if (prevSelected) prevSelected.classList.remove('selected');
                
                customOption.classList.add('selected');
                trigger.textContent = customOption.textContent;
                select.value = customOption.getAttribute('data-value');
                
                // Trigger change event on native select for compatibility
                select.dispatchEvent(new Event('change'));
                
                wrapper.classList.remove('open');
            });
            
            optionsContainer.appendChild(customOption);
        });
        
        wrapper.appendChild(trigger);
        wrapper.appendChild(optionsContainer);
        
        // Hide native select and insert custom
        select.classList.add('hidden-select');
        select.parentNode.insertBefore(wrapper, select.nextSibling);
        
        trigger.addEventListener('click', (e) => {
            e.stopPropagation();
            // Close all other selects
            document.querySelectorAll('.custom-select-wrapper').forEach(w => {
                if(w !== wrapper) w.classList.remove('open');
            });
            wrapper.classList.toggle('open');
        });
    });

    // Close dropdowns when clicking outside
    window.addEventListener('click', () => {
        document.querySelectorAll('.custom-select-wrapper').forEach(w => w.classList.remove('open'));
    });

    // 9. Flatpickr Initialization
    if (typeof flatpickr !== 'undefined') {
        flatpickr('input[type="date"]', {
            locale: 'ru',
            dateFormat: 'd.m.Y',
            disableMobile: "true", // Force custom picker on mobile too for style
        });
    }

    // 10. Sliding Nav Indicator
    const navContainer = document.querySelector('.main-nav');
    const navIndicator = document.querySelector('.nav-active-indicator');
    const navItems = document.querySelectorAll('.main-nav li');
    const currentItem = document.querySelector('.main-nav .current-menu-item');

    if (navContainer && navIndicator) {
        function moveIndicator(el) {
            if (!el) {
                navIndicator.style.opacity = '0';
                return;
            }
            
            // Only on desktop
            if (window.innerWidth > 1200) {
                const rect = el.getBoundingClientRect();
                const containerRect = navContainer.getBoundingClientRect();
                
                navIndicator.style.width = `${rect.width}px`;
                navIndicator.style.left = `${rect.left - containerRect.left}px`;
                navIndicator.style.opacity = '1';
            } else {
                navIndicator.style.opacity = '0';
            }
        }

        // Initialize position based on current item
        if (currentItem) {
            // Delay slightly to ensure layout is ready
            setTimeout(() => moveIndicator(currentItem), 100);
        }

        navItems.forEach(item => {
            item.addEventListener('mouseenter', () => moveIndicator(item));
        });

        navContainer.addEventListener('mouseleave', () => {
            if (currentItem) {
                moveIndicator(currentItem);
            } else {
                navIndicator.style.opacity = '0';
            }
        });

        // Recalculate on resize
        window.addEventListener('resize', () => {
            if (window.innerWidth > 1200) {
                if (currentItem) moveIndicator(currentItem);
            } else {
                navIndicator.style.opacity = '0';
            }
        });
    }

    // 11. Theme Toggle
    const themeToggle = document.getElementById('theme-toggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', () => {
            const currentTheme = document.documentElement.getAttribute('data-theme') || 'dark';
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            
            document.documentElement.setAttribute('data-theme', newTheme);
            localStorage.setItem('theme', newTheme);
        });
    }
});
