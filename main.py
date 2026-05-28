def algoritmo():
    acumulador = 0
    
    for i in range(1, 6):
        acumulador += i
        print(block_text := f"Se suma {i}. Acumulador = {acumulador}")
        
        if i % 2 == 0:
            acumulador *= 2
            print(f" i es par. Se multiplica por 2. Acumulador = {acumulador}")

    return acumulador

if __name__ == "__main__":
    resultado = algoritmo()
    print(f"\nResultado final: {resultado}")