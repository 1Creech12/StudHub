# Class Diagram

```plantuml
@startuml
skinparam classAttributeIconSize 0

enum UserRole {
  Student
  Teacher
  Admin
}

enum ReviewCriterion {
  TaskAndRelevance
  TechnicalImplementation
  InterfaceAndUsability
  PerformanceAndDemo
  DocumentationAndPresentation
}

class User {
  +int Id
  +string Login
  +string PasswordHash
  +string Name
  +UserRole Role
  +string? AvatarUrl
  +string? Bio
  +DateTime CreatedAt
  +bool IsBlocked
  +bool MustChangePassword
}

class Project {
  +int Id
  +string Title
  +string Slug
  +string ShortDescription
  +string FullDescription
  +byte[]? CoverImage
  +bool IsVerified
  +bool IsDeleted
  +double Rating
  +int ReviewsCount
  +DateTime CreatedAt
  +DateTime UpdatedAt
}

class Review {
  +int Id
  +int TaskAndRelevanceScore
  +int TechnicalImplementationScore
  +int InterfaceAndUsabilityScore
  +int PerformanceAndDemoScore
  +int DocumentationAndPresentationScore
  +string Text
  +bool IsHidden
  +DateTime CreatedAt
  +DateTime UpdatedAt
  +double OverallScore
  +int ScoreBy(ReviewCriterion)
}

class Comment {
  +int Id
  +string Text
  +bool IsHidden
  +DateTime CreatedAt
}

class Tag {
  +int Id
  +string Name
  +string Slug
}

class ProjectTag {
  +int ProjectId
  +int TagId
}

class ProjectLink {
  +int Id
  +string Title
  +string Url
}

class RatingCalculator {
  +{static} double ReviewAverage(IEnumerable<int>)
  +{static} double ProjectRating(IEnumerable<Review>)
  +{static} IReadOnlyDictionary CriterionAverages(IEnumerable<Review>)
  +{static} IReadOnlyDictionary Distribution(IEnumerable<Review>)
}

User "1" -- "*" Project : автор
User "1" -- "*" Review : автор
User "1" -- "*" Comment : автор
Project "1" -- "*" Review
Project "1" -- "*" Comment
Project "1" -- "*" ProjectLink
Project "1" -- "*" ProjectTag
Tag "1" -- "*" ProjectTag
Project .. RatingCalculator
Review .. RatingCalculator
User --> UserRole
Review --> ReviewCriterion
@enduml
```
