package com.applovin.impl.mediation.ads;

import android.app.ApplicationExitInfo;
import c5.t0;
import com.applovin.impl.sdk.p;
import com.applovin.mediation.MaxAdListener;
import com.huawei.openalliance.ad.ppskit.lw;
import d7.j0;
import d7.o;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements o.a, x5.i.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7302a = 10;

    public /* synthetic */ d() {
    }

    public /* synthetic */ d(d5.b.a aVar, int i10, long j, long j10) {
    }

    public /* synthetic */ d(d5.b.a aVar, t0 t0Var, int i10) {
    }

    public /* synthetic */ d(d5.b.a aVar, String str, long j, long j10) {
    }

    public static /* bridge */ /* synthetic */ ApplicationExitInfo b(Object obj) {
        return (ApplicationExitInfo) obj;
    }

    public static String c(int i10, String str) {
        return studio.scillarium.ottnavigator.b.a.a().getString(i10).concat(str);
    }

    public static StringBuilder d(String str, long j, String str2) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(j);
        sb2.append(str2);
        return sb2;
    }

    public static void e(Exception exc, String str, String str2) {
        lw.c(str2, str.concat(exc.getClass().getSimpleName()));
    }

    public static void f(StringBuilder sb2, MaxAdListener maxAdListener, p pVar, String str) {
        sb2.append(maxAdListener);
        pVar.a(str, sb2.toString());
    }

    @Override // x5.i.f
    public int a(Object obj) {
        String str = ((x5.e) obj).f36719a;
        if (str.startsWith("OMX.google") || str.startsWith("c2.android")) {
            return 1;
        }
        return (j0.f21513a >= 26 || !str.equals("OMX.MTK.AUDIO.DECODER.RAW")) ? 0 : -1;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f7302a) {
            case 3:
                bVar.M();
                bVar.A();
                bVar.m0();
                break;
            case 4:
                bVar.X();
                break;
            default:
                bVar.r();
                break;
        }
    }
}
