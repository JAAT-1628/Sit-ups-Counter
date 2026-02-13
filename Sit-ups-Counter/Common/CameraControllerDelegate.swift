import AVFoundation
import Vision
import UIKit

protocol CameraControllerDelegate: AnyObject {
    func didUpdateCount(_ count: Int)
}

final class CameraController: NSObject {
    
    // MARK: - Public
    
    weak var delegate: CameraControllerDelegate?
    
    let session = AVCaptureSession()
    
    // MARK: - Private
    
    private let videoOutput = AVCaptureVideoDataOutput()
    private let sessionQueue = DispatchQueue(label: "camera.session.queue")
    private var poseRequest = VNDetectHumanBodyPoseRequest()
    
    private var sitUpCount = 0
    private var isUpPosition = false
    
    private let movementThreshold: CGFloat = 0.05
    
    // MARK: - Init
    
    override init() {
        super.init()
        configureSession()
    }
    
    // MARK: - Session Configuration
    
    private func configureSession() {
        session.beginConfiguration()
        session.sessionPreset = .high
        
        guard let camera = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video,
                                                   position: .front),
              let input = try? AVCaptureDeviceInput(device: camera),
              session.canAddInput(input) else {
            return
        }
        
        session.addInput(input)
        
        if session.canAddOutput(videoOutput) {
            videoOutput.setSampleBufferDelegate(self, queue: sessionQueue)
            videoOutput.alwaysDiscardsLateVideoFrames = true
            session.addOutput(videoOutput)
        }
        
        session.commitConfiguration()
    }
    
    // MARK: - Public Control
    
    func start() {
        sessionQueue.async {
            if !self.session.isRunning {
                self.session.startRunning()
            }
        }
    }
    
    func stop() {
        sessionQueue.async {
            if self.session.isRunning {
                self.session.stopRunning()
            }
        }
    }
    
    func resetCounter() {
        sitUpCount = 0
        isUpPosition = false
        DispatchQueue.main.async {
            self.delegate?.didUpdateCount(0)
        }
    }
}