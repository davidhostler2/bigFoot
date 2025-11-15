function batHandle = drawBat (batSize, batColor, batPose, batX, batY, batTheta)



  % get a bat
bat = getBat (batSize, batPose);

% Rotate Bat
R = getRotate (batTheta) ;
bat = R*bat ;

%get the bats translation matrix
T = getTranslate (batX, batY) ;
bat = T*bat;

%bat body
p1 = bat (:,1) ;
p2 = bat (:,2) ;
p3 = bat (:,3);
p4 = bat (:,4);
%left bat wing
p5 = bat (:,5);
p6 = bat (:,6);
p7 = bat (:,7);
p8 = bat (:,8);
%right bat wing
p9 = bat (:,9) ;
p10= bat (:,10);
p11= bat (:,11);
p12= bat (:,12);
%Bat ears
p13= bat (:,13);
p14= bat (:,14);
p15= bat (:,15);
p16= bat (:,16);

hold on
%draw bat body
batBodyX = [p1(1), p2(1), p3(1), p4(1)];
batBodyY = [p1(2), p2(2), p3(2), p4(2)];
handle1 = fill(batBodyX, batBodyY, batColor);
%draw left bat wing
batLeftWingX = [p5(1), p6(1), p7(1), p8(1)];
batLeftWingY = [p5(2), p6(2), p7(2), p8(2)];
handle2 = fill(batLeftWingX, batLeftWingY, batColor);
%draw right bat wing
batRightWingX = [p9(1), p10(1), p11(1), p12(1)];
batRightWingY = [p9(2), p10(2), p11(2), p12(2)];
handle3 = fill(batRightWingX, batRightWingY, batColor);
%draw bat ears
batEarX = [p13(1), p14(1), p15(1), p16(1)];
batEarY = [p13(2), p14(2), p15(2), p16(2)];
handle4 = fill(batEarX, batEarY, batColor);
hold off

batHandle = [handle1, handle2, handle3, handle4];

endfunction
