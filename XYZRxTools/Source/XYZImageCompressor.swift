import UIKit



import RxSwift
import RxCocoa

// 用于封装压缩进度和最终结果的结构体
public struct XYZCompressionProgress {
   public let progress: CGFloat // 压缩进度百分比
   public let compressedData: Data? // 最终压缩的图片数据
   nonisolated init(progress: CGFloat, compressedData: Data?) {
       self.progress = progress
       self.compressedData = compressedData
   }
}

public class XYZImageCompressor {
   // DisposeBag 用于管理订阅的生命周期
   public let disposeBag = DisposeBag()

   public init(){
       
   }
   
   // 将 UIImage 异步压缩到指定的大小并返回压缩进度和最终结果
   public func compressImageWithProgress(image: UIImage?, targetSizeInKB: Int) -> Observable<XYZCompressionProgress> {
       print("开始压缩图片, 目标大小: \(targetSizeInKB) KB")
       
       // 确保 image 不为 nil
       guard let validImage = image else {
           print("图片为空，返回 nil")
           return Observable.just(XYZCompressionProgress(progress: 1.0, compressedData: nil))
       }
       
       return Self.compressionStream(image: validImage, targetSizeInKB: targetSizeInKB)
   }

   private nonisolated static func compressionStream(
       image: UIImage, targetSizeInKB: Int
   ) -> Observable<XYZCompressionProgress> {
       Observable<XYZCompressionProgress>.create { observer in
           let sizeInBytes = targetSizeInKB.multipliedReportingOverflow(by: 1024)
           guard targetSizeInKB > 0, !sizeInBytes.overflow,
                 var data = image.jpegData(compressionQuality: 1) else {
               observer.onNext(XYZCompressionProgress(progress: 1, compressedData: nil))
               observer.onCompleted()
               return Disposables.create()
           }

           for step in (1...9).reversed() where data.count > sizeInBytes.partialValue {
               guard let compressed = image.jpegData(compressionQuality: CGFloat(step) / 10) else { break }
               data = compressed
               observer.onNext(XYZCompressionProgress(progress: CGFloat(10 - step) / 10, compressedData: nil))
           }

           observer.onNext(XYZCompressionProgress(progress: 1, compressedData: data))
           observer.onCompleted()
           return Disposables.create()
       }.subscribe(on: ConcurrentDispatchQueueScheduler(qos: .userInitiated))
   }
}
