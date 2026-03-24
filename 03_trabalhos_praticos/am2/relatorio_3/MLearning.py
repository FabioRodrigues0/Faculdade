import numpy as np

def f(x, y):
    """A função original."""
    return x**2 + x*y + y**2 + np.exp(x)

def derivada_parcial_x_numerica(x, y, h=1e-7):
    """Calcula a derivada parcial em relação a x 
    usando o quociente incremental."""
    
    f_atual = f(x, y)
    f_proximo = f(x + h, y)
    return (f_proximo - f_atual) / h

def derivada_parcial_x_analitica(x, y):
    """A derivada exata: 2x + y + e^x."""
    return 2*x + y + np.exp(x)

# --- Teste em um ponto específico ---
ponto_x = 1
ponto_y = 2

aprox = derivada_parcial_x_numerica(ponto_x, ponto_y)
exata = derivada_parcial_x_analitica(ponto_x, ponto_y)

print(f"Ponto avaliado: (x={ponto_x}, y={ponto_y})")
print(f"Resultado Numérico (h=1e-7): {aprox:.10f}")
print(f"Resultado Analítico (Exato): {exata:.10f}")
print(f"Erro de Aproximação: {abs(exata - aprox):.10e}")