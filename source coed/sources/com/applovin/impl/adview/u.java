package com.applovin.impl.adview;

import android.content.SharedPreferences;
import com.applovin.impl.a3;
import com.applovin.impl.u4;
import com.applovin.impl.v2;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdRewardListener;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6229c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f6230d;

    public /* synthetic */ u(Object obj, Object obj2, Object obj3, int i10) {
        this.f6227a = i10;
        this.f6228b = obj;
        this.f6229c = obj2;
        this.f6230d = obj3;
    }

    public /* synthetic */ u(wb.m mVar, SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener, String str) {
        this.f6227a = 4;
        this.f6228b = mVar;
        this.f6230d = onSharedPreferenceChangeListener;
        this.f6229c = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f6227a) {
            case 0:
                ((a) this.f6228b).a((String) this.f6229c, (String) this.f6230d);
                break;
            case 1:
                ((com.applovin.impl.mediation.h) this.f6228b).a((a3) this.f6229c, (Runnable) this.f6230d);
                break;
            case 2:
                ((u4) this.f6228b).b((Executor) this.f6229c, (u4.b) this.f6230d);
                break;
            case 3:
                v2.e((AppLovinAdRewardListener) this.f6228b, (AppLovinAd) this.f6229c, (Map) this.f6230d);
                break;
            default:
                wb.m mVar = (wb.m) this.f6228b;
                SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener = (SharedPreferences.OnSharedPreferenceChangeListener) this.f6230d;
                String str = (String) this.f6229c;
                mVar.getClass();
                onSharedPreferenceChangeListener.onSharedPreferenceChanged(mVar, str);
                break;
        }
    }
}
