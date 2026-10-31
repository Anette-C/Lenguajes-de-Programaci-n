#include <iostream>
#include <cmath>
using namespace std;

struct punto {
    double x;
    double y;   
};

double distancia(const punto& p1, const punto& p2) {
    double dx = p2.x - p1.x;
    double dy = p2.y - p1.y;
    return sqrt(dx * dx + dy * dy);
}