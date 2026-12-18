//
//  XYZUIImage_RxXYZ.swift
//  XYZRxTools
//
//  Created by zhangzihao on 2022/10/24.
//

import UIKit
import RxSwift
import Photos
#if SWIFT_PACKAGE
import Synchronization
#endif

class XYZPhotoWriter {
    enum Errors: Error {
      case couldNotSavePhoto
    }
    
    nonisolated static func save(_ image: UIImage) -> Observable<String> {
        Observable<String>.create { observer in
            #if SWIFT_PACKAGE
            let savedAssetId = Mutex<String?>(nil)
            #else
            var savedAssetId: String?
            #endif
            PHPhotoLibrary.shared().performChanges({
                let request = PHAssetChangeRequest.creationRequestForAsset(from: image)
                let identifier = request.placeholderForCreatedAsset?.localIdentifier
                #if SWIFT_PACKAGE
                savedAssetId.withLock { $0 = identifier }
                #else
                savedAssetId = identifier
                #endif
            }, completionHandler: { success, error in
                #if SWIFT_PACKAGE
                let identifier = savedAssetId.withLock { $0 }
                #else
                let identifier = savedAssetId
                #endif
                if success, let identifier {
                    observer.onNext(identifier)
                    observer.onCompleted()
                } else {
                    observer.onError(error ?? Errors.couldNotSavePhoto)
                }
            })
            return Disposables.create()
        }.observe(on: MainScheduler.instance)
    }
}
 
//How to use
///
///

/*
    @IBAction func actionSave() {
      guard let image = imagePreview.image else { return }

      PhotoWriter.save(image)
        .asSingle()
        .subscribe(
          onSuccess: { [weak self] id in
            self?.showMessage("Saved with id: \(id)")
            self?.actionClear()
          },
          onError: { [weak self] error in
            self?.showMessage("Error", description: error.localizedDescription)
          }
        )
        .disposed(by: bag)
    }
*/
