select 
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    sum(p.amount_paid) as total_spent
from students s
join payments p on s.student_id = p.student_id
group by s.student_id, s.first_name, s.last_name, s.email
having sum(p.amount_paid) > (
    select avg(amount_paid) 
    from payments
)
order by total_spent desc;


-- 
select 
    course_id,
    course_name,
    category,
    course_fee
from courses
where course_fee > (
    select avg(course_fee) 
    from courses
)
order by course_fee desc;



select 
    i.instructor_id,
    i.instructor_name,
    i.specialization,
    c.course_name,
    c.course_fee,
    c.category
from instructors i
join courses c on i.instructor_id = c.instructor_id
where c.course_fee = (
    select max(course_fee) 
    from courses
)
order by i.instructor_name;



select 
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    s.country,
    c.course_name,
    c.course_fee
from students s
join enrollments e on s.student_id = e.student_id
join courses c on e.course_id = c.course_id
where c.course_fee = (
    select max(course_fee) 
    from courses
)
order by s.last_name, s.first_name;


select 
    assignment_id,
    assignment_title,
    course_id,
    max_marks,
    due_date
from assignments
where max_marks > (
    select avg(max_marks) 
    from assignments
)
order by max_marks desc, due_date;



select 
    s.student_id,
    s.first_name,
    s.last_name,
    s.email
from students s
where exists (
    select 1 
    from assignment_submissions sub 
    where sub.student_id = s.student_id
)
order by s.last_name, s.first_name;



select 
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    s.country,
    s.registration_date
from students s
where not exists (
    select 1 
    from assignment_submissions sub 
    where sub.student_id = s.student_id
)
order by s.last_name, s.first_name;


select 
    c.course_id,
    c.course_name,
    c.category,
    c.course_fee,
    (
        select instructor_name 
        from instructors i 
        where i.instructor_id = c.instructor_id
    ) as instructor_name
from courses c
where exists (
    select 1 
    from enrollments e 
    where e.course_id = c.course_id
)
order by c.course_name;



select 
    c.course_id,
    c.course_name,
    c.category,
    c.course_fee,
    (
        select instructor_name 
        from instructors i 
        where i.instructor_id = c.instructor_id
    ) as instructor_name
from courses c
where not exists (
    select 1 
    from enrollments e 
    where e.course_id = c.course_id
)
order by c.course_name;


select 
    i.instructor_id,
    i.instructor_name,
    i.specialization,
    i.joining_date
from instructors i
where not exists (
    select 1 
    from courses c 
    where c.instructor_id = i.instructor_id
)
order by i.instructor_name;


select 
    s.student_id,
    s.first_name,
    s.last_name,
    s.email,
    (
        select sum(amount_paid) 
        from payments p 
        where p.student_id = s.student_id
    ) as total_paid
from students s
where (
    select sum(amount_paid) 
    from payments p 
    where p.student_id = s.student_id
) > (
    select avg(total) 
    from (
        select sum(amount_paid) as total 
        from payments 
        group by student_id
    ) as student_totals
)
order by total_paid desc;