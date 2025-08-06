//
//  AudioRecorder.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 1/8/2568 BE.
//
import AVFoundation

class AudioRecorder: NSObject, ObservableObject {
    @Published var isRecording = false
    var audioRecorder: AVAudioRecorder?
    var audioFilename: URL?
    
    func startRecording() {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default)
            try audioSession.setActive(true)
            
            let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            audioFilename = documents.appendingPathComponent("recording.m4a")
            
            let settings = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 12000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            audioRecorder = try AVAudioRecorder(url: audioFilename!, settings: settings)
            audioRecorder?.record()
            isRecording = true
            
        } catch {
            print("Failed to start recording: \(error.localizedDescription)")
        }
    }
    
    func stopRecording() {
        audioRecorder?.stop()
        isRecording = false
    }
    
    func getRecordedFileURL() -> URL? {
        return audioFilename
    }
}
