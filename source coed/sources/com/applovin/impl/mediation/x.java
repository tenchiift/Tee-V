package com.applovin.impl.mediation;

import android.app.Activity;
import com.applovin.mediation.adapter.parameters.MaxAdapterResponseParameters;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7620a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7621b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7622c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f7623d;

    public /* synthetic */ x(Object obj, Object obj2, Object obj3, int i10) {
        this.f7620a = i10;
        this.f7621b = obj;
        this.f7622c = obj2;
        this.f7623d = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f7620a;
        Object obj = this.f7623d;
        Object obj2 = this.f7622c;
        Object obj3 = this.f7621b;
        switch (i10) {
            case 0:
                ((h) obj3).c((MaxAdapterResponseParameters) obj2, (Activity) obj);
                break;
            case 1:
                androidx.lifecycle.s sVar = ((mf.e) obj3).f28299f;
                androidx.lifecycle.s.v(Collections.singletonList((mf.c) obj2));
                ((CountDownLatch) obj).countDown();
                break;
            case 2:
                com.google.android.exoplayer2.source.rtsp.a aVar = (com.google.android.exoplayer2.source.rtsp.a) obj;
                com.google.android.exoplayer2.source.rtsp.f.b bVar = (com.google.android.exoplayer2.source.rtsp.f.b) ((com.google.android.exoplayer2.source.rtsp.b) obj3).f9842c.f5199b;
                com.google.android.exoplayer2.source.rtsp.f fVar = com.google.android.exoplayer2.source.rtsp.f.this;
                bVar.f9899c = (String) obj2;
                com.google.android.exoplayer2.source.rtsp.g.a aVarJ = aVar.j();
                if (aVarJ != null) {
                    fVar.f9880d.f9861i.f9912c.put(Integer.valueOf(aVar.getLocalPort()), aVarJ);
                    fVar.f9895t = true;
                }
                fVar.d();
                break;
            default:
                vg.m0 m0Var = (vg.m0) obj3;
                vg.g0 g0Var = (vg.g0) m0Var.f35686f.getValue();
                vg.h0 h0Var = new vg.h0(m0Var, (List) obj2, (ArrayList) obj, 0);
                g0Var.getClass();
                String[] strArr = xa.k.f36809a;
                ah.a.f(62053687492608L, strArr);
                g0Var.d(dc.b0.f(new cc.j(ah.a.f(62066572394496L, strArr), ah.a.f(62088047230976L, strArr)), new cc.j(ah.a.f(62105227100160L, strArr), ah.a.f(62135291871232L, strArr))), true, true, false, new ah.c0(h0Var, 8));
                break;
        }
    }
}
