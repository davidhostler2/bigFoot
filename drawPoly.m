

function handle = drawPoly (xCenter, yCenter, polyRadius, lineWidth, lineColor, lineNum)

  dTheta = 360/lineNum;
  theta = [0:dTheta:360]*pi/180;

  x = xCenter + polyRadius*cos(theta);
  y = yCenter + polyRadius*sin(theta);

  handle = line(x,y);
  set(handle,"LineWidth",lineWidth);
  set(handle,"Color",lineColor);

endfunction
