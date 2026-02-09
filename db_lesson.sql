--Q1
CREATE TABLE departments(
department_id INT unsigned PRIMARY KEY NOT NULL auto_increment,
name VARCHAR(20) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

--Q2
ALTER TABLE people ADD department_id INT unsigned AFTER email;

--Q3
INSERT INTO departments(name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people(name, email, department_id, age, gender)
VALUES
('田中太郎', 'taro@gizumo.jp', 1, 25, 1),
('佐藤花子', 'hanako@gizumo.jp', 1, 28, 2),
('鈴木健太', 'kenta@gizumo.jp', 1, 31, 1),
('高橋美咲', 'misaki@gizumo.jp', 2, 22, 2),
('伊藤大輔', 'daisuke@gizumo.jp', 2, 35, 1),
('山本彩', 'aya@gizumo.jp', 2, 29, 2),
('中村直樹', 'naoki@gmail.jp', 2, 41, 1),
('小林真由', 'mayu@gizumo.jp', 3, 26, 2),
('加藤翔太', 'syota@gizumo.jp', 4, 33, 1),
('渡辺優子', 'yuko@gizumo.jp', 5, 38, 2);

INSERT INTO reports(person_id, content)
VALUES
(7, 'これは１件目の日報です。'),
(8, 'これは２件目の日報です。'),
(9, 'これは３件目の日報です。'),
(10, 'これは４件目の日報です。'),
(11, 'これは５件目の日報です。'),
(12, 'これは６件目の日報です。'),
(13, 'これは７件目の日報です。'),
(14, 'これは８件目の日報です。'),
(15, 'これは９件目の日報です。'),
(16, 'これは１０件目の日報です。');

--Q4
UPDATE people SET department_id = 3 WHERE person_id = 1;

UPDATE people SET department_id = 4 WHERE person_id = 2;

UPDATE people SET department_id = 5 WHERE person_id = 3;

UPDATE people SET department_id = 3 WHERE person_id = 4;

UPDATE people SET department_id = 4 WHERE person_id = 6;

--Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

--Q6
--peopleテーブルの、部署IDカラムの値が1（＝今回の場合、営業）のレコードの、
--名前とメールアドレスと年齢を、作成日時の古い順に表示。