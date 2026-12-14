/*  Quiz content fix + new listening / reading content.  Safe to run more than once.
    Run in SSMS on GlottieDB, or:  sqlcmd -I -E -C -S <server> -d GlottieDB -f 65001 -i quiz_content_fix.sql
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;

-- Snapshot of the tables as they were, taken only on the first run
IF OBJECT_ID('Questions_bak_20261214') IS NULL SELECT * INTO Questions_bak_20261214 FROM Questions;
IF OBJECT_ID('QuestionOptions_bak_20261214') IS NULL SELECT * INTO QuestionOptions_bak_20261214 FROM QuestionOptions;

BEGIN TRANSACTION;
DECLARE @id INT;

-- 1. Hebrew text and punctuation that were imported with the wrong encoding
UPDATE Questions SET QuestionText = N'אני מתכננת את המשימות שלי מראש כדי לחסוך זמן' WHERE QuestionId = 23;
UPDATE Questions SET QuestionText = N'אנחנו בודקים את המערכת לפני הפרסום.' WHERE QuestionId = 38;
UPDATE Questions SET QuestionText = N'אנחנו צריכים לשפר את תהליך הבדיקה' WHERE QuestionId = 56;
UPDATE Questions SET QuestionText = N'הפרויקט בוצע בהצלחה בזמן.' WHERE QuestionId = 72;
UPDATE Questions SET QuestionText = N'אנחנו צריכים לבדוק את הקוד לפני הפריסה.' WHERE QuestionId = 87;
UPDATE Questions SET QuestionText = N'לא יכולתי שלא לצחוק.' WHERE QuestionId = 97;
UPDATE Questions SET QuestionText = N'אני צריך עזרה עם שיעורי הבית שלי.' WHERE QuestionId = 98;
UPDATE Questions SET QuestionText = N'אני לא חושב שזה רעיון טוב.' WHERE QuestionId = 99;
UPDATE Questions SET QuestionText = N'אני מחכה כבר שעה.' WHERE QuestionId = 100;
UPDATE Questions SET QuestionText = N'אני אוהב אנגלית' WHERE QuestionId = 101;
UPDATE Questions SET QuestionText = N'אלמלא התערבותו המהירה, המצב היה מחמיר.' WHERE QuestionId = 102;
UPDATE Questions SET QuestionText = N'איך מתרגמים: ''אני מחכה לאוטובוס''?' WHERE QuestionId = 103;
UPDATE Questions SET QuestionText = N'איך אומרים ''סליחה'' באנגלית?' WHERE QuestionId = 104;
UPDATE Questions SET QuestionText = N'איך אומרים ''בוקר טוב'' באנגלית?' WHERE QuestionId = 105;
UPDATE Questions SET QuestionText = N'איפה אתה גר?' WHERE QuestionId = 106;
UPDATE Questions SET QuestionText = N'האם תוכל להסביר לי את זה שוב?' WHERE QuestionId = 107;
UPDATE Questions SET QuestionText = N'ההשלכות של ההחלטה הזו הן מרחיקות לכת.' WHERE QuestionId = 108;
UPDATE Questions SET QuestionText = N'הוא מצטער על מה שהוא אמר.' WHERE QuestionId = 109;
UPDATE Questions SET QuestionText = N'הוא הכחיש שגנב את הכסף.' WHERE QuestionId = 110;
UPDATE Questions SET QuestionText = N'הוא התעלם מהאזהרות שלי לחלוטין.' WHERE QuestionId = 111;
UPDATE Questions SET QuestionText = N'הוא עובד בחברה הזאת כבר חמש שנים.' WHERE QuestionId = 112;
UPDATE Questions SET QuestionText = N'הפרויקט נחל הצלחה כבירה.' WHERE QuestionId = 113;
UPDATE Questions SET QuestionText = N'היא לא מרגישה טוב היום.' WHERE QuestionId = 114;
UPDATE Questions SET QuestionText = N'ככל שתלמד יותר, כך תדע יותר.' WHERE QuestionId = 115;
UPDATE Questions SET QuestionText = N'איך אומרים ''חלון'' באנגלית?' WHERE QuestionId = 265;
UPDATE Questions SET QuestionText = N'איך אומרים ''לחם'' באנגלית?' WHERE QuestionId = 272;
UPDATE Questions SET QuestionText = N'איך אומרים ''לרוץ'' באנגלית?' WHERE QuestionId = 280;
UPDATE Questions SET QuestionText = N'איך אומרים ''ספרייה'' באנגלית?' WHERE QuestionId = 306;
UPDATE Questions SET QuestionText = N'איך אומרים ''מטבח'' באנגלית?' WHERE QuestionId = 307;
UPDATE Questions SET QuestionText = N'תרגם: סלח לי.' WHERE QuestionId = 308;
UPDATE Questions SET QuestionText = N'תרגם: אני מצטער.' WHERE QuestionId = 309;
UPDATE Questions SET QuestionText = N'תרגם: הלכתי הביתה.' WHERE QuestionId = 310;
UPDATE Questions SET QuestionText = N'אם יהיה לי זמן, אני אבוא לבקר אותך.' WHERE QuestionId = 368;
UPDATE Questions SET QuestionText = N'אני לא רגיל לישון מאוחר.' WHERE QuestionId = 369;
UPDATE Questions SET QuestionText = N'אני לא חושב שהוא יגיע בזמן.' WHERE QuestionId = 370;
UPDATE Questions SET QuestionText = N'אני מקווה שתהיה לך נסיעה טובה.' WHERE QuestionId = 371;
UPDATE Questions SET QuestionText = N'למרות הגשם, יצאנו לטיול.' WHERE QuestionId = 372;
UPDATE Questions SET QuestionText = N'זה כדאי לבקר בירושלים.' WHERE QuestionId = 373;
UPDATE Questions SET QuestionText = N'זהו המקום היפה ביותר שראיתי אי פעם.' WHERE QuestionId = 374;
UPDATE Questions SET QuestionText = N'אתה יכול להגיד לי איפה תחנת הרכבת הקרובה ביותר?' WHERE QuestionId = 375;
UPDATE Questions SET QuestionText = N'אף אחד לא ידע את התשובה לשאלה.' WHERE QuestionId = 376;
UPDATE Questions SET QuestionText = N'איך אומרים ''סביבה'' באנגלית?' WHERE QuestionId = 377;
UPDATE Questions SET QuestionText = N'איך אומרים ''זה תלוי'' באנגלית?' WHERE QuestionId = 378;
UPDATE Questions SET QuestionText = N'איך אומרים ''הזדמנות'' באנגלית?' WHERE QuestionId = 379;
UPDATE Questions SET QuestionText = N'הסרט היה הרבה יותר מעניין ממה שחשבתי.' WHERE QuestionId = 380;
UPDATE Questions SET QuestionText = N'האם אתה יכול להשאיל לי את הספר שלך?' WHERE QuestionId = 381;
UPDATE Questions SET QuestionText = N'האם אתה יודע איך להשתמש במכשיר הזה?' WHERE QuestionId = 382;
UPDATE Questions SET QuestionText = N'האם פעם היית באנגליה?' WHERE QuestionId = 383;
UPDATE Questions SET QuestionText = N'הלוואי שהיה לי יותר כסף.' WHERE QuestionId = 384;
UPDATE Questions SET QuestionText = N'הוא החליט להפסיק לעשן בשנה שעברה.' WHERE QuestionId = 385;
UPDATE Questions SET QuestionText = N'הוא עובד כאן מאז שנת אלפיים.' WHERE QuestionId = 386;
UPDATE Questions SET QuestionText = N'היה לי קשה להבין את המבטא שלו.' WHERE QuestionId = 387;
UPDATE Questions SET QuestionText = N'תרגם: אני מחכה כבר שעה.' WHERE QuestionId = 388;
UPDATE Questions SET QuestionText = N'What does the speaker imply when they say ''It’s not quite what I expected''?' WHERE QuestionId = 994;

-- 2. Listening: the mp3 files never existed, so the text is spoken by the browser (AudioType 1 = TTS)
UPDATE q SET q.AudioType = 1, q.AudioSource = v.transcript
FROM Questions q
JOIN (VALUES
    (N'audio/l1/red.mp3', N'Red. The apple is red.'),
    (N'audio/l1/five.mp3', N'Five. I have five pencils.'),
    (N'audio/l1/pen.mp3', N'Can I use your pen, please?'),
    (N'audio/l1/dog.mp3', N'Listen. The dog is barking. Woof, woof!'),
    (N'audio/l1/running.mp3', N'Look at David. He is running very fast.'),
    (N'audio/l1/hello.mp3', N'Hello! It is nice to meet you.'),
    (N'audio/l1/letter_b.mp3', N'B. B, as in book.'),
    (N'audio/l1/mother.mp3', N'My mother makes the best soup. I love my mother.'),
    (N'audio/l1/pizza.mp3', N'We are eating pizza for lunch.'),
    (N'audio/l1/how_are_you.mp3', N'Good morning! How are you today?'),
    (N'audio/l1/monday.mp3', N'The test is on Monday.'),
    (N'audio/l1/coffee.mp3', N'Would you like a cup of coffee?'),
    (N'audio/l1/happy.mp3', N'I got a present today. I am so happy!'),
    (N'audio/l1/hat.mp3', N'He is wearing a new black hat.'),
    (N'audio/l1/school.mp3', N'The children are in the classroom. The teacher is at the board. School starts now.'),
    (N'audio/l1/bus.mp3', N'Hurry up! The bus is at the stop.'),
    (N'audio/l1/rainy.mp3', N'Take your umbrella. It is very rainy today.'),
    (N'audio/l1/hand.mp3', N'Please raise your hand.'),
    (N'audio/l1/i_have_a_cat.mp3', N'I have a cat.'),
    (N'audio/l1/sleep.mp3', N'It is very late. The baby needs to sleep.'),
    (N'audio/vocab/store.mp3', N'I am going to the grocery store. We need bread, milk and eggs.'),
    (N'audio/listening/lesson1.mp3', N'Before the exam, the student read every page of the book and went over all the notes twice.'),
    (N'audio/listening/lesson2.mp3', N'Good news. The new update has fixed several problems that users reported last week.'),
    (N'audio/listening/lesson3.mp3', N'Please note that the meeting will not take place today. It has been moved to Wednesday morning.'),
    (N'audio/listening/lesson4.mp3', N'We installed the update last night, and all the bugs we found are now gone.'),
    (N'audio/listening/lesson5.mp3', N'After two weeks of work, the new feature is finished, and it is working successfully.'),
    (N'audio/listening/l3_feelings.mp3', N'I have a big exam tomorrow and I can''t stop worrying about it. I hardly slept last night.'),
    (N'audio/listening/l3_question1.mp3', N'We are having a family dinner on Thursday. Would you like to join us?'),
    (N'audio/listening/l3_vacation.mp3', N'This summer we are planning to travel north, stay near the lake for a week, and go hiking with the children.'),
    (N'audio/listening/l3_keys.mp3', N'Have you seen my keys? I need to drive to work, and the car won''t open without them.'),
    (N'audio/listening/l3_meeting.mp3', N'Don''t be late. The meeting starts at half past nine, in the room on the second floor.'),
    (N'audio/l4/error_proc.mp3', N'Attention all employees. If you encounter a system error, please report it immediately through the internal portal.'),
    (N'audio/l4/tone_change.mp3', N'I am not sure these changes will work. Still, I suppose we should give them a chance and see what happens.'),
    (N'audio/l4/budget_debate.mp3', N'First speaker: I think we should spend more on marketing. Second speaker: I completely disagree. We already spend far too much on marketing.'),
    (N'audio/l4/concern.mp3', N'The idea is good, but what really worries me is that we have only three weeks and not enough people to finish it.'),
    (N'audio/l4/context.mp3', N'Welcome, everyone. Please collect your name badges at the desk. Our first speaker will begin in the main hall in ten minutes.'),
    (N'audio/l5/news.mp3', N'In today''s economic report: markets fell sharply. Analysts say the main cause was the political instability that followed the government''s collapse.'),
    (N'audio/l5/resp.mp3', N'I think we need to rethink the whole approach before it is too late.'),
    (N'audio/l5/debate.mp3', N'First speaker: The only solution is to hire more staff. Second speaker: No, that would make things worse. What we need is better planning.'),
    (N'audio/l5/conf.mp3', N'Well, I think, um, it might possibly work. But I really couldn''t say for sure.'),
    (N'audio/l5/feel.mp3', N'Thank goodness it is over. It turned out so much better than I had feared. I can finally breathe.'),
    (N'audio/l5/stats.mp3', N'In the last quarter we sold twelve thousand units, which is well above our target.'),
    (N'audio/l5/tf.mp3', N'Before you leave, remember this. You must submit the printed copy no later than five P M.'),
    (N'audio/l5/tone.mp3', N'That is an interesting proposal, but I have serious doubts that the numbers are realistic. I would need to see much more evidence.'),
    (N'audio/l5/summ.mp3', N'Small corrections are no longer enough. Our education system has to be rebuilt from the foundations.'),
    (N'audio/l5/inference.mp3', N'When I advised the central bank on interest rates, and later in my research on inflation, I saw this pattern again and again.'),
    (N'audio/l5/idiom.mp3', N'He says he finished the whole report in ten minutes, but I would take that with a pinch of salt.'),
    (N'audio/l5/nuance.mp3', N'So this is the new office. Well, it''s not quite what I expected. I had hoped for something better.'),
    (N'audio/l5/logic.mp3', N'Demand keeps growing, and our team cannot keep up with the current funds. There is only one sensible step: we need more money for this department.'),
    (N'audio/l5/main.mp3', N'Today we ask a difficult question. When a machine makes a decision, who is responsible? And what is it morally allowed to decide?'),
    (N'audio/l5/conflict.mp3', N'We all agree on the goal. What we cannot agree on is how to divide the money and the equipment between the two teams.'),
    (N'audio/l5/time.mp3', N'Attention passengers. Your flight has been rescheduled. The new departure time is quarter past seven.'),
    (N'audio/l5/final.mp3', N'We discussed it for hours, and in the end we decided to postpone the launch until next month.'),
    (N'audio/l5/context.mp3', N'Ladies and gentlemen, welcome to our formal annual dinner. Please take your seats at the tables, and the first course will be served.'),
    (N'audio/l5/vocab.mp3', N'From the top of the hill, the landscape was simply breathtaking.'),
    (N'audio/l5/stress.mp3', N'I never said that. I repeat: I never said that. Somebody else did.'),
    (N'audio/l6/sarcasm.mp3', N'Oh, wonderful. Another three hour meeting. That is exactly what I was hoping for.'),
    (N'audio/l6/bias.mp3', N'Once again, our outstanding local government has done a magnificent job. We are truly lucky to have such wise leaders.'),
    (N'audio/l6/accent.mp3', N'I was born and raised in Edinburgh, and although I have lived abroad for years, Scotland is still home.'),
    (N'audio/l6/setting.mp3', N'Order, please. The witness will now answer the question. Counsel, you may continue.'),
    (N'audio/l6/tone.mp3', N'It is with deep sorrow that we inform you of the passing of our beloved colleague. We will observe a moment of silence.'),
    (N'audio/l6/foolproof.mp3', N'This solution may help, but nothing is guaranteed. There are several ways in which it could still fail.'),
    (N'audio/l6/policy.mp3', N'This radical new policy is rushed and dangerous, and I cannot support it in its present form.'),
    (N'audio/l6/philosophy.mp3', N'Food and shelter keep us alive, but they are not the heart of who we are. The core of human existence is the search for meaning.'),
    (N'audio/l6/industry.mp3', N'Orders shrink every year and no new workers are joining. I am afraid this industry is on a road from which it cannot return.'),
    (N'audio/l6/hesitation.mp3', N'You want me to present it? Tomorrow? I, well, I suppose I could try. What if something goes wrong?'),
    (N'audio/l6/conflict.mp3', N'First speaker: This product will make us a fortune. Second speaker: Perhaps, but we would be misleading our customers, and that is simply wrong.'),
    (N'audio/l6/deadline.mp3', N'All applications must reach our office by the last Friday of the month. Late applications will not be considered.'),
    (N'audio/l6/flaw.mp3', N'The plan saves money this year, but nobody has asked what it will cost us to maintain it over the next ten years.'),
    (N'audio/l6/rebuttal.mp3', N'My colleague''s argument would be fine, except that the figures are eight years old and no longer describe reality.'),
    (N'audio/l6/colleague.mp3', N'Yes, he got the promotion. How nice for him. I only did most of his work for two years.'),
    (N'audio/l6/stats.mp3', N'According to the study, the new measures led to a twelve percent reduction in carbon emissions.'),
    (N'audio/l6/next.mp3', N'I have thought about this for months. I can no longer serve in this role, and my letter will be on the director''s desk tomorrow.'),
    (N'audio/l6/lecture.mp3', N'In this lecture we will trace how languages change over centuries, and how the study of language itself has developed.'),
    (N'audio/l6/word_choice.mp3', N'These new rules are draconian. One small mistake and you lose your job.'),
    (N'audio/l6/audience.mp3', N'To our shareholders: thank you for your trust. Your investment has grown this year, and I am pleased to present our results.'),
    (N'audio1.mp3', N'We are going to spend a week in the mountains in August. We have already booked the cabin.')
) AS v(path, transcript) ON q.AudioSource = v.path;

-- A synthetic voice has no regional accent, so this question asks about the content instead
UPDATE Questions SET QuestionText = N'Where is the speaker originally from?'
WHERE SkillId = 4 AND QuestionText = N'Identify the regional accent of the speaker.';
UPDATE o SET o.OptionText = CASE o.OptionText WHEN N'Scottish' THEN N'Scotland' ELSE N'Australia' END
FROM QuestionOptions o JOIN Questions q ON q.QuestionId = o.QuestionId
WHERE q.QuestionText = N'Where is the speaker originally from?' AND o.OptionText IN (N'Scottish', N'Australian');

-- 3. True/False questions that had only one of the two options
INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
SELECT o.QuestionId, CASE o.OptionText WHEN N'True' THEN N'False' ELSE N'True' END, 0
FROM QuestionOptions o
WHERE o.OptionText IN (N'True', N'False') AND o.IsCorrect = 1
  AND (SELECT COUNT(*) FROM QuestionOptions x WHERE x.QuestionId = o.QuestionId) = 1;

-- 4. Questions with identical text that the import merged together
;WITH spelling AS (
    SELECT QuestionId, ROW_NUMBER() OVER (ORDER BY QuestionId) AS n
    FROM Questions q
    WHERE QuestionText = N'Which spelling is correct?'
      AND (SELECT COUNT(*) FROM QuestionOptions o WHERE o.QuestionId = q.QuestionId) = 8
)
DELETE o
FROM QuestionOptions o
JOIN spelling s ON s.QuestionId = o.QuestionId
WHERE o.OptionText NOT IN (
    CASE s.n WHEN 1 THEN N'Friend' WHEN 2 THEN N'School' WHEN 3 THEN N'Apple' ELSE N'Computer' END,
    CASE s.n WHEN 1 THEN N'Frend'  WHEN 2 THEN N'Skool'  WHEN 3 THEN N'Apel'  ELSE N'Komputer' END);

DELETE o FROM QuestionOptions o JOIN Questions q ON q.QuestionId = o.QuestionId
WHERE q.QuestionText = N'Arrange the words into a correct sentence.' AND q.SkillId = 5
  AND o.OptionText IN (N'The / team / launched / the / application / successfully',
                       N'Launched / the / team / successfully / application / the',
                       N'Team / launched / successfully / the / application / the');
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Put the words in order to build a sentence.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 3, N'Writing - Ordering', N'Put the words in order to build a sentence.', 8, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'The team launched the application successfully', 1)) AS v(t, c);
END

-- 5. New listening questions
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'When does the library close?' AND AudioSource = N'The library opens at nine o''clock and closes at five.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Time', N'When does the library close?', 33, 1, N'The library opens at nine o''clock and closes at five.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'At five', 1), (N'At nine', 0), (N'At seven', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Where is the pharmacy?' AND AudioSource = N'Go straight ahead and turn left at the bank. The pharmacy is next to the bakery.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Directions', N'Where is the pharmacy?', 33, 1, N'Go straight ahead and turn left at the bank. The pharmacy is next to the bakery.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Next to the bakery', 1), (N'Behind the bank', 0), (N'Across from the school', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'How much do the shoes cost today?' AND AudioSource = N'These shoes cost forty dollars, but today they are on sale for thirty.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Shopping', N'How much do the shoes cost today?', 33, 1, N'These shoes cost forty dollars, but today they are on sale for thirty.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Thirty dollars', 1), (N'Forty dollars', 0), (N'Fifty dollars', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What will the afternoon be like?' AND AudioSource = N'It will be cold and windy in the morning, but sunny in the afternoon.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Weather', N'What will the afternoon be like?', 33, 1, N'It will be cold and windy in the morning, but sunny in the afternoon.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Sunny', 1), (N'Windy', 0), (N'Rainy', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'How many boys does the sister have?' AND AudioSource = N'My sister has three children: two boys and one girl.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Family', N'How many boys does the sister have?', 33, 1, N'My sister has three children: two boys and one girl.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Two', 1), (N'One', 0), (N'Three', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What do they still need?' AND AudioSource = N'For the cake we need flour, sugar and three eggs. We already have flour and sugar.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Food', N'What do they still need?', 33, 1, N'For the cake we need flour, sugar and three eggs. We already have flour and sugar.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Eggs', 1), (N'Sugar', 0), (N'Flour', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Why is Sarah calling?' AND AudioSource = N'Hello, this is Sarah. I am calling to say that I will be ten minutes late.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Phone', N'Why is Sarah calling?', 33, 1, N'Hello, this is Sarah. I am calling to say that I will be ten minutes late.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'She will be late', 1), (N'She is sick', 0), (N'She lost the address', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Which page should they open to?' AND AudioSource = N'Please open your books to page twenty four and read the first story.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - School', N'Which page should they open to?', 33, 1, N'Please open your books to page twenty four and read the first story.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Twenty four', 1), (N'Forty two', 0), (N'Fourteen', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Where does the train leave from?' AND AudioSource = N'The train to the city leaves from platform number two.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Travel', N'Where does the train leave from?', 33, 1, N'The train to the city leaves from platform number two.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Platform two', 1), (N'Platform ten', 0), (N'The bus station', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What is wrong with the speaker?' AND AudioSource = N'I have a headache, so I am going to drink some water and rest.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 2, N'Listening - Health', N'What is wrong with the speaker?', 33, 1, N'I have a headache, so I am going to drink some water and rest.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'They have a headache', 1), (N'They have a broken arm', 0), (N'They are hungry', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'When will the report probably be ready?' AND AudioSource = N'The report was supposed to be ready on Monday, but we need two more days to check the numbers.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Work', N'When will the report probably be ready?', 33, 1, N'The report was supposed to be ready on Monday, but we need two more days to check the numbers.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'On Wednesday', 1), (N'On Monday', 0), (N'Next month', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Why will the bus skip Main Street?' AND AudioSource = N'Because of road repairs, bus number twelve will not stop on Main Street this week.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Announcement', N'Why will the bus skip Main Street?', 33, 1, N'Because of road repairs, bus number twelve will not stop on Main Street this week.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'The road is being repaired', 1), (N'The bus is broken', 0), (N'It is a holiday', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What has arrived?' AND AudioSource = N'Hi Dan, the store called. The table you ordered has arrived, and you can pick it up after three.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Message', N'What has arrived?', 33, 1, N'Hi Dan, the store called. The table you ordered has arrived, and you can pick it up after three.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'A table', 1), (N'A chair', 0), (N'A bookcase', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What does the speaker recommend?' AND AudioSource = N'If you want to remember new words, review them a little every day instead of all at once.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Advice', N'What does the speaker recommend?', 33, 1, N'If you want to remember new words, review them a little every day instead of all at once.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Reviewing a little every day', 1), (N'Studying all night', 0), (N'Writing each word once', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'Where will they eat?' AND AudioSource = N'We wanted to have the picnic in the park, but since it is raining we will eat at home.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Plans', N'Where will they eat?', 33, 1, N'We wanted to have the picnic in the park, but since it is raining we will eat at home.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'At home', 1), (N'In the park', 0), (N'At a restaurant', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What is the speaker''s job most likely to be?' AND AudioSource = N'I am sorry, we have no rooms left for tonight. We do have one free room tomorrow.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 3, N'Listening - Service', N'What is the speaker''s job most likely to be?', 33, 1, N'I am sorry, we have no rooms left for tonight. We do have one free room tomorrow.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Hotel clerk', 1), (N'Bus driver', 0), (N'Dentist', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'When did sales fall?' AND AudioSource = N'Sales rose in the spring, fell during the summer, and then recovered strongly in the autumn.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Office', N'When did sales fall?', 33, 1, N'Sales rose in the spring, fell during the summer, and then recovered strongly in the autumn.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'In the summer', 1), (N'In the spring', 0), (N'In the autumn', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What does the speaker want?' AND AudioSource = N'I would be grateful if you could send the signed forms back by the end of the week, so that we can process them in time.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Request', N'What does the speaker want?', 33, 1, N'I would be grateful if you could send the signed forms back by the end of the week, so that we can process them in time.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'The signed forms returned', 1), (N'A payment', 0), (N'A new appointment', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'How does the speaker feel now?' AND AudioSource = N'The course was demanding, and at times I wanted to give up, but looking back, I am very glad I finished it.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Opinion', N'How does the speaker feel now?', 33, 1, N'The course was demanding, and at times I wanted to give up, but looking back, I am very glad I finished it.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Pleased to have finished', 1), (N'Sorry they joined', 0), (N'Still undecided', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What is the problem?' AND AudioSource = N'The delivery arrived on time. Unfortunately, half of the glasses were broken, so we would like a replacement.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Problem', N'What is the problem?', 33, 1, N'The delivery arrived on time. Unfortunately, half of the glasses were broken, so we would like a replacement.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Some items were damaged', 1), (N'The delivery was late', 0), (N'The wrong items were sent', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What must be done first?' AND AudioSource = N'Make sure the machine is switched off and unplugged before you begin to clean it.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Instruction', N'What must be done first?', 33, 1, N'Make sure the machine is switched off and unplugged before you begin to clean it.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Disconnect the machine', 1), (N'Pour water inside', 0), (N'Turn the machine on', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 4 AND QuestionText = N'What will the volunteers do?' AND AudioSource = N'Volunteers are needed on Sunday morning to pack food baskets for families in our neighborhood.')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (4, 4, N'Listening - Community', N'What will the volunteers do?', 33, 1, N'Volunteers are needed on Sunday morning to pack food baskets for families in our neighborhood.', SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Pack food baskets', 1), (N'Paint a building', 0), (N'Teach a class', 0)) AS v(t, c);
END

-- 6. New reading texts
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Ruth has a small garden. She waters the flowers every morning. Question: When does Ruth water the flowers?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 1, N'Reading - Home', N'Ruth has a small garden. She waters the flowers every morning. Question: When does Ruth water the flowers?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Every morning', 1), (N'Every night', 0), (N'Once a week', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Moshe has a blue bag. His books are in the bag. Question: Where are the books?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 1, N'Reading - School', N'Moshe has a blue bag. His books are in the bag. Question: Where are the books?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'In the bag', 1), (N'On the table', 0), (N'Under the bed', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Dina likes apples and bananas. She does not like onions. Question: What does Dina not like?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 1, N'Reading - Food', N'Dina likes apples and bananas. She does not like onions. Question: What does Dina not like?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Onions', 1), (N'Apples', 0), (N'Bananas', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Grandfather is old and kind. He tells us stories. Question: What does Grandfather do?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 1, N'Reading - Family', N'Grandfather is old and kind. He tells us stories. Question: What does Grandfather do?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'He tells stories', 1), (N'He drives a bus', 0), (N'He builds houses', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Every Friday, Chana bakes bread for her family. The whole house smells wonderful, and the children wait to taste it. Question: What does Chana bake?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Daily Life', N'Every Friday, Chana bakes bread for her family. The whole house smells wonderful, and the children wait to taste it. Question: What does Chana bake?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Bread', 1), (N'Cookies', 0), (N'A pie', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'The town library is open from Sunday to Thursday. You may borrow three books at a time and keep them for two weeks. Question: How long can you keep a book?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Library', N'The town library is open from Sunday to Thursday. You may borrow three books at a time and keep them for two weeks. Question: How long can you keep a book?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Two weeks', 1), (N'Three weeks', 0), (N'One month', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Dear Mom, I went to help Grandmother carry her shopping. I will be home before six. Love, Miriam Question: Why did Miriam go out?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Note', N'Dear Mom, I went to help Grandmother carry her shopping. I will be home before six. Love, Miriam Question: Why did Miriam go out?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'To help her grandmother', 1), (N'To buy a present', 0), (N'To visit a friend', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Last week it rained every day. The farmers were happy because their fields needed water. Question: Why were the farmers happy?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Weather', N'Last week it rained every day. The farmers were happy because their fields needed water. Question: Why were the farmers happy?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Their fields needed water', 1), (N'They could rest', 0), (N'It was warm', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Yosef works in a bakery. He starts very early, while the streets are still dark, and finishes at noon. Question: When does Yosef finish work?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Work', N'Yosef works in a bakery. He starts very early, while the streets are still dark, and finishes at noon. Question: When does Yosef finish work?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'At noon', 1), (N'At night', 0), (N'In the evening', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'The market is busy on Thursday. People come to buy fresh fish, vegetables and flowers. Question: Which day is the market busy?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 2, N'Reading - Shopping', N'The market is busy on Thursday. People come to buy fresh fish, vegetables and flowers. Question: Which day is the market busy?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Thursday', 1), (N'Sunday', 0), (N'Tuesday', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'When the Cohen family moved into the building, their neighbors brought them a warm meal. They had not yet unpacked their kitchen, so the gift was very welcome. Question: Why was the meal especially helpful?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 3, N'Reading - Kindness', N'When the Cohen family moved into the building, their neighbors brought them a warm meal. They had not yet unpacked their kitchen, so the gift was very welcome. Question: Why was the meal especially helpful?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Their kitchen was not ready', 1), (N'They did not know how to cook', 0), (N'The shops were closed for a month', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Many students read a page once and move on. Those who stop to explain it in their own words usually remember it far longer. Question: What helps students remember?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 3, N'Reading - Study', N'Many students read a page once and move on. Those who stop to explain it in their own words usually remember it far longer. Question: What helps students remember?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Explaining the text in their own words', 1), (N'Reading as fast as possible', 0), (N'Skipping difficult pages', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'The bus to Safed was full, so Eli waited for the next one. He used the time to call his parents and tell them he would arrive later. Question: What did Eli do while waiting?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 3, N'Reading - Travel', N'The bus to Safed was full, so Eli waited for the next one. He used the time to call his parents and tell them he would arrive later. Question: What did Eli do while waiting?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'He called his parents', 1), (N'He fell asleep', 0), (N'He walked to Safed', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Bees visit hundreds of flowers in a single day. As they collect food, they also carry pollen, which helps plants produce fruit. Question: How do bees help plants?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 3, N'Reading - Nature', N'Bees visit hundreds of flowers in a single day. As they collect food, they also carry pollen, which helps plants produce fruit. Question: How do bees help plants?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'By carrying pollen', 1), (N'By watering them', 0), (N'By eating weeds', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Our office moved to a new system last month. The first days were confusing, but once everyone had practiced, tasks that used to take an hour were done in minutes. Question: What happened after people practiced?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 4, N'Reading - Work', N'Our office moved to a new system last month. The first days were confusing, but once everyone had practiced, tasks that used to take an hour were done in minutes. Question: What happened after people practiced?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'The work became much faster', 1), (N'The old system returned', 0), (N'Tasks took longer', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'Doctors often advise walking for half an hour a day. It requires no special equipment, and even short walks, added together, can make a real difference. Question: According to the text, what is an advantage of walking?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 4, N'Reading - Health', N'Doctors often advise walking for half an hour a day. It requires no special equipment, and even short walks, added together, can make a real difference. Question: According to the text, what is an advantage of walking?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'No special equipment is needed', 1), (N'It replaces sleep', 0), (N'It must be done all at once', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'The fund collects donations quietly, so that the families who receive help never need to know who gave it, and givers never know who received it. Question: Why does the fund work quietly?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 4, N'Reading - Charity', N'The fund collects donations quietly, so that the families who receive help never need to know who gave it, and givers never know who received it. Question: Why does the fund work quietly?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'To protect the dignity of those involved', 1), (N'To save on printing costs', 0), (N'Because donations are rare', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'We tend to overestimate what we can do in a day and underestimate what we can do in a year. Steady effort, unimpressive on any single morning, accumulates into results that sudden bursts rarely achieve. Question: What is the main idea?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 5, N'Reading - Habits', N'We tend to overestimate what we can do in a day and underestimate what we can do in a year. Steady effort, unimpressive on any single morning, accumulates into results that sudden bursts rarely achieve. Question: What is the main idea?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Consistent effort achieves more than short bursts', 1), (N'A year is too short to change', 0), (N'Mornings are the best time to work', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'A committee that agrees too quickly should worry. Unanimity may reflect sound judgment, but it may just as easily reveal that no one felt free to raise a doubt. Question: What concern does the writer raise?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 5, N'Reading - Decisions', N'A committee that agrees too quickly should worry. Unanimity may reflect sound judgment, but it may just as easily reveal that no one felt free to raise a doubt. Question: What concern does the writer raise?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Members may be holding back their doubts', 1), (N'Committees meet too often', 0), (N'Doubts slow down every project', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'A translator is forever choosing what to lose. Fidelity to the words may betray the spirit, while fidelity to the spirit invites the charge of having rewritten the original. Question: What dilemma is described?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 6, N'Reading - Language', N'A translator is forever choosing what to lose. Fidelity to the words may betray the spirit, while fidelity to the spirit invites the charge of having rewritten the original. Question: What dilemma is described?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Balancing literal accuracy against the original''s intent', 1), (N'Choosing which book to translate', 0), (N'Deciding how quickly to work', 0)) AS v(t, c);
END
IF NOT EXISTS (SELECT 1 FROM Questions WHERE SkillId = 5 AND QuestionText = N'The more readily information can be retrieved, the more tempting it becomes to mistake access for understanding. To know where an answer is stored is not yet to have made it one''s own. Question: What distinction does the writer draw?')
BEGIN
    INSERT INTO Questions (SkillId, LevelId, Title, QuestionText, QuestionTypeMask, AudioType, AudioSource, CreatedAt)
    VALUES (5, 6, N'Reading - Knowledge', N'The more readily information can be retrieved, the more tempting it becomes to mistake access for understanding. To know where an answer is stored is not yet to have made it one''s own. Question: What distinction does the writer draw?', 65, 0, NULL, SYSUTCDATETIME());
    SET @id = SCOPE_IDENTITY();
    INSERT INTO QuestionOptions (QuestionId, OptionText, IsCorrect)
    SELECT @id, v.t, v.c FROM (VALUES (N'Between having access and truly understanding', 1), (N'Between old and new books', 0), (N'Between speaking and writing', 0)) AS v(t, c);
END

COMMIT TRANSACTION;
PRINT N'Quiz content updated.';
