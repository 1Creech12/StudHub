using StudHub.Domain.Models;

namespace StudHub.App.ViewModels;

/// <summary>Демо-карточка вместе с флагом «Новое».</summary>
internal sealed record DemoProject(ProjectCard Card, bool IsNew);

/// <summary>
/// Данные для показа интерфейса, пока база недоступна. Набор специально
/// включает пустые поля: без тегов, без оценки, без аватара — чтобы были
/// видны все фолбэки из макета.
/// </summary>
internal static class DemoProjects
{
    public static IReadOnlyList<DemoProject> Create() => new List<DemoProject>
    {
        new(
            new ProjectCard
            {
                Id = 1,
                Title = "Avalonia-клиент для расписания",
                ShortDescription = "Десктопное приложение с офлайн-режимом, синхронизацией и тёмной темой.",
                Tags = ["Десктоп", "C#", "Учебный"],
                Rating = 4.8,
                ReviewsCount = 24,
                AuthorName = "Аня Ковалёва",
                IsVerified = true
            },
            false),

        new(
            new ProjectCard
            {
                Id = 2,
                Title = "Telegram-бот для столовой",
                ShortDescription = "Показывает меню на день, принимает заказы и собирает статистику.",
                Tags = ["Python", "Бот"],
                Rating = 4.5,
                ReviewsCount = 18,
                AuthorName = "Максим Соколов"
            },
            false),

        new(
            new ProjectCard
            {
                Id = 3,
                Title = "Визуализация данных вуза",
                ShortDescription = "Дашборд с интерактивными графиками по успеваемости и нагрузке.",
                Rating = 4.2,
                ReviewsCount = 11,
                AuthorName = "Лиза Петрова"
            },
            false),

        new(
            new ProjectCard
            {
                Id = 4,
                Title = "Помощник для дедлайнов",
                ShortDescription = "Мобильное приложение с напоминаниями и синхронизацией с календарём.",
                Tags = ["Mobile", "UX"],
                Rating = 4.9,
                ReviewsCount = 31,
                AuthorName = "Иван Смирнов",
                IsVerified = true
            },
            true),

        new(
            new ProjectCard
            {
                Id = 5,
                Title = "Генератор учебных карточек",
                ShortDescription = "ML-модель, которая делает карточки для повторения из конспекта.",
                Tags = ["ML", "Python"],
                Rating = 0,
                ReviewsCount = 0,
                AuthorName = "Лиза Петрова"
            },
            false),

        new(
            new ProjectCard
            {
                Id = 6,
                Title = "Игра «Код-квиз»",
                ShortDescription = "Браузерная игра на знание языков программирования и алгоритмов.",
                Tags = ["Game", "JS"],
                Rating = 4.6,
                ReviewsCount = 15,
                AuthorName = "Максим Соколов"
            },
            false),

        new(
            new ProjectCard
            {
                Id = 7,
                Title = "Сервис распознавания конспектов",
                ShortDescription = "Загружает фото лекции и собирает из него структурированный текст.",
                Rating = 0,
                ReviewsCount = 0,
                AuthorName = "Дарья Волкова",
                AuthorAvatarUrl = "avares://StudHub.App/Assets/icons/studhub-mark.png"
            },
            true),

        new(
            new ProjectCard
            {
                Id = 8,
                Title = "Курсовой по базам данных",
                ShortDescription = "Нормализация схемы, индексы и сравнение планов запросов на MySQL.",
                Tags = ["SQL", "MySQL"],
                Rating = 3.4,
                ReviewsCount = 4,
                AuthorName = "Пётр Зайцев"
            },
            true)
    };
}
