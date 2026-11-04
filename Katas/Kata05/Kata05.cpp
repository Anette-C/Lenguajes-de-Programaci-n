#include <iostream>
#include <cmath>
#include <vector>
using namespace std;

struct Punto {
    double x;
    double y;   
};

double distancia_al_origen(const Punto& p) {
return std::sqrt(p.x * p.x + p.y * p.y);
}
// Precondición: v no está vacío.
Punto mas_lejano(const std::vector<Punto>& v) {
Punto lejano = v[0];
for (size_t i = 1; i < v.size(); i++) {
if (distancia_al_origen(v[i]) > distancia_al_origen(lejano)) {
lejano = v[i];
}
}
return lejano;
}