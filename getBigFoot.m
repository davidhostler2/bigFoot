function bigFoot = getBigFoot (bodySize)

%bigfoot head
p2 = [5.2*bodySize/7;0;1];

%bigfoot body
p1 = [3*bodySize/7; 0; 1];
p3 = [0; 0; 1;];
p4 = [-4*bodySize/7; 0; 1];

%bigfoot left arm
p5 = [bodySize/7; 4*bodySize/7; 1];
p6 = [2*bodySize/7; 3*bodySize/7;1];

%bigfoot right arm
p7 = [bodySize/7; -4*bodySize/7; 1];
p8 = [2*bodySize/7; -3*bodySize/7; 1];

%bigfoot left leg
p9 = [-6.5*bodySize/7; 3*bodySize/7; 1];
p10 = [-bodySize; 2*bodySize/7; 1];

%bigfoot right leg
p11 = [-bodySize; -2*bodySize/7; 1];
p12 = [-6.5*bodySize/7; -3*bodySize/7;1];


bigFoot = [p1,p2,p3,p4,p5,p6,p7,p8,p9, p10,p11,p12];


endfunction
