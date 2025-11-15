function bigFootHandle = drawBigFoot (xPos, yPos, theta, bodySize, lineWidth, lineColor)

%get bigfoot

bigFoot = getBigFoot (bodySize);

%translate Bigfoot
T = getTranslate (xPos, yPos);
R = getRotate (theta);

bigFoot = T*R*bigFoot;


%bigfoot head
p2 = bigFoot (:,2) ;


hold on

handle1 = drawPoly (p2(1), p2(2), bodySize/3, lineWidth, lineColor, 6);

%bigfoot body
p1 = bigFoot (:,1) ;
p3 = bigFoot (:,3);
p4 = bigFoot (:,4);
%bigfoot left arm
p5 = bigFoot (:,5);
p6 = bigFoot (:,6);
leftArmX = [p5(1), p6(1), p3(1)];
leftArmY = [p5(2), p6(2), p3(2)];
handle3 = fill(leftArmX, leftArmY, lineColor);
%bigfoot right arm
p7 = bigFoot (:,7);
p8 = bigFoot (:,8);
rightArmX = [p7(1), p8(1), p3(1)];
rightArmY = [p7(2), p8(2), p3(2)];
handle4 = fill(rightArmX, rightArmY, lineColor);
%bigfoot left leg
p9 = bigFoot (:,9);
p10 = bigFoot (:,10);
leftLegX = [p9(1), p10(1), p4(1)];
leftLegY = [p9(2), p10(2), p4(2)];
handle5 = fill(leftLegX, leftLegY, lineColor);
%bigfoot right leg
p11 = bigFoot (:,11);
p12 = bigFoot (:,12);
rightLegX = [p11(1), p12(1), p4(1)];
rightLegY = [p11(2), p12(2), p4(2)];
handle6 = fill(rightLegX, rightLegY, lineColor);

%draw body
handle2 = drawLine (p1,p4,lineColor,lineWidth);
hold off

bigFootHandle = [handle1,handle2,handle3,handle4,handle5,handle6];

endfunction
