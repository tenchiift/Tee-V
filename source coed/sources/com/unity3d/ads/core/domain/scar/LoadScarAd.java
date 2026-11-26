package com.unity3d.ads.core.domain.scar;

import cc.r;
import com.unity3d.ads.core.data.manager.ScarManager;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class LoadScarAd {
    private final ScarManager scarManager;

    public LoadScarAd(ScarManager scarManager) {
        this.scarManager = scarManager;
    }

    public final Object invoke(String str, String str2, String str3, String str4, String str5, int i10, d<? super r> dVar) {
        Object objLoadAd;
        return (!l.a(str, "banner") && (objLoadAd = this.scarManager.loadAd(str, str2, str4, str3, str5, i10, dVar)) == a.f23978a) ? objLoadAd : r.f5602a;
    }
}
