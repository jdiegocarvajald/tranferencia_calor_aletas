# -*- coding: utf-8 -*-
"""
Created on Wed May 15 23:40:44 2024

@author: Diego
"""

import sympy as sp


h, k, dx, T_infinity, T_mn_i, T_mmn_i, T_mnn_i, rho, cp, dt, T_mn_ii, tau, T_mnk_i, T_mkn_i, alpha, T_base = sp.symbols(' h k dx T_infinity T_mn_i T_mmn_i T_mnn_i rho cp dt T_mn_ii tau T_mnk_i T_mkn alpha T_base')

nodos = 6

#NODO TIPO 1

Q_arriba_1 = h*(dx/2)*(1.5*dx)*(T_infinity-T_mn_i)
Q_abajo_1 =  k*(dx/2)*(1.5*dx)*(T_mmn_i-T_mn_i)/dx
Q_izquierda_1 =  h*(dx/2)*(1.5*dx)*(T_infinity-T_mn_i)
Q_derecha_1 =  k*(dx/2)*(1.5*dx)*(T_mnn_i-T_mn_i)/dx
Q_front_1 =  h*(dx/2)*(dx/2)*(T_infinity-T_mn_i)
Q_post_1 =  h*(dx/2)*(dx/2)*(T_infinity-T_mn_i)
V_1 = (dx/2) * (dx/2) * (1.5*dx)
sol_1 = rho * V_1 * cp * ((T_mn_ii-T_mn_i)/dt)
fact_1 = 4/(k*1.5*dx)

#NODO TIPO 2

Q_arriba_2 = h*dx*(1.5*dx)*(T_infinity-T_mn_i)
Q_abajo_2 = k*dx*(1.5*dx)*(T_mmn_i-T_mn_i)/dx
Q_izquierda_2 = k*(dx/2)*(1.5*dx)*(T_mnk_i-T_mn_i)/dx
Q_derecha_2 = k*(dx/2)*(1.5*dx)*(T_mnn_i-T_mn_i)/dx
Q_front_2 = h*dx*(dx/2)*(T_infinity-T_mn_i)
Q_post_2 = h*dx*(dx/2)*(T_infinity-T_mn_i)
V_2 = dx*(dx/2)*(1.5*dx)
sol_2 = rho*V_2*cp*((T_mn_ii-T_mn_i)/dt)
fact_2 = 4/(3*k*dx)

#NODO TIPO 3

Q_arriba_3 = k*dx*(1.5*dx)*(T_mkn_i - T_mn_i)/dx
Q_abajo_3 = k*dx*(1.5*dx)*(T_mmn_i - T_mn_i)/dx
Q_izquierda_3 = k*dx*(1.5*dx)*(T_mnk_i - T_mn_i)/dx
Q_derecha_3 = k*dx*(1.5*dx)*(T_mnn_i - T_mn_i)/dx
Q_front_3 = h*dx*dx*(T_infinity-T_mn_i)
Q_post_3 = h*dx*dx*(T_infinity-T_mn_i)
V_3 = dx*dx*(1.5*dx)
sol_3 = rho*V_3*cp*((T_mn_ii-T_mn_i)/dt)
fact_3 = 2/(3*dx*k)

#NODO TIPO 4

Q_arriba_4 = k*(dx/2)*(1.5*dx)*(T_mkn_i-T_mn_i)/dx
Q_abajo_4 = 0
Q_izquierda_4 = h*(dx/2)*(1.5*dx)*(T_infinity-T_mn_i)
Q_derecha_4 = k*(dx/2)*(1.5*dx)*(T_mnn_i-T_mn_i)/dx
Q_front_4 = h*(dx/2)*(dx/2)*(T_infinity-T_mn_i)
Q_post_4 = h*(dx/2)*(dx/2)*(T_infinity-T_mn_i)
V_4 = (dx/2)*(dx/2)*(1.5*dx)
sol_4 = rho*V_4*cp*((T_mn_ii-T_mn_i)/dt)
fact_4 = 8/(k*dx*3)

#NODO TIPO 5

Q_arriba_5 = k*dx*(1.5*dx)*(T_mkn_i-T_mn_i)/dx
Q_abajo_5 = 0
Q_izquierda_5 = k*(dx/2)*(1.5*dx)*(T_mnk_i-T_mn_i)/dx
Q_derecha_5 = k*(dx/2)*(1.5*dx)*(T_mnn_i-T_mn_i)/dx
Q_front_5 = h*dx*(dx/2)*(T_infinity-T_mn_i)
Q_post_5 = h*dx*(dx/2)*(T_infinity-T_mn_i)
V_5 = dx*(dx/2)*(1.5*dx)
sol_5 = rho*V_5*cp*((T_mn_ii-T_mn_i)/dt)
fact_5 = 4/(3*k*dx)

#NODO TIPO 6

