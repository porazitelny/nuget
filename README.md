# ООО СтройМатериалы

Десктопное приложение C# Windows Forms (.NET Framework 4.7.2) + SQL Server LocalDB.

## Технологии

- IDE: Visual Studio 2022
- Тип проекта: Windows Forms App (.NET Framework 4.7.2)
- БД: Microsoft SQL Server LocalDB (`(localdb)\MSSQLLocalDB`)
- Язык: C#, без NuGet-пакетов

## Структура проекта

```
StroiMaterialy/
├── StroiMaterialy.sln              ← открыть двойным кликом в VS 2022
├── database.sql                    ← скрипт создания и наполнения БД
├── flowchart_gost_clean_svg.svg    ← блок-схема алгоритма (ГОСТ 19.701-90)
├── flowchart_gost_stroimaterialy.svg ← ER-диаграмма БД
└── StroiMaterialy/
    ├── StroiMaterialy.csproj
    ├── Program.cs
    ├── DatabaseHelper.cs
    ├── LoginForm.cs / .Designer.cs / .resx
    └── ProductListForm.cs / .Designer.cs / .resx
```

## Как запустить

### Шаг 1 — База данных

1. Открыть **SSMS** (SQL Server Management Studio)
2. Подключиться к серверу: `(localdb)\MSSQLLocalDB`
3. Открыть файл `database.sql` (File → Open → File...)
4. Нажать **F5** — скрипт создаст БД `StroiMaterialy` и наполнит её данными

### Шаг 2 — Приложение

1. Двойной клик на **`StroiMaterialy.sln`** — откроется Visual Studio 2022
2. Нажать **F5** (или кнопку «Пуск»)

## Логины для входа

| Роль | Логин | Пароль | ФИО |
|---|---|---|---|
| Администратор | `94d5ous@gmail.com` | `uzWC67` | Ворсин Петр Евгеньевич |
| Менеджер | `1diph5e@tutanota.com` | `8ntwUp` | Степанов Михаил Артёмович |
| Клиент | `5d4zbu@tutanota.com` | `rwVDh9` | Михайлюк Анна Вячеславовна |

Также доступен вход **«Войти как гость»** — без авторизации.

## Описание форм

### LoginForm — форма авторизации
- Поля: логин, пароль
- Кнопка «Войти» — проверяет логин/пароль в таблице `Users`
- Кнопка «Войти как гость» — вход без авторизации
- При неверных данных — сообщение об ошибке (красный текст)

### ProductListForm — список товаров
- Отображает товары из БД (таблица `Products` с JOIN по справочникам)
- Столбцы: Артикул, Наименование, Категория, Производитель, Поставщик, Цена, Единица, Кол-во, Скидка
- Имя пользователя в правом верхнем углу
- Кнопка «Выход» — возврат к форме входа

## Структура БД (3НФ)

| Таблица | Назначение |
|---|---|
| `Products` | Товары (центральная таблица) |
| `Categories` | Категории товаров |
| `Manufacturers` | Производители |
| `Suppliers` | Поставщики |
| `Units` | Единицы измерения |
| `Users` | Пользователи системы |
| `Orders` | Заказы |
