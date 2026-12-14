<template>
  <section
    id="equipment"
    class="equipment">
    <div class="equipment__header">
      <h2 class="equipment__title">Наше оборудование</h2>

      <div class="equipment__nav">
        <button
          type="button"
          class="equipment__nav-btn"
          aria-label="Предыдущее оборудование"
          @click="goPrev">
          <i class="fas fa-arrow-left" aria-hidden="true"></i>
        </button>
        <button
          type="button"
          class="equipment__nav-btn equipment__nav-btn--primary"
          aria-label="Следующее оборудование"
          @click="goNext">
          <i class="fas fa-arrow-right" aria-hidden="true"></i>
        </button>
      </div>
    </div>

    <div class="equipment__body">
      <nav class="equipment__list" aria-label="Список оборудования">
        <button
          v-for="(item, index) in cards"
          :key="item.name"
          type="button"
          class="equipment__list-item"
          :class="{ 'equipment__list-item--active': index === activeIndex }"
          :aria-current="index === activeIndex ? 'true' : undefined"
          @click="activeIndex = index">
          <span class="equipment__list-dot" aria-hidden="true" />
          <span class="equipment__list-name">{{ item.name }}</span>
        </button>
      </nav>

      <div class="equipment__content">
        <div class="equipment__media">
          <div class="equipment__media-frame">
            <Transition name="equipment-crossfade">
              <NuxtImg
                :key="activeItem.src"
                class="equipment__image"
                :src="activeItem.src"
                :alt="activeItem.alt"
                format="webp"
                quality="90"
                loading="eager"
                preload />
            </Transition>
          </div>

          <div
            class="equipment__info"
            :class="{ 'equipment__info--open': infoOpen }">
            <button
              type="button"
              class="equipment__info-btn"
              :aria-expanded="infoOpen"
              :aria-controls="`equipment-info-${activeIndex}`"
              aria-label="Описание прибора"
              @click.stop="infoOpen = !infoOpen"
              @blur="onInfoBlur">
              <span aria-hidden="true">i</span>
            </button>
            <p
              :id="`equipment-info-${activeIndex}`"
              role="tooltip"
              class="equipment__info-tip">
              {{ activeItem.description }}
            </p>
          </div>
        </div>
      </div>
    </div>
  </section>
</template>

<script lang="ts" setup>
type EquipmentCard = {
  name: string;
  src: string;
  alt: string;
  description: string;
};

const cards: EquipmentCard[] = [
  {
    name: 'Sonel MPI-525',
    src: 'images/mpi525.jpg',
    alt: 'Многофункциональный прибор',
    description:
      'Универсальный прибор для измерения параметров электрических цепей: сопротивления изоляции, петли фаза-ноль, сопротивления заземления и пр.',
  },
  {
    name: 'Sonel MIC-2500',
    src: 'images/mic2500.jpg',
    alt: 'Измеритель сопротивления изоляции',
    description:
      'Измеритель сопротивления изоляции с возможностью испытания напряжением до 2500 В.',
  },
  {
    name: 'Сатурн-М1',
    src: 'images/saturn.jpg',
    alt: 'Аппарат для испытания автоматических выключателей',
    description:
      'Устройство для проверки автоматических выключателей. Проверка времятоковых характеристик с высокой точностью.',
  },
  {
    name: 'ТКА-ЛЮКС',
    src: 'images/tka.jpg',
    alt: 'Люксметр',
    description: 'Высокоточный прибор для измерения освещенности в широком диапазоне.',
  },
  {
    name: 'ИВТМ-7',
    src: 'images/ivtm.jpg',
    alt: 'Термогигрометр',
    description:
      'Прибор для одновременного измерения температуры и относительной влажности воздуха с памятью показаний.',
  },
  {
    name: 'ИСО-01',
    src: 'images/iso01.jpg',
    alt: 'Измеритель сопротивления обмоток',
    description:
      'Микроомметр для точного измерения сопротивления обмоток трансформаторов, кабелей и контактов.',
  },
  {
    name: 'МИКО-10',
    src: 'images/miko10.jpg',
    alt: 'Микроомметр',
    description:
      'Компактный цифровой микроомметр для измерения малых сопротивлений с высокой точностью.',
  },
  {
    name: 'АИД-70Ц',
    src: 'images/aid70c.jpg',
    alt: 'Аппарат испытательный',
    description:
      'Высоковольтный испытательный аппарат для проверки диэлектрической прочности изоляции кабелей и оборудования.',
  },
  {
    name: 'РЕТОМ-21',
    src: 'images/retom21.jpg',
    alt: 'Устройство проверки релейных защит',
    description: 'Универсальный реле-тестер для проверки устройств релейной защиты и автоматики.',
  },
  {
    name: 'БРИС',
    src: 'images/bris.jpg',
    alt: 'Ванна для испытания СИЗ',
    description: 'Специальная ванна для испытаний диэлектрических перчаток, бот и галош.',
  },
];

