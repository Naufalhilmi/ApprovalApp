//
//  loginViewModel.swift
//  approvalChecker
//
//  Created by Naufal Hilmi on 23/02/26.
//

final class LoginViewModel: BaseViewModel {

    func login(
        email: String,
        password: String,
        success: @escaping () -> Void
    ) {
        onLoading?(true)

        let params = [
            "email": email,
            "password": password
        ]

        APIClient.shared.request(
            endpoint: .login,
            parameters: params
        ) { (result: Result<LoginResponse, Error>) in

            self.onLoading?(false)

            switch result {
            case .success:
                success()
            case .failure:
                self.onError?("Login gagal")
            }
        }
    }
}
