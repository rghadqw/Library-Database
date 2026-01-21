
create user raghad1 
identified by "raghad123";
CREATE ROLE BookRole;
GRANT SELECT ON vBookStatus TO BookRole;
GRANT BookRole TO raghad1;

-- test
select * from vBookStatus;