import SwiftUI
import CoreMotion
import Combine 

final class MotionManager: ObservableObject {

    private var manager = CMMotionManager()

    @Published var offsetX: CGFloat = 0
    @Published var offsetY: CGFloat = 0
    

    var sensitivity: CGFloat = 65

    init() {
        startMotionUpdates()
    }

    func startMotionUpdates() {

        manager.deviceMotionUpdateInterval = 1.0 / 60.0

        if manager.isDeviceMotionAvailable {
            manager.startDeviceMotionUpdates(to: .main) { [weak self] motion, _ in
                guard let self = self, let motion = motion else { return }

                let roll = motion.attitude.roll
                let pitch = motion.attitude.pitch

                let rawX = CGFloat(roll) * self.sensitivity
                let rawY = CGFloat(pitch) * self.sensitivity

                self.offsetX = max(min(rawX, 50), -50)
                self.offsetY = max(min(rawY, 50), -50)
            }
        }
    }
}
