problema(Solve) :-
    Solve = festa(_,_,_,_,_),
    membro(A, Solve),
    comida(A, suspiro),
    estado(A, alagoas),
    direita(B, C, Solve),
    idade(B, 11),
    vestido(C, azul),
    terceiro(D, Solve),
    filho(D, luiz),
    lado(E, F, Solve),
    nome(E, luciana),
    filho(F, tales),
    ext_esquerda(G, H, Solve),
    vestido(G, verde),
    estado(H, bahia),
    segundo(I, Solve),
    comida(I, cuzcuz),
    membro(J, Solve),
    nome(J, luciana),
    idade(J, 10),
    ext_direita(K, L, Solve),
    filho(K, roberto),
    comida(L, suspiro),
    ext_esquerda(M, N, Solve),
    nome(M, valentina),
    nome(N, eduarda),
    lado(O, P, Solve),
    vestido(O, azul),
    idade(P, 9),
    ext_esquerda(AI, AJ, Solve),
    comida(AI, arroz_doce),
    estado(AJ, alagoas),
    direita(Q, R, Solve),
    idade(Q, 8),
    vestido(R, verde),
    ext_esquerda(S, T, Solve),
    filho(S, francisco),
    filho(T, luiz),
    ext_esquerda(U, V, Solve),
    vestido(U, amarelo),
    idade(V, 11),
    lado(W, X, Solve),
    nome(W, fatima),
    estado(X, alagoas),
    ext_esquerda(Y, Z, Solve),
    estado(Y, ceara),
    estado(Z, sergipe),
    membro(AA, Solve),
    filho(AA, roberto),
    comida(AA, pamonha),
    lado(AB, AC, Solve),
    vestido(AB, vermelho),
    estado(AC, sergipe),
    terceiro(AD, Solve),
    nome(AD, valentina),
    direita(AE, AF, Solve),
    filho(AE, jose),
    vestido(AF, verde),
    membro(AG, Solve),
    vestido(AG, branco),
    membro(AH, Solve),
    nome(AH, maria),
    membro(AM, Solve),
    idade(AM, 7),
    membro(AK, Solve),
    comida(AK, pe_de_molqeue),
    membro(AL, Solve),
    estado(AL, paraiba).

vestido(mae(X,_,_,_,_,_), X).
nome(mae(_,X,_,_,_,_), X).
filho(mae(_,_,X,_,_,_), X).
idade(mae(_,_,_,X,_,_), X).
comida(mae(_,_,_,_,X,_), X).
estado(mae(_,_,_,_,_,X), X).

esquerda(A, B, festa(A,B,_,_,_)).
esquerda(A, B, festa(A,_,B,_,_)).
esquerda(A, B, festa(A,_,_,B,_)).
esquerda(A, B, festa(A,_,_,_,B)).
esquerda(A, B, festa(_,A,B,_,_)).
esquerda(A, B, festa(_,A,_,B,_)).
esquerda(A, B, festa(_,A,_,_,B)).
esquerda(A, B, festa(_,_,A,B,_)).
esquerda(A, B, festa(_,_,A,_,B)).
esquerda(A, B, festa(_,_,_,A,B)).

direita(A, B, Solve) :-
    esquerda(B, A, Solve).

ext_esquerda(A, B, festa(A,B,_,_,_)).
ext_esquerda(A, B, festa(_,A,B,_,_)).
ext_esquerda(A, B, festa(_,_,A,B,_)).
ext_esquerda(A, B, festa(_,_,_,A,B)).

ext_direita(A, B, Solve) :-
    ext_esquerda(B, A, Solve).

lado(A, B, Solve) :-
    ext_esquerda(A, B, Solve).

lado(A, B, Solve) :-
    ext_direita(A, B, Solve).

segundo(X, festa(_,X,_,_,_)).
terceiro(X, festa(_,_,X,_,_)).

membro(X, festa(X,_,_,_,_)).
membro(X, festa(_,X,_,_,_)).
membro(X, festa(_,_,X,_,_)).
membro(X, festa(_,_,_,X,_)).
membro(X, festa(_,_,_,_,X)).

