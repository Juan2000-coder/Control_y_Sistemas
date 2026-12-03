function C = coriolis(nu, M)

nu1 = nu(1:3);
nu2 = nu(4:6);

M11 = M(1:3,1:3);
M12 = M(1:3,4:6);
M21 = M(4:6,1:3);
M22 = M(4:6,4:6);

a = M11*nu1 + M12*nu2;
b = M21*nu1 + M22*nu2;

C = [zeros(3), -skew(a);
     -skew(a), -skew(b)];

end

function S = skew(x)

S = [  0,   -x(3),  x(2);
     x(3),      0, -x(1);
    -x(2),   x(1),    0];

end