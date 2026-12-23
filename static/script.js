
// Animate dashboard KPI numbers
document.addEventListener("DOMContentLoaded", () => {
    const counters = document.querySelectorAll(".counter");

    counters.forEach((counter) => {
        const target = Number(counter.dataset.value);
        const duration = 1500;
        const startTime = performance.now();

        function updateCounter(currentTime) {
            const progress = Math.min(
                (currentTime - startTime) / duration,
                1
            );

            const currentValue = target * progress;

            counter.textContent = Number.isInteger(target)
                ? Math.floor(currentValue).toLocaleString()
                : currentValue.toLocaleString(undefined, {
                    minimumFractionDigits: 2,
                    maximumFractionDigits: 2
                });

            if (progress < 1) {
                requestAnimationFrame(updateCounter);
            }
        }

        requestAnimationFrame(updateCounter);
    });

    // Live date and time
    function updateClock() {
        const clock = document.getElementById("clock");

        if (clock) {
            clock.textContent = new Date().toLocaleString();
        }
    }

    updateClock();
    setInterval(updateClock, 1000);

    console.log("E-commerce dashboard JavaScript loaded!");
});

// Dark/light theme switch
function toggleTheme() {
    document.body.classList.toggle("light-mode");

    const button = document.getElementById("themeButton");

    if (button) {
        button.textContent =
            document.body.classList.contains("light-mode")
                ? "🌙 Dark Mode"
                : "☀️ Light Mode";
    }
}
