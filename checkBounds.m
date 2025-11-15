function [x, y] = checkBounds (x, y, maxX, maxY,...
                                          marginX, marginY)

%check the left and right bounds
if (x > maxX - marginX)
  x = maxX - marginX;
endif

if (x < marginX)
  x = marginX;
endif

%check top and bottom bounds
if (y > maxY - marginY)
  y = maxY - marginY;
endif

if (y < marginY)
  y = marginY;
endif

endfunction
