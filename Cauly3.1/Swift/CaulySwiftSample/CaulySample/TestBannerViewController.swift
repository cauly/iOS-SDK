//
//  TestBannerViewController.swift
//  CaulySample
//
//  Objective-C 샘플의 TestBannerViewController 와 같은 동작(별도 화면에서 배너 단독 노출).
//

import UIKit
import CaulySDK

class TestBannerViewController: UIViewController, CaulyAdViewDelegate {

    @IBOutlet weak var bannerView: UIView!
    @IBOutlet weak var bannerViewHeightConstraint: NSLayoutConstraint!

    var adView: CaulyAdView?

    deinit {
        NSLog("TestBannerView deinit")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        let adSetting = CaulyAdSetting.global()
        CaulyAdSetting.setLogLevel(CaulyLogLevelDebug)      //  Cauly Log 레벨
        adSetting?.appId = "1234567"                        //  App Store 에 등록된 App ID 정보 (필수)
        adSetting?.appCode = "Cauly"                        //  Cauly AppCode
        adSetting?.animType = CaulyAnimNone                 //  화면 전환 효과

        if UIDevice.current.userInterfaceIdiom == .phone {
            adSetting?.adSize = CaulyAdSize_IPhone          //  광고 크기
            bannerViewHeightConstraint.constant = 50.0
        } else {
            adSetting?.adSize = CaulyAdSize_IPadSmall       //  광고 크기
        }
        // adSetting?.bannerWidth = 320                     //  배너 가로 폭(pt). 0(기본값)이면 화면의 Safe Area 안쪽 폭

        adSetting?.reloadTime = CaulyReloadTime_120         //  광고 갱신 시간
        adSetting?.useDynamicReloadTime = true              //  동적 광고 갱신 허용 여부
        adSetting?.closeOnLanding = true                    //  Landing 이동시 webview control lose 여부

        adView = CaulyAdView(parentViewController: self)    //  배너 광고 객체 생성
        adView?.delegate = self                             //  배너 광고 delegate 설정
        if let adView = adView {
            bannerView.addSubview(adView)                   //  배너 광고 View 추가
        }
        adView?.startBannerAdRequest()                      //  배너 광고 요청
    }

    @IBAction func dismiss(_ sender: Any) {
        adView?.removeFromSuperview()
        adView = nil
        dismiss(animated: false, completion: nil)
    }

    // MARK: - CaulyAdViewDelegate
    // 광고 정보 수신 성공
    func didReceiveAd(_ adView: CaulyAdView!, isChargeableAd: Bool) {
        NSLog("didReceiveAd")
    }

    // 광고 정보 수신 실패
    func didFail(toReceiveAd adView: CaulyAdView!, errorCode: Int32, errorMsg: String!) {
        NSLog("didFailToReceiveAd : %d(%@)", errorCode, errorMsg ?? "")
    }

    // 랜딩 화면 표시
    func willShowLanding(_ adView: CaulyAdView!) {
        NSLog("willShowLandingView")
    }

    // 랜딩 화면이 닫혔을 때
    func didCloseLanding(_ adView: CaulyAdView!) {
        NSLog("didCloseLandingView")
    }

    // 광고 노출이 집계되었을 때
    func didAdImpression(_ adView: CaulyAdView!) {
        NSLog("didAdImpression")
    }
}
