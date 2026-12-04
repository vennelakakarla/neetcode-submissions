-- Write your query below
select student_id ,exam_id , score 
from exam_results e
where 
score=(select max(score) from 
exam_results 
where student_id=e.student_id)
and 
exam_id=(select min(exam_id)
from exam_results 
where student_id=e.student_id 
AND score = (
        SELECT MAX(score)
        FROM exam_results
        WHERE student_id = e.student_id
    ))

order by student_id;