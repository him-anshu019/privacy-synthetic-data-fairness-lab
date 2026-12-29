# Data Dictionary

| Column         | Meaning                                         |
| -------------- | ----------------------------------------------- |
| age            | Age in years                                    |
| workclass      | Type of employer                                |
| education_num  | Education level as a number (higher means more) |
| marital_status | Marital status                                  |
| occupation     | Type of job                                     |
| relationship   | Role in the household                           |
| race           | Race category                                   |
| sex            | Female or Male                                  |
| capital_gain   | Investment gains                                |
| capital_loss   | Investment losses                               |
| hours_per_week | Hours worked per week                           |
| native_country | Country of origin                               |
| income         | <=50K or >50K (value to predict)                |

Source: UCI Adult dataset (1994 US Census).
Column names taken from adult.names.

## Cleaning steps
- Removed exact duplicate rows from train
- Replaced missing values with "Unknown"
- Removed the period from test income labels
- Dropped education and fnlwgt