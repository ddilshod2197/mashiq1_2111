/* 1. Toshkentda yashovchi barcha foydalanuvchilar: ism, familiya, email */
SELECT first_name, last_name, email
FROM foydalanuvchilar
WHERE city = 'Toshkent';


/* 2. 2024 martidan keyin ro‘yxatdan o‘tgan va so‘nggi kirishi noyabr bo‘lganlar */
SELECT *
FROM foydalanuvchilar
WHERE registration_date > '2024-03-01'
  AND MONTH(last_login) = 11
  AND YEAR(last_login) = 2024;


/* 3. Har bir viloyatda foydalanuvchilar soni (kamayish tartibida) */
SELECT region, COUNT(*) AS user_count
FROM foydalanuvchilar
GROUP BY region
ORDER BY user_count DESC;


/* 4. Emaili gmail.com bilan tugaydigan va statusi active bo‘lgan foydalanuvchilar soni */
SELECT COUNT(*) AS active_gmail_users
FROM foydalanuvchilar
WHERE email LIKE '%@gmail.com'
  AND status = 'active';


/* 5. Eng so‘nggi ro‘yxatdan o‘tgan 5 ta foydalanuvchi (to‘liq ma'lumotlari) */
SELECT *
FROM foydalanuvchilar
ORDER BY registration_date DESC
LIMIT 5;


/* 6. 2024 yil iyulidan oldin ro‘yxatdan o‘tgan foydalanuvchilar */
SELECT *
FROM foydalanuvchilar
WHERE registration_date < '2024-07-01';
