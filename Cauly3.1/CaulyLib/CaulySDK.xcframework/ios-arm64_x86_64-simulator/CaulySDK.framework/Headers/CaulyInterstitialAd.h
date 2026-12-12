//
//  CaulyInterstitialAd.h
//  Cauly
//
//  Created by Neil Kwon on 9/4/15.
//  Copyright (c) 2015 Cauly. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <CaulySDK/Cauly.h>
#import <CaulySDK/CaulyAdSetting.h>

@class CaulyInterstitialAd;

// Cauly Interstitial 광고 이벤트 Delegate
@protocol CaulyInterstitialAdDelegate <NSObject>

@optional
// 광고 정보 수신 성공
- (void)didReceiveInterstitialAd:(CaulyInterstitialAd *)interstitialAd isChargeableAd:(BOOL)isChargeableAd;

// 광고 정보 수신 실패
- (void)didFailToReceiveInterstitialAd:(CaulyInterstitialAd *)interstitialAd errorCode:(int)errorCode errorMsg:(NSString *)errorMsg;

// Interstitial 형태의 광고가 보여지기 직전
- (void)willShowInterstitialAd:(CaulyInterstitialAd *)interstitialAd;

// Interstitial 형태의 광고가 실제로 화면에 보여졌을 때 (willShowInterstitialAd: 뒤)
- (void)didShowInterstitialAd:(CaulyInterstitialAd *)interstitialAd;

// Interstitial 형태의 광고를 화면에 띄우지 못했을 때 (errorCode: CaulyError_SHOW_FAILED)
// 이 경우 didShowInterstitialAd: 와 didCloseInterstitialAd: 는 오지 않는다.
- (void)didFailToShowInterstitialAd:(CaulyInterstitialAd *)interstitialAd errorCode:(int)errorCode errorMsg:(NSString *)errorMsg;

// Interstitial 형태의 광고가 닫혔을 때
- (void)didCloseInterstitialAd:(CaulyInterstitialAd *)interstitialAd;

@end


@interface CaulyInterstitialAd : NSObject
+ (id)caulyAdWithController:(UIViewController *)controller;

- (id)init;
- (id)initWithParentViewController:(UIViewController *)controller;

- (int)earnType;
- (float)price;

- (void)startInterstitialAdRequest;
- (void)stopAdRequest;

- (void)show;
- (void)showWithParentViewController:(UIViewController *)controller;

- (void)close;

@property (nonatomic, weak) id<CaulyInterstitialAdDelegate> delegate;
@property (nonatomic, strong) CaulyAdSetting * localSetting;
@property (nonatomic, weak) UIViewController * parentController;
@property (nonatomic, readonly) NSString * errorMsg;

@property (nonatomic, strong) NSObject * data;

@end
