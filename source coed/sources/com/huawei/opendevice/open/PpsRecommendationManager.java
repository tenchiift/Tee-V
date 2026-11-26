package com.huawei.opendevice.open;

import android.content.Context;
import com.google.android.gms.internal.cast.h;
import com.huawei.hms.app.CoreApplication;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;

/* JADX INFO: loaded from: classes3.dex */
public class PpsRecommendationManager {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static PpsRecommendationManager f20900c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final byte[] f20901d = new byte[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f20902a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f20903b = new Object();

    private PpsRecommendationManager() {
        Context coreBaseContext = CoreApplication.getCoreBaseContext();
        h hVar = new h();
        hVar.f11011a = ah.f(coreBaseContext.getApplicationContext());
        this.f20902a = hVar;
    }

    @OuterVisible
    public static PpsRecommendationManager getInstance() {
        PpsRecommendationManager ppsRecommendationManager;
        synchronized (f20901d) {
            try {
                if (f20900c == null) {
                    f20900c = new PpsRecommendationManager();
                }
                ppsRecommendationManager = f20900c;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ppsRecommendationManager;
    }

    @OuterVisible
    public String getIntelligentRecommendationSwitch() {
        String string;
        synchronized (this.f20903b) {
            try {
                try {
                    string = ((Context) this.f20902a.f11011a).getSharedPreferences("pps_recommendation", 4).getString("ads_brain_switch", "");
                } catch (Throwable th2) {
                    lw.c("PpsRecommendationManager", "getIntelligentRecommendationSwitch ex: %s", th2.getClass().getSimpleName());
                    return "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return string;
    }
}
