/* cap input rows for the captured run */
options obs=100;

/* stands in for the libname + proc import of the Healthy Minds .dta file (not redistributable) */
libname hms ".";

data hms.newfile;
	do i = 1 to 80;
		survey_2 = 1;
		g = mod(i*7, 6) + 1;
		sexual_h = .; sexual_l = .; sexual_g = .; sexual_bi = .; sexual_queer = .; sexual_quest = .; sexual_other = .;
		if g = 1 then sexual_h = 1;
		else if g = 2 then sexual_l = 1;
		else if g = 3 then sexual_g = 1;
		else if g = 4 then sexual_bi = 1;
		else if g = 5 then sexual_queer = 1;
		else sexual_quest = 1;
		gender = mod(i*5, 6) + 1;
		sex_birth = mod(i, 2) + 1;
		free_dis_sexual = mod(i*3, 5) + 1;
		free_dis_gender = mod(i*2, 5) + 1;
		free_if_sexual = mod(i*4, 10) + 1;
		free_if_gender = mod(i*3, 10) + 1;
		free_know_sexual = mod(i*7, 10) + 1;
		free_know_gender = mod(i*9, 11) + 1;
		nrweight = 0.5 + mod(i, 7)/4;
		output;
	end;
	drop i g;
run;
