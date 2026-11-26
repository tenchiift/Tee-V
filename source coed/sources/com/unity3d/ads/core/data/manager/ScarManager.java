package com.unity3d.ads.core.data.manager;

import android.content.Context;
import cc.r;
import com.unity3d.ads.core.domain.scar.GmaEventData;
import com.unity3d.services.ads.gmascar.models.BiddingSignals;
import com.unity3d.services.banners.BannerView;
import com.unity3d.services.banners.UnityBannerSize;
import gatewayprotocol.v1.AdFormatOuterClass;
import gc.d;
import java.util.List;
import kb.c;

/* JADX INFO: loaded from: classes3.dex */
public interface ScarManager {
    Object getSignals(List<? extends AdFormatOuterClass.AdFormat> list, d<? super BiddingSignals> dVar);

    Object getVersion(d<? super String> dVar);

    Object loadAd(String str, String str2, String str3, String str4, String str5, int i10, d<? super r> dVar);

    cd.d<GmaEventData> loadBannerAd(Context context, BannerView bannerView, c cVar, UnityBannerSize unityBannerSize, String str);

    cd.d<GmaEventData> show(String str, String str2);
}
