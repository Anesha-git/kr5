# ShopProject — учебный интернет-магазин на React

Тот же сайт, что и в HTML/CSS-версии, но на **React 18 + React Router 6 + Vite**.
Стили (`src/styles/`) и картинки (`public/images/`) остались без изменений.

## Запуск

```bash
npm install
npm run dev      # режим разработки, http://localhost:5173
npm run build    # сборка в папку dist/
npm run preview  # просмотр собранной версии
```

Для GitHub Pages в `vite.config.js` укажите `base: '/имя-репозитория/'`
(для прямых переходов по адресам понадобится копия `index.html` как `404.html`).

## Что во что превратилось

| Было (JS)                | Стало (React)                                                        |
| ------------------------ | -------------------------------------------------------------------- |
| `js/favorites.js`        | `context/FavoritesContext.jsx`, `components/FavoriteButton.jsx`, `pages/Favorites.jsx` |
| `js/calculator.js`       | `utils/order.js` (чистая функция `calculateOrder`) + `pages/Order.jsx` |
| `js/theme.js`            | `context/ThemeContext.jsx`, `components/ThemeToggle.jsx` + inline-скрипт в `index.html` |
| `js/catalog.js`          | `pages/Catalog.jsx` (состояние фильтров + `filterProducts`)          |
| `js/data.js`             | `data/catalog.js` (товары и `formatPrice`, `calculateDiscount`, `findCatalogProduct`) |
| `js/main.js`             | `components/OrderDialog.jsx` (модальное окно на главной)             |
| `js/top.js`              | `components/BackToTop.jsx`                                           |
| `product-1…9.html`       | один шаблон `pages/Product.jsx` + данные `data/productDetails.json`  |

## Страницы

`/` · `/catalog` · `/category/popular` · `/product/:id` · `/order` (`?product=product-3` выбирает товар заранее) · `/favorites` · `/delivery` · `/feedback` · `/about` · `/contacts`

## Доработки

1. **SEO.** Хук `usePageTitle(title, description)` на каждой странице ставит свой `<meta name="description">`
   и `og:title` / `og:description`. В `index.html` добавлены `keywords`, `robots`, `author`, `og:locale`.
   Иконкам, ссылкам «Подробнее»/«Заказать», футеру и соцсетям добавлены `aria-label`. `sitemap.xml` обновлён под адреса React-версии.
2. **Мобильный футер** (до 767px): блоки-карточки, разделы сеткой 2×3, контакты строками «подпись — значение»,
   соцсети двумя кнопками, отступ снизу под кнопку чата.
3. **Go.** Функция `calculateOrder` (`src/utils/order.js`) переписана на Go: `go-api/order/order.go` → `order.Calculate`.
   Тесты: `cd go-api && go test ./...`. HTTP-сервер: `go run .` → `POST http://localhost:8080/api/order/calculate`.
4. **Новые фичи на React:**
   - живой поиск по каталогу — `components/CatalogSearch.jsx` (по названию и описанию, «ё» = «е», Esc очищает);
   - «Вы недавно смотрели» — `hooks/useRecentlyViewed.js` + `components/RecentlyViewed.jsx` (на главной и на странице товара);
   - всплывающие уведомления — `context/ToastContext.jsx` (при добавлении/удалении из избранного, со ссылкой «Открыть»).
5. **Шапка:** у кнопки темы и у «Избранного» остались только значки (подписи — в `aria-label` и `title`).

## Автор

ФИО: Чумак Артём Евгеньевич  
Группа: ЭФБО-09-25
