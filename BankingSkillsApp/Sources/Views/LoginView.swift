import SwiftUI

struct LoginView: View {
    @EnvironmentObject private var sessionViewModel: SessionViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()

                VStack(spacing: 8) {
                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.blue)
                    Text("Banking Skills")
                        .font(.largeTitle.bold())
                }

                VStack(spacing: 12) {
                    TextField("Username", text: $sessionViewModel.username)
                        .textContentType(.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8))

                    SecureField("Password", text: $sessionViewModel.password)
                        .textContentType(.password)
                        .padding()
                        .background(Color(.secondarySystemBackground), in: RoundedRectangle(cornerRadius: 8))
                }

                if let errorMessage = sessionViewModel.errorMessage {
                    Text(errorMessage)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button {
                    sessionViewModel.signIn()
                } label: {
                    if sessionViewModel.isLoading {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else {
                        Label("Sign In", systemImage: "person.crop.circle.badge.checkmark")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(sessionViewModel.isLoading)

                UIKitSecurityBadge()
                    .frame(height: 54)

                Spacer()
            }
            .padding(24)
        }
    }
}
