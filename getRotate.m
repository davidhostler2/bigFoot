function R = getRotate (batTheta)

R = [ cos(batTheta), -sin(batTheta), 0; ...
      sin(batTheta), cos(batTheta), 0; ...
      0,             0,             1;];

endfunction
