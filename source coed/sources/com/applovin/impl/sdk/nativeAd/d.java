package com.applovin.impl.sdk.nativeAd;

import c5.g1;
import c5.q1;
import com.applovin.impl.j5;
import com.google.android.exoplayer2.Format;
import d7.o;
import x5.i;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements q.a, o.a, i.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f8448a;

    public /* synthetic */ d(Object obj) {
        this.f8448a = obj;
    }

    @Override // x5.i.f
    public int a(Object obj) {
        try {
            return ((x5.e) obj).c((Format) this.f8448a) ? 1 : 0;
        } catch (i.b unused) {
            return -1;
        }
    }

    @Override // q.a
    public Object apply(Object obj) {
        return ((AppLovinNativeAdImpl) this.f8448a).lambda$getCustomTabsNavigationStartedPostbacks$3((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).x((q1) this.f8448a, 1);
    }
}
