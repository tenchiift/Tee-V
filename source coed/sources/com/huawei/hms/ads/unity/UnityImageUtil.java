package com.huawei.hms.ads.unity;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.text.TextUtils;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.bw;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.nativead.NativeAd;
import com.huawei.openalliance.ad.beans.inner.SourceParam;
import com.huawei.openalliance.ad.inter.data.g;
import com.huawei.openalliance.ad.inter.data.k;
import com.huawei.openalliance.ad.utils.am;
import com.huawei.openalliance.ad.utils.z;

/* JADX INFO: loaded from: classes3.dex */
public class UnityImageUtil {
    private static UnityImageUtil I;
    private static final byte[] V = new byte[0];

    /* JADX INFO: renamed from: com.huawei.hms.ads.unity.UnityImageUtil$2, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] Code;

        static {
            int[] iArr = new int[UnityImageType.values().length];
            Code = iArr;
            try {
                iArr[UnityImageType.ICON.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                Code[UnityImageType.IMAGES.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                Code[UnityImageType.CHOICESINFO.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private UnityImageUtil() {
    }

    private k Code(g gVar, String str, UnityImageType unityImageType) {
        int i10 = AnonymousClass2.Code[unityImageType.ordinal()];
        if (i10 == 1) {
            k kVarI = gVar.I();
            if (TextUtils.equals(str, kVarI.Z())) {
                return kVarI;
            }
            return null;
        }
        if (i10 != 2) {
            return null;
        }
        for (k kVar : gVar.Z()) {
            if (TextUtils.equals(str, kVar.Z())) {
                return kVar;
            }
        }
        return null;
    }

    @AllApi
    public static UnityImageUtil getInstance() {
        UnityImageUtil unityImageUtil;
        synchronized (V) {
            try {
                if (I == null) {
                    I = new UnityImageUtil();
                }
                unityImageUtil = I;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return unityImageUtil;
    }

    @AllApi
    public void unityLoadImage(final UnityImageDelegate unityImageDelegate, Context context, NativeAd nativeAd, UnityImageType unityImageType) {
        if (unityImageDelegate == null || unityImageDelegate.getUri() == null) {
            return;
        }
        Uri uri = unityImageDelegate.getUri();
        SourceParam sourceParam = new SourceParam();
        sourceParam.I(uri.toString());
        sourceParam.Code(52428800L);
        sourceParam.I(true);
        if (nativeAd == null || !(nativeAd instanceof bw)) {
            return;
        }
        g gVarCode = ((bw) nativeAd).Code();
        final k kVarCode = Code(gVarCode, uri.toString(), unityImageType);
        if (kVarCode == null) {
            ex.Code("UnityImageUtil", "illegal image");
            return;
        }
        sourceParam.V(kVarCode.I());
        sourceParam.V(kVarCode.S());
        if (gVarCode != null) {
            z.Code(context, sourceParam, gVarCode.L(), gVarCode.n(), new am() { // from class: com.huawei.hms.ads.unity.UnityImageUtil.1
                @Override // com.huawei.openalliance.ad.utils.am
                public void Code() {
                    ex.I("UnityImageUtil", "unity load image fail");
                }

                @Override // com.huawei.openalliance.ad.utils.am
                public void Code(String str, Drawable drawable) {
                    k kVar = kVarCode;
                    if (kVar == null || !TextUtils.equals(str, kVar.Z())) {
                        return;
                    }
                    ex.Code("UnityImageUtil", "unity load image success");
                    unityImageDelegate.setDrawable(drawable);
                }
            });
        }
    }
}
