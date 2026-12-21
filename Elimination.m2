Elim = (R,phi,n) ->(
	-- R is a ring; phi is a parametrization; m is the number os variables eliminated.
	I := ideal apply(n, i -> x_(i+1) - phi#i);
	G := gens gb I;
	J := selectInSubring(1,G);
	J = flatten entries J;
        J
	);

-- teste
m = 2;
n = 4;

R = QQ[t_1..t_m, x_1..x_n, MonomialOrder => Eliminate m];
phi = {t_1,t_2,t_1^2+t_2^2,t_1*t_2}
Ger = Elim(R,phi,n);
print("Ger = " | toString(set Ger));