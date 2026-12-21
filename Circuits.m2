needsPackage "Matroids";
CalcCircs = (R,phi) ->(
	J := jacobian matrix{phi};
	d := numgens R;
    	Jz := sub(J, matrix{apply(d, i -> 1 + random 1000000)});
    	Jz = sub(Jz, QQ);
    	print("Posto da jacobiana: " | toString rank Jz);
    	
    	M:= matroid Jz
    	circs := apply(circuits M, c->  sort toList c);
    	if #circs == 0 then print("No circuit")
    	else print("Number of circuits: " | toString(#circs));
    	circs
    	);
);

-- Eliminacao
Elim = (circs, phi, R) -> (
    d := numgens R;
    apply(#circs, i ->(
    	C := circs#i;
    	k :=#C
    	
    	T := QQ[tt_1..tt_d, x_1..x_k, MonomialOrder => Eliminate d];
    	psi := map(T, R, take(gens T, d));
    	
    	I := ideal apply(k, j -> T_(d+j) - psi(phi#(C#j)));
    	));
    	G:= flatten entries selectInSubring(1, gens gb I);
    	G
);

-- teste
R = QQ[t_1..t_4];
phi = ??
C = CalcCircs(P, R);
Grob = Elim(C, phi, R);
allPolys = flatten apply(Grob, p -> flatten entries gens p#1);
