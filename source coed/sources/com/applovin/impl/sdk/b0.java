package com.applovin.impl.sdk;

import android.os.Looper;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;
import com.applovin.sdk.AppLovinBidTokenCollectionListener;
import com.google.android.exoplayer2.Format;
import q9.l0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8256a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8257b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8258c;

    public /* synthetic */ b0(int i10, Object obj, Object obj2) {
        this.f8256a = i10;
        this.f8257b = obj;
        this.f8258c = obj2;
    }

    public /* synthetic */ b0(com.google.android.exoplayer2.source.rtsp.g.e eVar, byte[] bArr, l0 l0Var) {
        this.f8256a = 3;
        this.f8257b = eVar;
        this.f8258c = bArr;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8256a) {
            case 0:
                ((m) this.f8257b).b((AppLovinBidTokenCollectionListener) this.f8258c);
                return;
            case 1:
                ((com.applovin.impl.sdk.nativeAd.b) this.f8257b).b((AppLovinNativeAdImpl) this.f8258c);
                return;
            case 2:
                com.google.android.exoplayer2.drm.b.d dVar = (com.google.android.exoplayer2.drm.b.d) this.f8257b;
                Format format = (Format) this.f8258c;
                com.google.android.exoplayer2.drm.b bVar = com.google.android.exoplayer2.drm.b.this;
                if (bVar.f9512p == 0 || dVar.f9522c) {
                    return;
                }
                Looper looper = bVar.f9516t;
                looper.getClass();
                dVar.f9521b = bVar.d(looper, dVar.f9520a, format, false);
                bVar.f9510n.add(dVar);
                return;
            case 3:
                com.google.android.exoplayer2.source.rtsp.g.e eVar = (com.google.android.exoplayer2.source.rtsp.g.e) this.f8257b;
                byte[] bArr = (byte[]) this.f8258c;
                eVar.getClass();
                try {
                    eVar.f9923a.write(bArr);
                    return;
                } catch (Exception unused) {
                    return;
                }
            default:
                wb.p pVar = (wb.p) this.f8257b;
                Runnable runnable = (Runnable) this.f8258c;
                pVar.getClass();
                try {
                    runnable.run();
                    return;
                } finally {
                    pVar.a();
                }
        }
    }
}
