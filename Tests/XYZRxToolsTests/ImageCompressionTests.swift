import UIKit
import XCTest
import RxSwift
@testable import XYZRxTools

final class ImageCompressionTests: XCTestCase {
    @MainActor func testSyntheticImageProducesJPEGAndFinishes() {
        let source = UIGraphicsImageRenderer(size: CGSize(width: 32, height: 32)).image { context in
            UIColor.blue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 32, height: 32))
        }
        let done = expectation(description: "Compression completed")
        let disposable = XYZImageCompressor().compressImageWithProgress(image: source, targetSizeInKB: 64)
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { result in
                if let data = result.compressedData {
                    XCTAssertNotNil(UIImage(data: data))
                    XCTAssertEqual(result.progress, 1)
                    done.fulfill()
                }
            })
        wait(for: [done], timeout: 8)
        disposable.dispose()
    }
}
