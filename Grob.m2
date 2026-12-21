Grobner = (R,I) ->(
	-- I is an ideal in ring R.
	G := gens gb I;
	print fltten entries G;
	G
	);

--teste
n= 5
R = QQ[x_1..x_n];
I = apply(subsets(5,2), S -> det M_S);
Grobner(R,I)

