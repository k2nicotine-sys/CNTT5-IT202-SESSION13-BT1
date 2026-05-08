-- A

update Appointments
set appointment_date = '2025-01-10 08:00:00'
where appointment_id = 104;

-- B
drop trigger PreventPastAppointments;
delimiter //

create trigger PreventPastAppointments
before update
on Appointments
for each row
begin

	if NEW.appointment_date < now() then
		signal sqlstate '45000'
        set message_text = 'Khong duoc dat lich trong qua khu';
	end if;

end //

delimiter ;