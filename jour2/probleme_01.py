import numpy as np
import sympy as sp

# Definisons la variable z et le polynome P

z = sp.symbols('z')
P = z**3 - (4-11*sp.I)*z**2 -(22 + 30*sp.I)*z + 68 + 54*sp.I

#Section A: Resolution d"équation

#Question 1 verification
zo = 2 + sp.I
est_solution = np.isclose(complex(P.subs(z, zo)), 0)
print("question 1 : ", est_solution)

print("#Question 2 ")

solutions = sp.solve(P)

print("Les solutions de l'equation sont :", solutions)

print("Question 3")

solutions = sorted(solutions, key=lambda x: sp.im(x))

zC, zB, zA = solutions

print("Les affixes des points A, B et sont respectivement : ", zA, zB, zC)

print("Section B")

print("Question 4")

print(" Puisque  D est l’image de C par la translation de vecteur AB alors zD = 2zC - zB")

zD = 2*zC - zB
print("L'affixe de D est : ", zD)

print('question 5')

def distance(pt1, pt2):
    return sp.Abs(pt1 - pt2)

AB = distance(zA, zB)
AC = distance(zA, zC)
BC = distance(zB, zC)
est_rectangle = (np.isclose(AB**2 + AC**2 - BC**2, 0) 
                 or np.isclose(AB**2 + BC**2 - AC**2, 0)
                 or np.isclose(BC**2 + AC**2 - BC**2, 0))

print("le triangle est il rectangle ? ", est_rectangle)

print("Question 6")

print("Etant donné que B, C et D sont alignés le quadrilatere ABCD reviens au triangle ABD")

def aire(a, b, c):
    return 0.5 * sp.Abs(sp.im((a-b)*sp.conjugate(a-c)))

aire_ABCD = aire(zA, zB, zD)

print(f"L'aire du quadrilatere ABCD est donc : {aire_ABCD:.2f}")
Revise le Jour 3
