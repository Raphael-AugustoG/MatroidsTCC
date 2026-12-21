Grobner = (R,I) ->(
	-- I is an ideal in ring R.
	G := gens gb I;
	print flatten entries G;
	G
	);

--teste
n = 2;
R = QQ[x_1..x_n];
I = ideal(x_1-x_2^2, x_1*x_2);
Grobner(R,I);

