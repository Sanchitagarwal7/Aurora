import SwiftUI
import AppKit
import CoreImage

enum ColorExtractor {

    static func dominantColor(from image: NSImage) -> Color {

        guard
            let tiffData = image.tiffRepresentation,
            let ciImage = CIImage(data: tiffData)
        else {
            return .blue
        }

        let extent = ciImage.extent

        guard let filter = CIFilter(
            name: "CIAreaAverage"
        ) else {
            return .blue
        }

        filter.setValue(
            ciImage,
            forKey: kCIInputImageKey
        )

        filter.setValue(
            CIVector(cgRect: extent),
            forKey: kCIInputExtentKey
        )

        let context = CIContext()

        guard
            let outputImage = filter.outputImage
        else {
            return .blue
        }

        var bitmap = [UInt8](repeating: 0, count: 4)

        context.render(
            outputImage,
            toBitmap: &bitmap,
            rowBytes: 4,
            bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
            format: .RGBA8,
            colorSpace: CGColorSpaceCreateDeviceRGB()
        )

        return Color(
            red: Double(bitmap[0]) / 255,
            green: Double(bitmap[1]) / 255,
            blue: Double(bitmap[2]) / 255
        )
    }
}
