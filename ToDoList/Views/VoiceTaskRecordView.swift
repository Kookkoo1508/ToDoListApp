//
//  VoiceTaskRecordView.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import SwiftUI
import AVFoundation
import AudioToolbox

struct VoiceTaskRecordView: View {
    @ObservedObject var viewModel: TaskViewModel
    @ObservedObject var recorder = AudioRecorder()
    @State private var transcript: String?
    @State private var navigateToPreview = false
    @Binding var path: NavigationPath
    
    @State private var animatePulse = false
    @State private var recordingStartTime: Date?
    @State private var elapsedSeconds: Int = 0
    @State private var timer: Timer?
    
    var body: some View {
        ZStack {
            // ✅ พื้นหลังเขียวพาสเทล
            Color(red: 0.9, green: 1.0, blue: 0.9)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("กดเพื่อเริ่ม/หยุดการอัดเสียง")
                    .font(.title2.bold())
                    .foregroundColor(.black)
                
                // ✅ แสดงเวลาอัด
                if recorder.isRecording {
                    Text(timeFormatted(elapsedSeconds))
                        .font(.system(size: 24, weight: .semibold, design: .monospaced))
                        .foregroundColor(.gray)
                }
                
                ZStack {
                    // ✅ วงกลมกระพริบ
                    if recorder.isRecording {
                        Circle()
                            .fill(Color.red.opacity(0.3))
                            .frame(width: 120, height: 120)
                            .scaleEffect(animatePulse ? 1.2 : 1.0)
                            .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: animatePulse)
                            .onAppear { animatePulse = true }
                            .onDisappear { animatePulse = false }
                    }
                    
                    Button(action: toggleRecording) {
                        Image(systemName: recorder.isRecording ? "stop.circle.fill" : "mic.circle.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundColor(recorder.isRecording ? .red : .blue)
                    }
                }
                
                Spacer()
            }
            .padding(.top, 80)
            .padding(.bottom, 40)
            .padding(.horizontal)
        }
//        .navigationTitle("บันทึกเสียง")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("บันทึกเสียง")
                    .font(.headline)
                    .foregroundColor(.black)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func toggleRecording() {
        let soundId: SystemSoundID = recorder.isRecording ? 1103 : 1106
        AudioServicesPlaySystemSound(soundId)
        
        if recorder.isRecording {
            recorder.stopRecording()
            stopTimer()
            transcribe()
        } else {
            recorder.startRecording()
            startTimer()
        }
    }
    
    func startTimer() {
        recordingStartTime = Date()
        elapsedSeconds = 0
        
        timer = Timer(timeInterval: 1.0, repeats: true) { _ in
            Task { @MainActor in
                if let start = recordingStartTime {
                    elapsedSeconds = Int(Date().timeIntervalSince(start))
                }
            }
        }
        if let timer = timer {
            RunLoop.main.add(timer, forMode: .common)
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
        recordingStartTime = nil
    }

    func timeFormatted(_ totalSeconds: Int) -> String {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    func transcribe() {
        guard let fileURL = recorder.getRecordedFileURL() else { return }
        
        Task {
            if let text = await uploadAudioToWhisper(fileURL: fileURL) {
                transcript = text
                navigateToPreview = true
                path.append(Route.preview(transcript: text))
            }
        }
    }
}



#Preview {
    VoiceTaskRecordView(viewModel: TaskViewModel(), path: .constant(NavigationPath()))
}
