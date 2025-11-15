function graphicsHandle = drawLine (pt1, pt2, color, width)

x = [ pt1(1) , pt2(1)];
y = [ pt1(2) , pt2(2)];

graphicsHandle = line (x,y);

set (graphicsHandle , 'Color' , color);
set (graphicsHandle , 'Linewidth' , width);
endfunction
