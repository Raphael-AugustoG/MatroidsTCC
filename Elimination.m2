Elim = (R,phi,m) ->(
	-- phi is a parametrization; R is a ring; m is the number os variables eliminated.
	I := ideal apply(n, i -> x_(i+1) - P#i);
	G := gens gb I;
	J := selectInSubring(1,G);
	print flatten entires J;
	);

-- teste
m = 10;
n = 10;

R = QQ[t_1..t_m, x_1..x_n, MonomialOrder => Eliminate m];
phi = ???
