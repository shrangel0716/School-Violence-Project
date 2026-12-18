Proc contents data = School.School_violence_dataset;
run;

Proc print data = School.School_violence_dataset (obs=50);
run;

Data School.Subset;
   Set School.School_violence_dataset (Drop= REPFWT: IC:);

     Removal_No_Services = sum(C0390 + C0392);
	 Removal_Tutoring = sum(C0394 + C0396);
	 Transfer_Specialize = sum(C0398 + C0400);
	 Transfer_Regular = sum(C0402 + C0404);
	 Outside_Suspend_No_Services = sum(C0406 + C0408);
	 Outside_Suspend_With_Services = sum(C0410 + C0412);
	 Inside_Suspend_No_Services = sum(C0414 + C0416);
	 Inside_Suspend_With_Services = sum(C0418 + C0420);
     Referral_School_Counselor  = sum(C0422 + C0424);
	 Inside_Disciplinary_Plan = sum(C0426 + C0428);
     Outside_Disciplinary_Plan = sum(C0430 + C0432);
	 BusPrivilege_Loss_Misbehavior = sum(C0434 + C0436);
	 Corporal_Punishment = sum(C0438 + C0440);
	 School_Probation = sum(C0442 + C0444);
	 Detention_Saturday_School = sum(C0446 + C0448);
	 Student_Privileges_Loss = sum(C0450 + C0452);
	 Require_Community_Service = sum(C0454 + C0456);

	 Drop C0390-C0456;
run;

Proc contents data=School.Subset;
run;

Proc print data=School.Subset (obs=50);
run;
