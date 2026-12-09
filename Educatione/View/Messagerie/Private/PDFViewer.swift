
import SwiftUI
import PDFKit

struct PDFViewer: UIViewRepresentable {

    let data: Data

    func makeUIView(context: Context) -> PDFView {

        let pdfView = PDFView()

        pdfView.autoScales = true
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.backgroundColor = .systemBackground

        pdfView.document = PDFDocument(data: data)

        return pdfView
    }

    func updateUIView(
        _ pdfView: PDFView,
        context: Context
    ) {

        // Ne pas recréer le document inutilement.
        if pdfView.document == nil {
            pdfView.document = PDFDocument(data: data)
        }

        pdfView.autoScales = true
    }
}
