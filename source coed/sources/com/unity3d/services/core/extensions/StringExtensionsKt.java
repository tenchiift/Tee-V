package com.unity3d.services.core.extensions;

import androidx.appcompat.widget.y;
import com.unity3d.services.UnityAdsConstants;

/* JADX INFO: loaded from: classes3.dex */
public final class StringExtensionsKt {
    public static final String toUnityMessage(String str) {
        return (str == null || str.length() == 0) ? "[Unity Ads] Internal error" : y.e(UnityAdsConstants.Messages.MSG_UNITY_BASE, str);
    }
}
