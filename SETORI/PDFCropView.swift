import SwiftUI
import PDFKit

struct PDFCropView: NSViewRepresentable {
    var document: PDFDocument
    var onTextSelected: (PDFSelection) -> Void

    func makeNSView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.autoScales = true
        pdfView.document = document
        pdfView.wantsLayer = true
        
        let gesture = NSPanGestureRecognizer(
            target: context.coordinator,
            action: #selector(Coordinator.handleDrag(_:))
        )

        pdfView.addGestureRecognizer(gesture)
        context.coordinator.pdfView = pdfView

        return pdfView
    }

    func updateNSView(_ nsView: PDFView, context: Context) {
        nsView.document = document
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(onTextSelected: onTextSelected)
    }

    class Coordinator: NSObject {

        var pdfView: PDFView?
        var startPoint: CGPoint?
        var onTextSelected: (PDFSelection) -> Void
        var selectionLayer: CAShapeLayer?
        
        init(onTextSelected: @escaping (PDFSelection) -> Void) {
            self.onTextSelected = onTextSelected
        }

        @objc func handleDrag(_ gesture: NSPanGestureRecognizer) {

            guard let pdfView = pdfView,
                  let page = pdfView.currentPage else { return }

            let location = gesture.location(in: pdfView)

            if gesture.state == .began {
                startPoint = location

                // 赤枠作成
                let layer = CAShapeLayer()
                layer.strokeColor = NSColor.red.cgColor
                layer.fillColor = NSColor.clear.cgColor
                layer.lineWidth = 2
                pdfView.layer?.addSublayer(layer)
                selectionLayer = layer
            }

            if gesture.state == .changed,
               let start = startPoint {

                let rect = CGRect(
                    x: min(start.x, location.x),
                    y: min(start.y, location.y),
                    width: abs(location.x - start.x),
                    height: abs(location.y - start.y)
                )

                selectionLayer?.path = CGPath(rect: rect, transform: nil)
            }

            if gesture.state == .ended,
               let start = startPoint {

                let rect = CGRect(
                    x: min(start.x, location.x),
                    y: min(start.y, location.y),
                    width: abs(location.x - start.x),
                    height: abs(location.y - start.y)
                )

                let converted = pdfView.convert(rect, to: page)

                if let selection = page.selection(for: converted),
                   let text = selection.string {

                    onTextSelected(selection)
                }

                selectionLayer?.removeFromSuperlayer()
                selectionLayer = nil
            }
        }
    }
}
