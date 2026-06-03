from scipy.stats import hypergeom

N = 200
C_vite_employe = 120
C_sans_emploi = 30
n = 3

print("Question 1")

loi_vite_employe = hypergeom(N, C_vite_employe, n)

p1 = loi_vite_employe.pmf(3)
print(f" Cette probabilité est : {p1:.4f}")

loi_sans_emploi = hypergeom(N, C_sans_emploi, n)

p2 = loi_sans_emploi.pmf(1)

print(f" Cette probabilité est : {p2:.4f}")

E = n * C_vite_employe/N
V = E*(N-C_vite_employe)*(N-n)/(N*(N-1))
 
print(f"L'experience et la variance sont respectivement {E:.4f}, {V:.4f}")


p4 = loi_vite_employe.sf(1)

print(f"Cette probabilité est : {p4:.4f}")
