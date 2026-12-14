<template>
  <section class="home-services-section">
    <RevealOnScroll>
      <div class="home-services-section__head">
        <h2 class="home-services-section__title">Ключевые измерения</h2>
        <p class="home-services-section__desc">
          Основные виды испытаний, которые мы выполняем на объектах.
        </p>
      </div>
    </RevealOnScroll>

    <div class="home-services">
      <RevealOnScroll
        v-for="(slide, index) in homeSlides"
        :key="slide.title"
        :delay="index * 70">
        <NuxtLink
          :to="slide.to"
          class="home-services__card">
          <div class="home-services__media">
            <img
              class="home-services__image"
              :src="slide.image"
              :alt="slide.title"
              loading="lazy"
              decoding="async" />
          </div>
          <div class="home-services__body">
            <h3 class="home-services__name">{{ slide.title }}</h3>
          </div>
          <p class="home-services__desc">{{ slide.description }}</p>
        </NuxtLink>
      </RevealOnScroll>
    </div>
  </section>
</template>

<script lang="ts" setup>
import servicePhaseZero from '~/assets/images/services/service-phase-zero.webp'
import serviceUzo from '~/assets/images/services/service-uzo.webp'
import serviceBreaker from '~/assets/images/services/service-breaker.webp'
import serviceInsulation from '~/assets/images/services/service-insulation.webp'
import serviceGrounding from '~/assets/images/services/service-grounding.webp'
import serviceBonding from '~/assets/images/services/service-bonding.webp'

type HomeSlide = {
  title: string
  description: string
  image: string
  to: string
}

const homeSlides: HomeSlide[] = [
  {
    title: 'Измерение цепи "фаза-ноль"',
    description:
      'Данная процедура защитит ваше оборудование и поможет выявить неисправности. Измерение цепи фаза-ноль — важный этап проверки.',
    image: servicePhaseZero,
    to: '/services#low-voltage',
  },
  {
    title: 'Проверка УЗО',
    description:
      'Наши специалисты проводят детальную проверку УЗО с использованием современных приборов.',
    image: serviceUzo,
    to: '/services#low-voltage',
  },
  {
    title: 'Проверка автоматических выключателей',
    description:
      'Проверка производится при наличии требуемых условий, а также с использованием специального оборудования.',
    image: serviceBreaker,
    to: '/services#low-voltage',
  },
  {
    title: 'Измерение сопротивления изоляции',
    description:
      'Эта процедура важна в первую очередь для проверки всего оборудования на крупных предприятиях.',
    image: serviceInsulation,
    to: '/services#low-voltage',
  },
  {
    title: 'Проверка контуров заземления',
    description:
      'Наши специалисты выполняют проверки абсолютно всех требуемых электрических элементов.',
    image: serviceGrounding,
    to: '/services#low-voltage',
  },
  {
    title: 'Проверка металлосвязи',
    description:
      'Мы проверим сопротивление и механическую надежность всех соединений, обеспечивающих заземление.',
    image: serviceBonding,
    to: '/services#low-voltage',
  },
]
</script>

<style lang="scss" scoped>
.home-services-section {
  margin-bottom: 48px;
}

.home-services-section__head {
  margin-bottom: 28px;
  max-width: 560px;
}

.home-services-section__title {
  margin: 0 0 8px;
  font-size: clamp(1.4rem, 2.4vw, 1.85rem);
  font-weight: 700;
  color: var(--lenet-body-text);
}

.home-services-section__desc {
  margin: 0;
  font-size: 1rem;
  line-height: 1.5;
  color: var(--lenet-text-muted);
}

.home-services {
  width: 100%;
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 1px;
  margin-bottom: 0;
  padding: 0;
  box-sizing: border-box;
  background: rgba(13, 27, 42, 0.12);

  > :deep(.reveal) {
    min-width: 0;
    height: 100%;
    background: #fff;
  }
}

.home-services__card {
  position: relative;
  display: flex;
  flex-direction: column;
  min-width: 0;
  height: 100%;
  text-decoration: none;
  color: inherit;
  background: #fff;
  border: none;
  box-shadow: none;

  &:hover,
  &:focus-visible {
    .home-services__image {
      transform: scale(1.04);
      filter: blur(5px);
    }

    .home-services__desc {
      opacity: 1;
      transform: translateY(0);
      pointer-events: auto;
    }

    .home-services__body {
      opacity: 0;
    }
  }
}

.home-services__media {
  position: relative;
  aspect-ratio: 16 / 10;
  overflow: hidden;
  background: #fff;
}

.home-services__image {
  width: 100%;
  height: 100%;
  object-fit: contain;
  object-position: center;
  display: block;
  padding: 10px;
  box-sizing: border-box;
  transition:
    transform 0.35s ease,
    filter 0.35s ease;
}

.home-services__body {
  padding: 14px 14px 16px;
  display: flex;
  flex-direction: column;
  flex: 1;
  transition: opacity 0.45s ease;
}

.home-services__name {
  margin: 0;
  font-size: 0.92rem;
  font-weight: 700;
  line-height: 1.3;
  color: var(--lenet-body-text);
}

.home-services__desc {
  position: absolute;
  inset: 0;
  z-index: 2;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0;
  padding: 20px 18px;
  background: rgba(255, 255, 255, 0.48);
  font-size: 0.82rem;
  font-weight: 600;
  line-height: 1.45;
  text-align: center;
  color: var(--lenet-body-text);
  opacity: 0;
  transform: translateY(8px);
  pointer-events: none;
  transition:
    opacity 0.45s ease,
    transform 0.45s ease;
}

@media (max-width: 900px) {
  .home-services {
    grid-template-columns: 1fr;
  }

  .home-services__card {
    &:hover,
    &:focus-visible {
      .home-services__image {
        transform: none;
        filter: none;
      }

      .home-services__body {
        opacity: 1;
      }

      .home-services__desc {
        transform: none;
      }
    }
  }

  .home-services__desc {
    position: static;
    inset: auto;
    display: block;
    z-index: auto;
    order: 1;
    padding: 0 14px 14px;
    background: transparent;
    text-align: left;
    font-weight: 500;
    color: var(--lenet-text-muted);
    opacity: 1;
    transform: none;
    pointer-events: auto;
  }

  .home-services__body {
    order: 0;
  }

  .home-services__media {
    order: -1;
  }
}

@media (min-width: 701px) and (max-width: 900px) {
  .home-services {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}
</style>
