| Column Name      | Data Type     | Constraints                     |
|-------------------|--------------|---------------------------------|
| `student_id`      | INTEGER      | PRIMARY KEY                     |
| `first_name`      | TEXT         | NOT NULL                        |
| `last_name`       | TEXT         | NOT NULL                        |
| `email`           | TEXT         | NOT NULL, UNIQUE                |
| `enrollment_date` | DATE         | NOT NULL                        |