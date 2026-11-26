package com.huawei.hms.ads;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes3.dex */
public class cj {
    public static RequestOptions Code(RequestOptions requestOptions) {
        RequestOptions requestOptionsI = k.Code().I();
        if (requestOptions == null) {
            return requestOptionsI;
        }
        RequestOptions.Builder builder = requestOptions.toBuilder();
        if (requestOptions.Z() == null) {
            builder.setAdContentClassification(requestOptionsI.getAdContentClassification());
        }
        if (requestOptions.getTagForUnderAgeOfPromise() == null) {
            builder.setTagForUnderAgeOfPromise(requestOptionsI.getTagForUnderAgeOfPromise());
        }
        if (requestOptions.getTagForChildProtection() == null) {
            builder.setTagForChildProtection(requestOptionsI.getTagForChildProtection());
        }
        if (requestOptions.getNonPersonalizedAd() == null) {
            builder.setNonPersonalizedAd(requestOptionsI.getNonPersonalizedAd());
        }
        if (requestOptions.Code() == null) {
            builder.setHwNonPersonalizedAd(requestOptionsI.Code());
        }
        if (requestOptions.V() == null) {
            builder.setThirdNonPersonalizedAd(requestOptionsI.V());
        }
        if (requestOptions.getAppLang() == null) {
            builder.setAppLang(requestOptionsI.getAppLang());
        }
        if (requestOptions.getAppCountry() == null) {
            builder.setAppCountry(requestOptionsI.getAppCountry());
        }
        if (requestOptions.getApp() == null) {
            builder.setApp(requestOptionsI.getApp());
        }
        if (TextUtils.isEmpty(requestOptions.getConsent())) {
            builder.setConsent(requestOptionsI.getConsent());
        }
        if (requestOptions.I() == null) {
            builder.setRequestLocation(requestOptionsI.I());
        }
        if (requestOptions.C() == null) {
            builder.setSearchInfo(requestOptionsI.C());
        }
        if (requestOptions.D() == null) {
            builder.setSupportFa(requestOptionsI.D());
        }
        return builder.build();
    }
}