Q_arriba_6 = (k*(dx/2)*(1.5*dx)*(T_mkn_i-T_mn_i)/dx) + (h*(dx/2)*(1.5*dx)*(T_infinity-T_mn_i))
Q_abajo_6 = k*dx*(1.5*dx)*(T_mmn_i-T_mn_i)/dx
Q_izquierda_6 = k*dx*(1.5*dx)*(T_mnk_i-T_mn_i)/dx
Q_derecha_6 = (k*(dx/2)*(1.5*dx)*(T_mnn_i-T_mn_i)/dx) + (h*(dx/2)*(1.5*dx)*(T_infinity-T_mn_i))
Q_front_6 = h*((dx*dx)-((dx/2)*(dx/2)))*(T_infinity-T_mn_i)
Q_post_6 = h*((dx*dx)-((dx/2)*(dx/2)))*(T_infinity-T_mn_i)
V_6 = ((dx*dx)-((dx/2)*(dx/2)))*(1.5*dx)
sol_6 = rho*V_6*cp*((T_mn_ii-T_mn_i)/dt)
fact_6 = 8/(9*k*dx)

V_nodos = [V_1, V_2, V_3, V_4, V_5, V_6]

eq_transfer = {'Q_arriba': [Q_arriba_1, Q_arriba_2, Q_arriba_3, Q_arriba_4, Q_arriba_5, Q_arriba_6],
               'Q_abajo': [Q_abajo_1, Q_abajo_2, Q_abajo_3, Q_abajo_4, Q_abajo_5, Q_abajo_6],
               'Q_izquierda': [Q_izquierda_1, Q_izquierda_2, Q_izquierda_3, Q_izquierda_4, Q_izquierda_5, Q_izquierda_6],
               'Q_derecha': [Q_derecha_1, Q_derecha_2, Q_derecha_3, Q_derecha_4, Q_derecha_5, Q_derecha_6],
               'Q_front' : [Q_front_1, Q_front_2, Q_front_3, Q_front_4, Q_front_5, Q_front_6],
               'Q_post' : [Q_post_1, Q_post_2, Q_post_3, Q_post_4, Q_post_5, Q_post_6],
               'solv': [sol_1, sol_2, sol_3, sol_4, sol_5, sol_6],
               'fact': [fact_1, fact_2, fact_3, fact_4, fact_5, fact_6]
               }
o = 0
T_mn_ii_ls = []
nodo_eq_1_ls = []
criterio_tau_ls = []
criterio_dt_ls = []
while o <= nodos-1:
    
    Q_arriba = eq_transfer['Q_arriba']
    Q_abajo = eq_transfer['Q_abajo']
    Q_izquierda = eq_transfer['Q_izquierda']
    Q_derecha = eq_transfer['Q_derecha']
    Q_front = eq_transfer['Q_front']
    Q_post = eq_transfer['Q_post']
    solv = eq_transfer['solv']
    fact = eq_transfer['fact']
    
    nodo_eq_1 = sp.Eq(solv[o]*fact[o], fact[o]*(Q_arriba[o] + Q_abajo[o] + Q_izquierda[o] + Q_derecha[o] + Q_front[o] + Q_post[o]))
    nodo_eq_2 = sp.Eq((T_mn_ii-T_mn_i)/tau, fact[o]*(Q_arriba[o] + Q_abajo[o] + Q_izquierda[o] + Q_derecha[o] + Q_front[o] + Q_post[o]))
    nodo_eq_3 = sp.solve(nodo_eq_2, T_mn_ii)[0]
    T_mn_ii_ = sp.expand(nodo_eq_3)
    T_mn_ii = T_mn_ii_.collect(T_mn_i)
    
    T_mn_ii_ls.append(T_mn_ii)  # Ecuación que va para matlab  
    nodo_eq_1_ls.append(nodo_eq_1) #Para verificar que el factor si funcionó
    
    #Para criterio de estabilidad
    
    criterio = sum([termino for termino in T_mn_ii.as_ordered_terms() if T_mn_i in termino.args]) 
    criterio_1 = criterio/T_mn_i
    criterio_2 = criterio_1.subs(tau, (alpha*dt)/(dx**2))
    tau_crit = sp.solve(criterio_1, tau)[0]
    dt_crit = sp.solve(criterio_2, dt)[0]
    criterio_tau_ls.append(tau_crit)    #Criterio de estabilidad para Tau
    criterio_dt_ls.append(dt_crit)      #Criterio de estabilidad para dt
    
    o = o+1
 
# VALORES DE LAS VARIABLES

dx_value = 0.001

# Propiedades de los materiales (Aluminio, Cobres, Acero)

rho_values = [2702, 8933, 7832]
k_values = [237, 401, 63.09]
alpha_values = [9.7e-5, 1.17e-4, 1.88e-5]
cp_values = [903, 385, 434]

#Gases a evaluar (gas, agua)

h_values = [200, 1000]

criterio_dt_results = []
V_nodos_results = []

for h_val in h_values:
    for rho_val, k_val, alpha_val, cp_val in zip(rho_values, k_values, alpha_values, cp_values):

        valores = {
            dx: dx_value,
            h: h_val,
            rho: rho_val,
            k: k_val,
            alpha: alpha_val,
            cp: cp_val
        }
        for expr in criterio_dt_ls:
            expr_evaluada = expr.subs(valores)
            criterio_dt_results.append(float(expr_evaluada.evalf())) # Produce resultados en el orden: gas, 6 nodos aluminio, 6 nodos cobre, 6 nodos acero. Luego lo mismo pero para el agua


for u in V_nodos:
    V_nodos_eval = u.subs({dx: dx_value})
    V_nodos_results.append(float(V_nodos_eval.evalf()))
        


