//
//  LoginViewModel.swift
//  Recipes
//
//  Created by Артём Лёвин on 07-12-2025.
//

import Foundation
import FirebaseAuth
internal import Combine

class LoginViewModel : ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var errorMessage: String = ""
    
    func login() {
        guard validate() else {
            return
        }
        
        Auth.auth().signIn(withEmail: self.email, password: self.password) { (result, error) in
            if error != nil {
                self.errorMessage = "Error logging in"
            }
        }
    }
    
    func validate() -> Bool {
        errorMessage = ""
        
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty  else {
            errorMessage = "Please enter email and password"
            return false
        }
        
        return true
    }
    
}
