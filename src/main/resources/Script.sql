--  Таблица пользователей

CREATE TABLE users (
                       id SERIAL PRIMARY KEY,
                       name VARCHAR(100) NOT NULL,
                       email VARCHAR(100) UNIQUE NOT NULL,
                       password VARCHAR(255) NOT NULL,
                       balance NUMERIC(12,2) DEFAULT 0,
                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Таблица групп

CREATE TABLE groups (
                        id SERIAL PRIMARY KEY,
                        name VARCHAR(100) NOT NULL,
                        description TEXT,
                        created_by INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Таблица участников групп

CREATE TABLE group_members (
                               id SERIAL PRIMARY KEY,
                               user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                               group_id INT NOT NULL REFERENCES groups(id) ON DELETE CASCADE,
                               role VARCHAR(50) DEFAULT 'member',
                               joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                               UNIQUE (user_id, group_id)
);

--  Таблица целей

CREATE TABLE goals (
                       id SERIAL PRIMARY KEY,
                       group_id INT NOT NULL REFERENCES groups(id) ON DELETE CASCADE,
                       name VARCHAR(100) NOT NULL,
                       target_amount NUMERIC(12,2) NOT NULL,
                       current_amount NUMERIC(12,2) DEFAULT 0,
                       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Корректировка: у пользователя без группы тоже может быть цель

ALTER TABLE goals ADD COLUMN user_id INT REFERENCES users(id) ON DELETE CASCADE;

--  Таблица взносов участников

CREATE TABLE contributions (
                               id SERIAL PRIMARY KEY,
                               goal_id INT NOT NULL REFERENCES goals(id) ON DELETE CASCADE,
                               user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                               amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
                               contributed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Таблица расходов / доходов

CREATE TABLE expenses (
                          id SERIAL PRIMARY KEY,
                          user_id INT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
                          type VARCHAR(10) NOT NULL CHECK (type IN ('INCOME', 'EXPENSE')),
                          category VARCHAR(100),
                          amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
                          description TEXT,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--  Триггер: обновление суммы цели при добавлении нового взноса


CREATE OR REPLACE FUNCTION update_goal_progress()
    RETURNS TRIGGER AS $$
BEGIN
UPDATE goals
SET current_amount = current_amount + NEW.amount
WHERE id = NEW.goal_id;
RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_goal_progress
    AFTER INSERT ON contributions
    FOR EACH ROW
    EXECUTE FUNCTION update_goal_progress();

--  Тестовые данные

-- Пользователи
INSERT INTO users (name, email, password, balance)
VALUES
    ('Alice', 'alice@mail.com', '123', 1200.00),
    ('Bob', 'bob@mail.com', '123', 800.00),
    ('Charlie', 'charlie@mail.com', '123', 500.00);

-- Группы
INSERT INTO groups (name, description, created_by)
VALUES
    ('Friends Fund', 'Общие расходы компании друзей', 1),
    ('Trip Fund', 'Сбор денег на поездку', 1);

-- Участники групп
INSERT INTO group_members (user_id, group_id, role)
VALUES
    (1, 1, 'creator'),
    (2, 1, 'member'),
    (3, 1, 'member'),
    (1, 2, 'creator'),
    (2, 2, 'member');

-- Цели
INSERT INTO goals (group_id, name, target_amount, current_amount)
VALUES
    (1, 'Новый проектор', 10000, 2500),
    (2, 'Поездка в горы', 5000, 1200);

-- Взносы участников
INSERT INTO contributions (goal_id, user_id, amount)
VALUES
    (1, 1, 1000),
    (1, 2, 1500),
    (2, 2, 1200);

-- Расходы и доходы пользователей
INSERT INTO expenses (user_id, type, category, amount, description)
VALUES
    (1, 'EXPENSE', 'Food', 500.00, 'Pizza for team'),
    (2, 'EXPENSE', 'Transport', 200.00, 'Taxi to meeting'),
    (3, 'EXPENSE', 'Equipment', 150.00, 'Tent for trip'),
    (1, 'INCOME', 'Salary', 2000.00, 'October salary'),
    (2, 'INCOME', 'Freelance', 1000.00, 'Design project');
