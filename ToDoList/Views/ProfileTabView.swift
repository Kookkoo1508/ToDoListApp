import SwiftUI
import FirebaseAuth
import PhotosUI

struct ProfileTabView: View {
    @StateObject var viewModel = ProfileViewViewModel()
    @State private var imageItem: PhotosPickerItem?
    var onLogout: () -> Void
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.9, green: 1.0, blue: 0.9) // พื้นหลังเขียวพาสเทล
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // MARK: - Profile Header
                        VStack(spacing: 12) {
                            // รูปโปรไฟล์
                            if let url = viewModel.profileImageURL {
                                AsyncImage(url: url) { phase in
                                    switch phase {
                                    case .empty:
                                        ProgressView()
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    case .failure:
                                        Image(systemName: "person.crop.circle.badge.exclam")
                                            .resizable()
                                            .scaledToFit()
                                            .foregroundColor(.gray)
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .frame(width: 100, height: 100)
                                .clipShape(Circle())
                            } else {
                                Image(systemName: "person.crop.circle.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 100, height: 100)
                                    .foregroundColor(.blue)
                            }
                            
                            // PhotosPicker (เฉพาะ non-Google users)
                            if !viewModel.isGoogleSignInUser {
                                PhotosPicker(
                                    selection: $imageItem,
                                    matching: .images,
                                    photoLibrary: .shared()
                                ) {
                                    Text("เลือกรูปโปรไฟล์")
                                        .font(.caption)
                                        .foregroundColor(.blue)
                                }
                                .onChange(of: imageItem) {
                                    guard let imageItem else { return }
                                    Task {
                                        do {
                                            if let data = try await imageItem.loadTransferable(type: Data.self) {
                                                await viewModel.uploadProfileImage(photoData: data)
                                            }
                                        } catch {
                                            print("โหลดรูปไม่สำเร็จ: \(error)")
                                        }
                                    }
                                }
                            }
                            
                            // ชื่อผู้ใช้ + ข้อมูล
                            if viewModel.isLoading {
                                ProgressView("กำลังโหลดข้อมูล...")
                            } else if let user = viewModel.user {
                                Text(user.name)
                                    .font(.title2)
                                    .bold()
                                
                                let joinDate = Date(timeIntervalSince1970: user.Joind)
                                let joinDateString = joinDate.formatted(
                                    .dateTime
                                        .locale(Locale(identifier: "th_TH"))
                                        .year().month().day()
                                )
                                
                                ProfileCardView(
                                    title: user.email,
                                    content: "เข้าร่วมเมื่อ \(joinDateString)"
                                )
                            } else {
                                Text(viewModel.errorMessage)
                                    .foregroundColor(.red)
                            }
                        }
                        .padding(.top, 30)
                        
                        // MARK: - Action Buttons
                        VStack(spacing: 16) {
                            if !viewModel.isGoogleSignInUser {
                                NavigateLinkRow(
                                    icon: "pencil",
                                    title: "Edit Profile",
                                    destination: EditProfileView(viewModel: viewModel)
                                )
                                
                                NavigateLinkRow(
                                    icon: "lock.shield",
                                    title: "Change Password",
                                    destination: ChangePasswordView()
                                )
                            }
                            
                            Button(role: .destructive) {
                                try? Auth.auth().signOut()
                                onLogout()
                            } label: {
                                Label("ออกจากระบบ", systemImage: "arrowshape.turn.up.left")
                                    .foregroundColor(.red)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }
                        }
                        .frame(maxWidth: 300)
                        .padding()
                        .background(Color.white.opacity(0.95))
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 2)
                        
                        Spacer(minLength: 20) // ช่วยให้ไม่ลอยกลางจอ
                    }
                    .padding(.horizontal)
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("บัญชีของคุณ")
                        .font(.headline)
                        .foregroundColor(.black)
                }
            }
        }
    }
}

#Preview {
    ProfileTabView(onLogout: {})
}
