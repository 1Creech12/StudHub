# Use Case

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "Гость" as Guest
actor "Студент" as Student
actor "Преподаватель" as Teacher
actor "Администратор" as Admin

rectangle StudHub {
  usecase "Просмотреть витрину" as UC1
  usecase "Искать и фильтровать проекты" as UC2
  usecase "Открыть карточку проекта" as UC3
  usecase "Зарегистрироваться" as UC4
  usecase "Войти" as UC5
  usecase "Опубликовать проект" as UC6
  usecase "Редактировать свой проект" as UC7
  usecase "Оставить отзыв" as UC8
  usecase "Написать комментарий" as UC9
  usecase "Поставить бейдж «проверено»" as UC10
  usecase "Скрыть отзыв или комментарий" as UC11
  usecase "Удалить проект" as UC12
  usecase "Сменить роль пользователя" as UC13
  usecase "Создать аккаунт пользователя\n(расширение сверх ТЗ)" as UC14
}

Guest --> UC1
Guest --> UC2
Guest --> UC3
Guest --> UC4
Guest --> UC5

Student --> UC1
Student --> UC2
Student --> UC3
Student --> UC6
Student --> UC7
Student --> UC8
Student --> UC9

Teacher --> UC1
Teacher --> UC3
Teacher --> UC6
Teacher --> UC7
Teacher --> UC8
Teacher --> UC9
Teacher --> UC10

Admin --> UC1
Admin --> UC3
Admin --> UC6
Admin --> UC7
Admin --> UC8
Admin --> UC9
Admin --> UC11
Admin --> UC12
Admin --> UC13
Admin --> UC14

UC8 .> UC5 : <<include>>
UC6 .> UC5 : <<include>>
UC7 .> UC5 : <<include>>
UC9 .> UC5 : <<include>>
@enduml
```

## Правила

- один отзыв на проект от одного пользователя;
- свой проект оценивать нельзя;
- отзыв сохраняется только при заполнении всех пяти критериев;
- скрытый отзыв не участвует в рейтинге.
