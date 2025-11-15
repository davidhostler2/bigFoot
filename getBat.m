function bat = getBat (batSize, batPose)


if(batPose == 0)

% Bat Body
bat (:,1) = [batSize ; 0 ; 1];
bat (:,2) = [0 ; batSize ; 1];
bat (:,3) = [-batSize ; 0 ; 1];
bat (:,4) = [0 ; -batSize ; 1];

%left bat wing
bat (:,5) = [batSize/2 ; batSize/2 ; 1];
bat (:,6) = [batSize ; 2*batSize ; 1];
bat (:,7) = [0 ; 3*batSize ; 1];
bat (:,8) = [batSize/3 ; 2*batSize ; 1];

%right bat wing
bat (:,9) = [batSize/3 ; -2*batSize ; 1];
bat(:,10)= [0 ; -3*batSize ; 1];
bat(:,11)= [batSize ; -2*batSize ; 1];
bat(:,12)= [batSize/2 ; -batSize/2 ; 1];

%Bat ears
bat(:,13)= [7.5*batSize/10 ; -batSize/4 ; 1];
bat(:,14)= [6*batSize/5 ; -batSize/3 ; 1];
bat(:,15)= [6*batSize/5 ; batSize/3 ; 1];
bat(:,16)= [7.5*batSize/10 ; batSize/4 ; 1];
endif

if(batPose == 1)

% Bat Body
bat (:,1) = [batSize ; 0 ; 1];
bat (:,2) = [0 ; batSize ; 1];
bat (:,3) = [-batSize ; 0 ; 1];
bat (:,4) = [0 ; -batSize ; 1];

%left bat wing
bat (:,5) = [batSize/2 ; batSize/2 ; 1];
bat (:,6) = [3*batSize/4 ; 2*batSize ; 1];
bat (:,7) = [-batSize/4 ; 3*batSize ; 1];
bat (:,8) = [batSize/3 ; 2*batSize ; 1];

%right bat wing
bat (:,9) = [batSize/3 ; -2*batSize ; 1];
bat(:,10)= [-batSize/4 ; -3*batSize ; 1];
bat(:,11)= [3*batSize/4 ; -2*batSize ; 1];
bat(:,12)= [batSize/2 ; -batSize/2 ; 1];

%Bat ears
bat(:,13)= [7.5*batSize/10 ; -batSize/4 ; 1];
bat(:,14)= [6*batSize/5 ; -batSize/3 ; 1];
bat(:,15)= [6*batSize/5 ; batSize/3 ; 1];
bat(:,16)= [7.5*batSize/10 ; batSize/4 ; 1];
endif

if (batPose == 2)

%Bat Body
bat (:,1) = [batSize ; 0 ; 1];
bat (:,2) = [0 ; batSize ; 1];
bat (:,3) = [-batSize ; 0 ; 1];
bat (:,4) = [0 ; -batSize ; 1];

% left bat wing
bat (:,5) = [batSize/2 ; batSize/2 ; 1];
bat (:,6) = [batSize/2 ; 2*batSize ; 1];
bat (:,7) = [-batSize/2 ; 3*batSize ; 1];
bat (:,8) = [-batSize/6 ; 2*batSize ; 1];

%right bat wing
bat (:,9) = [-batSize/6 ; -2*batSize ; 1];
bat(:,10)= [-batSize/2 ; -3*batSize ; 1];
bat(:,11)= [batSize/2 ; -2*batSize ; 1];
bat(:,12)= [batSize/2 ; -batSize/2 ; 1];

%bat ears
bat(:,13)= [7.5*batSize/10 ; -batSize/4 ; 1];
bat(:,14)= [6*batSize/5 ; -batSize/3 ; 1];
bat(:,15)= [6*batSize/5 ; batSize/3 ; 1];
bat(:,16)= [7.5*batSize/10 ; batSize/4 ; 1];
endif

endfunction
