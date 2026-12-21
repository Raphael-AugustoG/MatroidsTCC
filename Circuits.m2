needsPackage "Matroids";
CalcCircs = (R,phi) ->(
	J := jacobian matrix{phi};
	d := numgens R;
    	Jz := sub(J, matrix{apply(d, i -> 1 + random 1000000)});
    	Jz = sub(Jz, QQ);
    	print("Posto da jacobiana: " | toString rank Jz);
    	
    	M:= matroid Jz;
    	circs := apply(circuits M, c->  sort toList c);
    	if #circs == 0 then print("No circuit")
    	else print("Number of circuits: " | toString(#circs));
    	circs
    	);

Elim = (circs, phi, R) -> (
    d := numgens R;

    polys := apply(#circs, i -> (
        C := circs#i;
        k := #C;

        T := QQ[tt_1..tt_d, x_1..x_k,
            MonomialOrder => Eliminate d];
        psi := map(T, R, take(gens T, d));
        I := ideal apply(k, j ->
            T_(d+j) - psi(phi#(C#j))
        );
        G := gens gb I;
        G = selectInSubring(1,G);
        G
    ));
    polys
);
-- teste
R = QQ[t_1..t_2];
phi = {t_1,t_2,t_1^2+t_2^2,t_1*t_2}
C = CalcCircs(R, phi);
allPolys = Elim(C, phi, R);
print allPolys;
