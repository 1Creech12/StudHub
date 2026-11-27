# Component Diagram

```plantuml
@startuml
skinparam componentStyle rectangle

package "StudHub.App (Avalonia 11)" {
  [Views\nXAML] as Views
  [ViewModels\nCommunityToolkit.Mvvm] as ViewModels
  [Services\nSessionService, DatabaseService] as AppServices
  Views --> ViewModels
  ViewModels --> AppServices
}

package "StudHub.Domain" {
  [Entities] as Entities
  [RatingCalculator] as Rating
  [ValidationRules] as Rules
  [SlugGenerator] as Slug
  Entities <-- Rating
}

package "StudHub.Data" {
  [AppDbContext] as DbContext
  [Configurations] as Configs
  [PasswordHasher] as Hasher
  [AccountService] as Accounts
  [Migrations] as Migrations
  DbContext --> Configs
  Accounts --> DbContext
  Accounts --> Hasher
}

database "MySQL 8.0" as MySQL

AppServices --> Entities
AppServices --> DbContext
ViewModels --> Entities
DbContext --> Entities
DbContext --> MySQL : EF Core / 3306
@enduml
```

## Поток данных

1. View (XAML) вызывает команду ViewModel.
2. ViewModel обращается к сервису приложения.
3. Сервис создаёт `AppDbContext` и выполняет запрос.
4. EF Core транслирует LINQ в SQL и обращается к MySQL.
5. Результат возвращается в ViewModel и отображается в View.
