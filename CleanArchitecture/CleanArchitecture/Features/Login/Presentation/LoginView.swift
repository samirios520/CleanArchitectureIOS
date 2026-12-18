import SwiftUI

struct LoginView: View {
    @StateObject var viewModel: LoginViewModel

    init(viewModel: @autoclosure @escaping () -> LoginViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel())
    }

    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Text("Welcome back").font(.largeTitle.bold())
            Text("Demo login: emilys / emilyspass")
                .font(.footnote).foregroundStyle(.secondary)

            TextField("Username", text: $viewModel.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding().background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))

            SecureField("Password", text: $viewModel.password)
                .padding().background(.thinMaterial, in: RoundedRectangle(cornerRadius: 12))

            if let error = viewModel.errorMessage {
                Text(error).foregroundStyle(.red).font(.footnote)
            }

            Button {
                Task { await viewModel.login() }
            } label: {
                Group {
                    if viewModel.isLoading { ProgressView() } else { Text("Log in") }
                }
                .frame(maxWidth: .infinity).padding()
            }
            .buttonStyle(.borderedProminent)
            .disabled(viewModel.isLoading)
            Spacer()
        }
        .padding(24)
    }
}
