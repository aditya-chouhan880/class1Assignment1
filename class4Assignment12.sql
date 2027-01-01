create role teachers nologin;

create role students nologin;

create user teacher1 with password 'Teacher@123';

create user teacher2 with password 'Teacher@456';

create user student1 with password 'Student@123';

create user student2 with password 'Student@456';

create user student3 with password 'Student@789';

grant teachers to teacher1, teacher2;

grant students to student1, student2, student3;

create user auditor
with password 'Auditor@123'
valid until '2027-03-31 23:59:59'
connection limit 1;

select * from pg_roles;

select
    parent.rolname as group_name,
    member.rolname as member_name
from pg_auth_members m
join pg_roles parent
on m.roleid = parent.oid
join pg_roles member
on m.member = member.oid;

alter role student1 rename to student_new;

alter role student_new
with password 'NewStudent@123';

alter role student_new nologin;

select current_user;

drop role auditor;