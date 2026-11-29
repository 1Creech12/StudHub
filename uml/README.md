# uml — диаграммы

Диаграммы в формате [PlantUML](https://plantuml.com/): текст в Markdown, картинка генерируется.

| Файл | Что показывает |
|---|---|
| [use-case.md](use-case.md) | акторы и варианты использования по ролям |
| [class.md](class.md) | сущности, связи, `RatingCalculator` |
| [component.md](component.md) | слои, зависимости, поток данных до MySQL |

## Как посмотреть

**VS Code:** расширение `jebbs.plantuml`, открыть `.md` и нажать `Alt+D`.

**IntelliJ IDEA / Rider:** плагин PlantUML Integration.

**Онлайн:** скопировать блок между ```plantuml и ``` в <https://www.plantuml.com/plantuml>.

**CLI:**

```bash
java -jar plantuml.jar uml/*.md
```

## Правила

- Одна диаграмма — один файл.
- Диаграмма должна совпадать с кодом: поменяли сущность — обновили `class.md`.
- Названия на русском, имена классов и полей — как в коде.
- Для отчёта экспортируем в PNG/SVG в `docs/` или прикладываем к выступлению.
