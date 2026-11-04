#include <iostream>
#include <vector>
#include <string>

// ==========================================
// VERSIÓN A: un contador es un número
// ==========================================
namespace VersionA {
    
    struct Contador { int n; };

    Contador contador_nuevo() { 
        return Contador{0}; 
    }

    Contador contador_inc(const Contador& c) { 
        return Contador{c.n + 1}; 
    }

    int contador_valor(const Contador& c) { 
        return c.n; 
    }

    // El Cliente para la Versión A
    Contador contar_hasta(int n) {
        if (n == 0) {
            return contador_nuevo();
        } else {
            return contador_inc(contar_hasta(n - 1));
        }
    }
}

// ==========================================
// VERSIÓN B: un contador es un vector de marcas
// ==========================================
namespace VersionB {
    
    struct Contador { std::vector<std::string> marcas; };

    Contador contador_nuevo() { 
        return Contador{}; 
    }

    Contador contador_inc(const Contador& c) {
        Contador nuevo = c;
        nuevo.marcas.push_back("x");
        return nuevo;
    }

    int contador_valor(const Contador& c) {
        return static_cast<int>(c.marcas.size());
    }

    // El Cliente para la Versión B (El código es idéntico al de A)
    Contador contar_hasta(int n) {
        if (n == 0) {
            return contador_nuevo();
        } else {
            return contador_inc(contar_hasta(n - 1));
        }
    }
}

// ==========================================
// FUNCIÓN PRINCIPAL
// ==========================================
int main() {
    // Comprobación de ambas versiones en la misma ejecución
    std::cout << "Resultado Versión A: " 
              << VersionA::contador_valor(VersionA::contar_hasta(5)) << std::endl;
              
    std::cout << "Resultado Versión B: " 
              << VersionB::contador_valor(VersionB::contar_hasta(5)) << std::endl;
              
    return 0;
}