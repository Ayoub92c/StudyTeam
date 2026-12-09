
import SwiftUI
import PDFKit

struct PDFViewer: UIViewRepresentable {

    let data: Data

    func makeUIView(context: Context) -> PDFView {

        let pdfView = PDFView()

        pdfView.document = PDFDocument(data: data)
        pdfView.autoScales = true
        pdfView.displayMode = .singlePageContinuous
        pdfView.displayDirection = .vertical
        pdfView.backgroundColor = .systemBackground

        return pdfView
    }

    func updateUIView(
        _ pdfView: PDFView,
        context: Context
    ) {

        pdfView.document = PDFDocument(data: data)
        pdfView.autoScales = true
    }
}
