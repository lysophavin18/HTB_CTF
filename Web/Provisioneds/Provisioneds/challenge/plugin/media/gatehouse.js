(() => {
  const monthSelect = document.querySelector("[data-month-select]");
  const monthPanels = Array.from(document.querySelectorAll("[data-month-panel]"));
  let activeWard = document.querySelector("[data-ward-target]")?.dataset.wardTarget
    || monthPanels[0]?.dataset.wardPanel
    || "";

  const showMonthlyGoods = () => {
    if (monthPanels.length === 0) {
      return;
    }

    const selectedMonth = monthSelect?.value || monthPanels[0]?.dataset.monthPanel || "";

    monthPanels.forEach((panel) => {
      const isActive = panel.dataset.monthPanel === selectedMonth && panel.dataset.wardPanel === activeWard;

      panel.classList.toggle("is-active", isActive);
      panel.setAttribute("aria-hidden", isActive ? "false" : "true");
    });
  };

  if (monthSelect && monthPanels.length > 0) {
    monthSelect.addEventListener("change", showMonthlyGoods);
    showMonthlyGoods();
  }

  document.querySelectorAll("[data-ward-map]").forEach((map) => {
    const markers = Array.from(map.querySelectorAll("[data-ward-target]"));
    const cards = Array.from(map.querySelectorAll("[data-ward-card]"));

    if (markers.length === 0 || cards.length === 0) {
      return;
    }

    const showWard = (slug) => {
      activeWard = slug;

      markers.forEach((marker) => {
        const isActive = marker.dataset.wardTarget === slug;

        marker.classList.toggle("is-active", isActive);
        marker.setAttribute("aria-pressed", isActive ? "true" : "false");
      });

      cards.forEach((card) => {
        const isActive = card.dataset.wardCard === slug;

        card.classList.toggle("is-active", isActive);
        card.setAttribute("aria-hidden", isActive ? "false" : "true");
      });

      showMonthlyGoods();
    };

    markers.forEach((marker) => {
      marker.addEventListener("click", () => showWard(marker.dataset.wardTarget || ""));
    });

    showWard(markers[0].dataset.wardTarget || "");
  });

  document.querySelectorAll("[data-carousel]").forEach((carousel) => {
    const slides = Array.from(carousel.querySelectorAll("[data-carousel-slide]"));
    const dots = Array.from(carousel.querySelectorAll("[data-carousel-dot]"));
    const previous = carousel.querySelector("[data-carousel-prev]");
    const next = carousel.querySelector("[data-carousel-next]");
    const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    let active = 0;
    let timer = null;

    if (slides.length === 0) {
      return;
    }

    const showSlide = (index) => {
      active = (index + slides.length) % slides.length;

      slides.forEach((slide, slideIndex) => {
        const isActive = slideIndex === active;

        slide.classList.toggle("is-active", isActive);
        slide.setAttribute("aria-hidden", isActive ? "false" : "true");
      });

      dots.forEach((dot, dotIndex) => {
        const isActive = dotIndex === active;

        dot.classList.toggle("is-active", isActive);
        dot.setAttribute("aria-pressed", isActive ? "true" : "false");
      });
    };

    const stop = () => {
      if (timer) {
        window.clearInterval(timer);
        timer = null;
      }
    };

    const start = () => {
      if (!reduceMotion && slides.length > 1 && !timer) {
        timer = window.setInterval(() => showSlide(active + 1), 7000);
      }
    };

    previous?.addEventListener("click", () => {
      stop();
      showSlide(active - 1);
      start();
    });

    next?.addEventListener("click", () => {
      stop();
      showSlide(active + 1);
      start();
    });

    dots.forEach((dot) => {
      dot.addEventListener("click", () => {
        stop();
        showSlide(Number.parseInt(dot.dataset.carouselIndex || "0", 10) || 0);
        start();
      });
    });

    carousel.addEventListener("mouseenter", stop);
    carousel.addEventListener("mouseleave", start);
    carousel.addEventListener("focusin", stop);
    carousel.addEventListener("focusout", start);

    showSlide(0);
    start();
  });
})();
