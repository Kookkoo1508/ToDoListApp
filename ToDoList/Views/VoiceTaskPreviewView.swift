//
//  VoiceTaskPreviewView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI

struct VoiceTaskPreviewView: View {
    
    @Binding var path: NavigationPath
    @Binding var shouldRefreshTasks: Bool
    @Binding var dueDate: Date
    
    @ObservedObject var viewModel: TaskViewModel = TaskViewModel()
    
    @State private var editedTranscript: String
    @State private var shouldNotify: Bool = true
    @State private var notifyBeforeMinutes: Int = 15
    
    init(transcript: String, viewModel: TaskViewModel = TaskViewModel(), path: Binding<NavigationPath>, dueDate: Binding<Date>, shouldRefreshTasks: Binding<Bool>) {
        self._editedTranscript = State(initialValue: transcript)
        self._path = path
        self._dueDate = dueDate
        self._shouldRefreshTasks = shouldRefreshTasks
        self.viewModel = viewModel
        
        let attributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.black
        ]
        UISegmentedControl.appearance().setTitleTextAttributes(attributes, for: .normal)
        UISegmentedControl.appearance().setTitleTextAttributes(attributes, for: .selected)
        
        // เปลี่ยนสีพื้นหลังของ segment ที่ถูกเลือก
        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor.systemTeal
    }
    
    var body: some View {
        ScrollView {
            ZStack {
//                Color(red: 0.87, green: 0.95, blue: 0.87) // เขียวพาสเทล
//                    .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    // 🔤 หัวเรื่อง
                    Text("📝 ข้อความที่ได้จากเสียง")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundColor(.black)
                    
                    // ✍️ TextEditor
                    TextEditor(text: $editedTranscript)
                        .padding()
                        .frame(height: 150)
                        .background(Color(red: 0.95, green: 0.98, blue: 1.0)) // ฟ้าพาสเทล
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.15))
                        )
                        .shadow(color: .gray.opacity(0.05), radius: 2, x: 0, y: 1)
                    
                    // 📅 ตั้งเวลา
                    VStack(alignment: .leading, spacing: 4) {
                        DateSelectorView(selectedDate: $dueDate, onlyTime: true)
                    }
                    
                    // 🔔 Toggle เตือน
                    Toggle("🔔 แจ้งเตือนล่วงหน้า", isOn: $shouldNotify)
                        .toggleStyle(SwitchToggleStyle(tint: .orange))
                        .foregroundColor(.black)
                    
                    // ⏱ Picker
                    if shouldNotify {
                        Picker("เตือนก่อนล่วงหน้า", selection: $notifyBeforeMinutes) {
                            Text("5 นาที").tag(5)
                            Text("10 นาที").tag(10)
                            Text("15 นาที").tag(15)
                            Text("30 นาที").tag(30)
                        }
                        .pickerStyle(.segmented)
                        .foregroundColor(.black)
                        .tint(.black)
                        .padding(.horizontal)
                    }
                    
                    // ➕ ปุ่มเพิ่ม Task
                    Button(action: {
                        viewModel.addTask(
                            from: editedTranscript,
                            dueDate: dueDate,
                            shouldNotify: shouldNotify,
                            notifyBeforeMinutes: notifyBeforeMinutes
                        )
                        shouldRefreshTasks = true
                        path.removeLast(path.count)
                    }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("เพิ่ม Task")
                                .fontWeight(.bold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                        .shadow(color: .gray.opacity(0.3), radius: 4, x: 0, y: 2)
                    }
                }
                .padding()
            }
        }
//        .navigationTitle("บันทึกงานจากเสียง")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("บันทึกจากเสียง")
                    .font(.headline)
                    .foregroundColor(.black)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .background(
            Color(red: 0.87, green: 0.95, blue: 0.87)
                .ignoresSafeArea()
        )
    }
}

struct VoiceTaskPreviewView_Previews: PreviewProvider {
    struct Container: View {
        @State var dueDate = Date()
        
        var body: some View {
            VoiceTaskPreviewView(
                transcript: "ไปตลาดซื้อของ",
                path: .constant(NavigationPath()),
                dueDate: $dueDate,
                shouldRefreshTasks: .constant(false),
            )
        }
    }
    
    static var previews: some View {
        Container()
    }
}
