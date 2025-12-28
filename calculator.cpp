#include <iostream>
using namespace std;

int main() {
    char operation;
    double num1, num2;
    
    cout << "=== Basit Hesap Makinesi ===" << endl;
    cout << "Islem seciniz (+, -, *, /): ";
    cin >> operation;
    
    cout << "Birinci sayiyi girin: ";
    cin >> num1;
    
    cout << "Ikinci sayiyi girin: ";
    cin >> num2;
    
    cout << "\nSonuc: ";
    
    switch(operation) {
        case '+':
            cout << num1 << " + " << num2 << " = " << (num1 + num2) << endl;
            break;
        case '-':
            cout << num1 << " - " << num2 << " = " << (num1 - num2) << endl;
            break;
        case '*':
            cout << num1 << " * " << num2 << " = " << (num1 * num2) << endl;
            break;
        case '/':
            if(num2 != 0) {
                cout << num1 << " / " << num2 << " = " << (num1 / num2) << endl;
            } else {
                cout << "Hata! Sifira bolme yapilamaz." << endl;
            }
            break;
        default:
            cout << "Hatali islem! Lutfen +, -, * veya / seciniz." << endl;
            break;
    }
    
    return 0;
}
