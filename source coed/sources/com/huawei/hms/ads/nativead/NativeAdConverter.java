package com.huawei.hms.ads.nativead;

import android.content.Context;
import com.huawei.hms.ads.annotation.GlobalApi;
import com.huawei.hms.ads.bw;
import com.huawei.openalliance.ad.inter.data.g;

/* JADX INFO: loaded from: classes3.dex */
public class NativeAdConverter {
    @GlobalApi
    public static NativeAd deserialization(Context context, String str) {
        return deserialization(context, str, null);
    }

    @GlobalApi
    public static NativeAd deserialization(Context context, String str, NativeAdConfiguration nativeAdConfiguration) throws Throwable {
        g gVarCode = g.a.Code(str);
        if (gVarCode == null) {
            return null;
        }
        bw bwVar = new bw(context, gVarCode);
        if (nativeAdConfiguration != null) {
            bwVar.Code(nativeAdConfiguration);
        }
        return bwVar;
    }

    @GlobalApi
    public static String serialization(NativeAd nativeAd) {
        if (nativeAd instanceof bw) {
            return g.a.Code(((bw) nativeAd).Code());
        }
        return null;
    }
}
