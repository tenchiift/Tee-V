package com.applovin.impl.mediation;

import android.app.Activity;
import android.view.ViewGroup;
import com.applovin.impl.e3;
import com.applovin.impl.p2;
import com.applovin.sdk.AppLovinAd;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f7539b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7540c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7541d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f7542e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Object f7543f;

    public /* synthetic */ k(Object obj, Object obj2, Object obj3, Object obj4, Activity activity, int i10) {
        this.f7538a = i10;
        this.f7540c = obj;
        this.f7541d = obj2;
        this.f7542e = obj3;
        this.f7543f = obj4;
        this.f7539b = activity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f7538a) {
            case 0:
                ((MediationServiceImpl) this.f7540c).a((e3) this.f7541d, (Map) this.f7542e, (Map) this.f7543f, this.f7539b);
                break;
            default:
                ((p2) this.f7540c).a((androidx.lifecycle.k) this.f7541d, (AppLovinAd) this.f7542e, (ViewGroup) this.f7543f, this.f7539b);
                break;
        }
    }
}
