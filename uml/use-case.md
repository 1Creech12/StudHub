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
  usecase "Войти по логину и паролю" as UC5
  usecase "Сменить временный пароль" as UC15
  usecase "Опубликовать проект" as UC6
  usecase "Редактировать свой проект" as UC7
  usecase "Оставить отзыв" as UC8
  usecase "Написать комментарий" as UC9
  usecase "Поставить бейдж «проверено»" as UC10
  usecase "Скрыть отзыв или комментарий" as UC11
  usecase "Удалить проект" as UC12
  usecase "Сменить роль пользователя" as UC13
  usecase "Создать аккаунт и выдать логин/пароль" as UC14
  usecase "Сбросить пароль" as UC16
  usecase "Заблокировать аккаунт" as UC17
}

Guest --> UC1
Guest --> UC2
Guest --> UC3
Guest --> UC5

Student --> UC1
Student --> UC2
Student --> UC3
Student --> UC5
Student --> UC15
Student --> UC6
Student --> UC7
Student --> UC8
Student --> UC9

Teacher --> UC1
Teacher --> UC3
Teacher --> UC5
Teacher --> UC15
Teacher --> UC6
Teacher --> UC7
Teacher --> UC8
Teacher --> UC9
Teacher --> UC10

Admin --> UC1
Admin --> UC3
Admin --> UC5
Admin --> UC6
Admin --> UC7
Admin --> UC8
Admin --> UC9
Admin --> UC11
Admin --> UC12
Admin --> UC13
Admin --> UC14
Admin --> UC16
Admin --> UC17

UC8 .> UC5 : <<include>>
UC6 .> UC5 : <<include>>
UC7 .> UC5 : <<include>>
UC9 .> UC5 : <<include>>
UC15 .> UC5 : <<include>>
UC6 .> UC15 : <<include>>
UC14 .> UC5 : <<include>>
UC16 .> UC5 : <<include>>
UC17 .> UC5 : <<include>>
@enduml
```

## Правила

- регистрации нет: аккаунт создаёт только администратор (отклонение от ФТ-1, см. `docs/requirements-deviations.md`);
- роль назначает и меняет только администратор;
- при первом входе пользователь обязан сменить выданный пароль;
- один отзыв на проект от одного пользователя;
- свой проект оценивать нельзя;
- отзыв сохраняется только при заполнении всех пяти критериев;
- скрытый отзыв не участвует в рейтинге.