const activeIndex = ref(0);
const infoOpen = ref(false);

const activeItem = computed(() => cards[activeIndex.value] ?? cards[0]);

watch(activeIndex, () => {
  infoOpen.value = false;
});

const goPrev = () => {
  activeIndex.value = (activeIndex.value - 1 + cards.length) % cards.length;
};

const goNext = () => {
  activeIndex.value = (activeIndex.value + 1) % cards.length;
};

const onInfoBlur = (event: FocusEvent) => {
  const next = event.relatedTarget as Node | null;
  const root = (event.currentTarget as HTMLElement | null)?.closest('.equipment__info');
  if (!root || !next || !root.contains(next)) {
    infoOpen.value = false;
  }
};

onMounted(() => {
  cards.forEach((card) => {
    const img = new Image();
    img.src = `/${card.src}`;
  });
});
</script>

<style lang="scss" scoped>
.equipment {
  margin: 0 0 56px;
  padding: 28px 0 8px;
  scroll-margin-top: 96px;
}

.equipment__header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  margin-bottom: 36px;
}

.equipment__title {
  margin: 0;
  font-size: clamp(1.8rem, 3.2vw, 2.6rem);
  font-weight: 700;
  line-height: 1.15;
  color: var(--lenet-body-text);
}

.equipment__nav {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-shrink: 0;
}

.equipment__nav-btn {
  width: 44px;
  height: 44px;
  border: none;
  border-radius: 50%;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  background: transparent;
  color: var(--lenet-body-text);
  cursor: pointer;
  transition: background 0.2s ease, color 0.2s ease, transform 0.2s ease;

  &:hover {
    background: rgba(13, 27, 42, 0.06);
  }

  &:active {
    transform: scale(0.96);
  }

  &--primary {
    background: var(--lenet-accent);
    color: #fff;

    &:hover {
      background: #e6a600;
      color: #fff;
    }
  }
}

.equipment__body {
  display: grid;
  grid-template-columns: minmax(180px, 240px) minmax(0, 1fr);
  gap: 40px;
  align-items: start;

  @media (max-width: 900px) {
    grid-template-columns: 1fr;
    gap: 24px;
  }
}

.equipment__list {
  position: relative;
  display: flex;
  flex-direction: column;
  gap: 0;
  padding-left: 2px;

  &::before {
    content: '';
    position: absolute;
    top: 0;
    bottom: 0;
    left: 8px;
    width: 1px;
    background: rgba(13, 27, 42, 0.14);
  }

  @media (max-width: 900px) {
    flex-direction: row;
    overflow-x: auto;
    gap: 8px;
    padding: 0 0 8px;
    scrollbar-width: thin;

    &::before {
      display: none;
    }
  }
}

.equipment__list-item {
  position: relative;
  display: flex;
  align-items: center;
  gap: 14px;
  width: 100%;
  padding: 12px 8px 12px 0;
  border: none;
  background: transparent;
  text-align: left;
  cursor: pointer;
  color: rgba(13, 27, 42, 0.48);
  transition: color 0.2s ease;

  &:hover {
    color: rgba(13, 27, 42, 0.72);
  }

  &--active {
    color: var(--lenet-accent);

    .equipment__list-dot {
      background: var(--lenet-accent);
      border-color: var(--lenet-accent);
      box-shadow: 0 0 0 4px rgba(255, 183, 3, 0.22);
    }
  }

  @media (max-width: 900px) {
    width: auto;
    flex-shrink: 0;
    padding: 10px 14px;
    border-radius: 999px;
    background: rgba(13, 27, 42, 0.04);
    gap: 8px;

    &--active {
      background: rgba(255, 183, 3, 0.14);
    }
  }
}

