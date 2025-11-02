// Quick test program to verify SHA256 hashing
#include <iostream>
#include <iomanip>
#include <sstream>
#include <openssl/sha.h>

std::string hashPassword(const std::string& password) {
    unsigned char hash[SHA256_DIGEST_LENGTH];
    SHA256(reinterpret_cast<const unsigned char*>(password.c_str()), 
           password.length(), hash);
    
    std::ostringstream oss;
    for (int i = 0; i < SHA256_DIGEST_LENGTH; ++i) {
        oss << std::hex << std::setw(2) << std::setfill('0') 
            << static_cast<int>(hash[i]);
    }
    
    return oss.str();
}

int main() {
    std::string password = "Admin@123";
    std::string hash = hashPassword(password);
    
    std::cout << "Password: " << password << std::endl;
    std::cout << "SHA256 Hash: " << hash << std::endl;
    std::cout << std::endl;
    std::cout << "Expected: e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7" << std::endl;
    std::cout << "Match: " << (hash == "e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7" ? "YES" : "NO") << std::endl;
    
    return 0;
}
