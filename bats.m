function bats

%game parameters
global cmd;
cmd = 'n' ;
fps = 2 ;
dt = 1/fps ;
frame = 0;
g = 9.8;
conversionFactor = 50; %conversion of pixels per meter

%bigfoot parameters
bigFootSize = 100;
bigFootColor = [ 0.474510   0.203922   0.023529];
bigFootAngle = -pi/2;
bigFootLineWidth = 1;
bigFootMove = 50;
bigFootJump = 300;
bigFootX = 600;
bigFootY = 800;
bigFootCanClimb = 0;
bigFootOnGround = 1;
bigFootFalling = 0;
bigFootSwinging = 0;
bigFootFallingVelocity = 0;
bigFootLocation = 'f'; %in the forest

%Bat parameters
batSize = 50;
batColor = [ .3 .2 .6];
batSpeed = 50 ;
batAngleSpeed = pi/2;
numBats = 3;
batHandle = zeros(numBats,4);
%Draw Background
[maxX,maxY] = drawBackground ("spookyForest.png") ;

for i= 1:numBats
batExists(i) = 1;
batX(i) = 300*i;
batY(i) = 500;
batAngle(i) = pi/6;
endfor

%bat audio
[signal, sampleRate] = audioread('spooky_forest_bat.wav');
batSound = audioplayer(signal,sampleRate);

%winSound audio
[signal,sampleRate] = audioread('medieval_fanfare.wav');
winSound = audioplayer(signal,sampleRate);

%start game loop
while (cmd != 'k' )

%play sound track
if (!isplaying(batSound))
       stop(batSound);
       play(batSound);
endif

%update frame counter
frame = frame+1;

%check bigfoots mobility
[bigFootCanClimb, bigFootOnGround, bigFootSwinging, bigFootFalling] = ...
bigFootMobility (bigFootX, bigFootY, bigFootLocation, bigFootSize, maxX, maxY);


% process keyboard command.
if ( cmd == 'a' || cmd == 'd' || cmd == 'w' || cmd == 's' || cmd == 'x' || cmd == 'k')


%act on the command
 if (cmd == 'd' && bigFootOnGround) %if bigfoot on ground move right
bigFootX = bigFootX + bigFootMove;
 elseif(cmd =='a' && bigFootOnGround) %if bigfoot is on the gorund move left
bigFootX = bigFootX - bigFootMove;
 elseif (cmd == 'w' && bigFootCanClimb) %if bigfoot can climb than move up
bigFootY = bigFootY - bigFootMove;
 elseif (cmd == 's' && (bigFootCanClimb || bigFootSwinging) ) %if bigfoot can climb or on stalactite jump sideways
bigFootFalling = 1;
bigFootSwinging = 0;
for i=1:numBats
   if (batX(i) > bigFootX)
  bigFootX = bigFootX +bigFootJump; %if bat is to the right jump right
   else
      bigFootX = bigFootX - bigFootJump; %else jump left
   endif
endfor
 elseif (cmd == 'x' && (bigFootOnGround || bigFootSwinging))%jump up
  bigFootFalling = 1;  bigFootSwinging = 0;
  bigFootY = bigFootY - bigFootJump;
 elseif (cmd == 'k')
  stop(batSound);
  close all;
 endif
%set the command back to null
cmd = 'n' ;
endif


%if bigfoot is in air make him fall
if (bigFootFalling)
   bigFootY = 0.5*g*dt*dt*conversionFactor + bigFootFallingVelocity*dt...
              *conversionFactor +bigFootY;    % make bigfoot fall relative to gravity
   bigFootFallingVelocity = g*dt +bigFootFallingVelocity;

else
   bigFootFallingVelocity = 0;

endif

%check bigfoot boundary
[bigFootX, bigFootY] = checkBounds(bigFootX,bigFootY,maxX,maxY, ...
                                   bigFootSize,bigFootSize);

%draw bigfoot
bigFootHandle = drawBigFoot (bigFootX, bigFootY, bigFootAngle, bigFootSize...
    , bigFootLineWidth, bigFootColor);

for i=1:numBats
  if batExists(i)
     d = getDistance(batX(i),batY(i), bigFootX, bigFootY);
    if (d < 3*batSize)
        batExists(i) = 0;
    endif
  endif
endfor
%compute bat's possible movements in dt
batMove = batSpeed *dt;
batAngleMove = batAngleSpeed*dt;
batPose = mod(frame,3) ;
%draw bats
for i=1:numBats
if batExists(i)
  batAngle(i) = batAngle(i) + batAngleMove *rand;
  batX(i) = batX(i) + batMove * cos(batAngle(i));
  batY(i) = batY(i) + batMove * sin(batAngle(i));
  [batX(i),batY(i)] = checkBounds (batX(i),batY(i),maxX,maxY, ...
                           3*batSize, 3*batSize); %check all bats bounds
batHandle(i,:) =  drawBat (batSize, batColor, batPose, batX(i), batY(i), batAngle(i));
endif
endfor

if(bigFootLocation == 'f' && (sum(batExists) == 0))
   %bats was caught in forest. transport to cave
bigFootLocation = 'c';

pause(dt);


delete(bigFootHandle);

[maxX,maxY] = drawBackground("cave.png");


%starting point for bigfoot and bat
bigFootX = 600;
bigFootY = 900;
bigFootAngle = -pi/2;


%make the bat smaller so it is harder to catch
batSize = 50;
numBats = 4;
batHandle = zeros(numBats,4);

%draw bigfoot and bat
bigFootHandle = drawBigFoot (bigFootX, bigFootY, bigFootAngle, bigFootSize...
    , bigFootLineWidth, bigFootColor);

   for i=1:numBats
   batExists(i) = 1;
   batX(i) = 200*i;
   batY(i) = 400;
   batAngle(i) = pi/6;
   batHandle(i,:) = drawBat (batSize, batColor, ...
   batPose, batX(i), batY(i), batAngle(i));

   endfor


%bat caught in cave
elseif (bigFootLocation == 'c' && (sum(batExists) ==0))
stop(batSound);
pause(1);
play(winSound);
text(maxX/2, maxY/2,"You Won!", 'FontSize', 50, 'Color' , [1 0 0]);
pause (6);
stop(winSound);
cmd = 'k';

endif


%pause between frames to allow graphics to diplay
pause(dt);

%delete current graphics
delete(bigFootHandle);
for i=1:numBats
  if batExists(i)
delete (batHandle (i,:));
endif
endfor


endwhile


%clear game figures
close all;

endfunction