.equipment__list-dot {
  position: relative;
  z-index: 1;
  width: 14px;
  height: 14px;
  flex-shrink: 0;
  border-radius: 50%;
  border: 2px solid rgba(13, 27, 42, 0.22);
  background: #fff;
  transition: background 0.2s ease, border-color 0.2s ease, box-shadow 0.2s ease;

  @media (max-width: 900px) {
    width: 8px;
    height: 8px;
    border-width: 0;
    background: currentColor;
  }
}

.equipment__list-name {
  font-size: 1rem;
  font-weight: 600;
  line-height: 1.35;
  white-space: nowrap;
}

.equipment__content {
  min-width: 0;
}

.equipment__media {
  position: relative;
  aspect-ratio: 16 / 10;
}

.equipment__media-frame {
  position: absolute;
  inset: 0;
  overflow: hidden;
  background: #fff;
}

.equipment__image {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  object-fit: contain;
  object-position: center;
  display: block;
  background: #fff;
}

.equipment__info {
  position: absolute;
  top: 12px;
  right: 12px;
  z-index: 3;
}

.equipment__info-btn {
  width: 32px;
  height: 32px;
  border: 1px solid rgba(13, 27, 42, 0.14);
  border-radius: 50%;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  background: rgba(255, 255, 255, 0.92);
  color: var(--lenet-body-text);
  font-family: Georgia, 'Times New Roman', serif;
  font-size: 0.95rem;
  font-weight: 700;
  font-style: italic;
  line-height: 1;
  cursor: pointer;
  box-shadow: 0 4px 14px rgba(13, 27, 42, 0.1);
  transition:
    background 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    color 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    border-color 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    box-shadow 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    transform 0.25s ease;

  &:hover,
  &:focus-visible {
    background: var(--lenet-accent);
    border-color: var(--lenet-accent);
    color: #1a1a1a;
    box-shadow: 0 6px 16px rgba(255, 183, 3, 0.35);
    outline: none;
  }

  &:active {
    transform: scale(0.96);
  }
}

.equipment__info-tip {
  position: absolute;
  top: calc(100% + 10px);
  right: 0;
  width: min(320px, calc(100vw - 48px));
  margin: 0;
  padding: 12px 14px;
  border-radius: 10px;
  border: 1px solid rgba(255, 255, 255, 0.12);
  background: #0d1b2a;
  color: #fff;
  font-size: 0.88rem;
  font-weight: 500;
  line-height: 1.5;
  box-shadow: 0 8px 20px rgba(13, 27, 42, 0.18);
  opacity: 0;
  visibility: hidden;
  transform: translateY(8px);
  pointer-events: none;
  transition:
    opacity 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    transform 0.4s cubic-bezier(0.22, 1, 0.36, 1),
    visibility 0s linear 0.4s;

  &::before {
    content: '';
    position: absolute;
    top: -5px;
    right: 12px;
    width: 10px;
    height: 10px;
    background: #0d1b2a;
    border-left: 1px solid rgba(255, 255, 255, 0.12);
    border-top: 1px solid rgba(255, 255, 255, 0.12);
    transform: rotate(45deg);
  }

  @media (max-width: 900px) {
    box-shadow: 0 4px 12px rgba(13, 27, 42, 0.12);
  }
}

.equipment__info:hover .equipment__info-tip,
.equipment__info:focus-within .equipment__info-tip,
.equipment__info--open .equipment__info-tip {
  opacity: 1;
  visibility: visible;
  transform: translateY(0);
  pointer-events: auto;
  transition-delay: 0s, 0s, 0s;
}

.equipment-crossfade-enter-active,
.equipment-crossfade-leave-active {
  transition: opacity 0.45s ease;
}

.equipment-crossfade-leave-active {
  z-index: 1;
}

.equipment-crossfade-enter-active {
  z-index: 2;
}

.equipment-crossfade-enter-from,
.equipment-crossfade-leave-to {
  opacity: 0;
}
</style>
