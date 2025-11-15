function [bigFootCanClimb, bigFootOnGround, bigFootSwinging, bigFootFallTime] = ...
bigFootMobility (bigFootX, bigFootY, bigFootLocation, bigFootSize, maxX, maxY)


%tree climb routes
if (bigFootLocation == 'f')
  climbRoute1X = 475;
  climbRoute2X = 1270;
  climbRouteRadius = 50;
climbRouteMaxHeight = 0;

else
%stalactmites climb route
climbRoute1X = 230;
climbRoute2X = 1380;
climbRouteRadius = 50;
climbRouteMaxHeight = maxY/2;
endif

stalactiteX(1) = 315;
stalactiteY(1) = 193;

%can bigfoot climb?
 if ( (abs(climbRoute1X - bigFootX) < climbRouteRadius || ...
        abs(climbRoute2X - bigFootX) < climbRouteRadius ) && ...
        bigFootY > climbRouteMaxHeight)
        bigFootCanClimb = 1;
  else
     bigFootCanClimb = 0;

endif

%check if bigfoot is on the ground
  if (bigFootY > 0.8*maxY)
    bigFootOnGround = 1;
  else
    bigFootOnGround = 0;

  endif

%check if bigfoot is swinging
   if (bigFootLocation == 'c')
     d = getDistance (bigFootX, bigFootY, stalactiteX(1), stalactiteY(1));
      if (d < 2*bigFootSize)
        bigFootSwinging =1;
      else
        bigFootSwinging = 0;
       endif

      else
       bigFootSwinging = 0;
      endif

 %check if bigfoot is falling
   if (!bigFootOnGround && !bigFootCanClimb && !bigFootSwinging)
     bigFootFallTime = 1;
   else bigFootFallTime = 0;

 endif

endfunction
