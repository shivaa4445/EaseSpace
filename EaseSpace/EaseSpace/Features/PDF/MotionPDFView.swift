///
//  MotionPDFView.swift
//  EaseSpace
//
//  Created by GU on 13/02/26.
//

import SwiftUI

struct MotionPDFView: View {

    var url: URL

    @EnvironmentObject var motion: MotionManager

    var body: some View {

        PDFReaderView(url: url)

            // ✅ Motion effect applied on PDF screen
            .offset(
                x: motion.offsetX * 0.8,
                y: motion.offsetY * 0.8
            )

            // ✅ Smooth animation both axis
            .animation(.easeOut(duration: 0.10),
                       value: motion.offsetX + motion.offsetY)
    }
}


#Preview {
    MotionPDFView(url: URL(fileURLWithPath: ""))
        .environmentObject(MotionManager())
}

