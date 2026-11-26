package com.applovin.adview;

import android.content.Context;
import androidx.activity.ComponentActivity;
import c5.n1;
import com.applovin.mediation.adapters.AppLovinAdapterAdViewListener;
import com.applovin.sdk.AppLovinAd;
import d7.j0;
import dc.b0;
import e.u;
import e7.j;
import e7.p;
import e7.q;
import gh.b;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import k2.m;
import kotlin.jvm.internal.y;
import ng.c;
import og.i;
import vg.g0;
import vg.m0;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6016a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6017b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f6018c;

    public /* synthetic */ a(int i10, Object obj, Object obj2) {
        this.f6016a = i10;
        this.f6017b = obj;
        this.f6018c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f6016a;
        Object obj = this.f6018c;
        Object obj2 = this.f6017b;
        switch (i10) {
            case 0:
                ((AppLovinFullscreenActivity) obj2).a((Long) obj);
                break;
            case 1:
                ((com.applovin.impl.adview.a) obj2).a((AppLovinAd) obj);
                break;
            case 2:
                ((AppLovinAdapterAdViewListener) obj2).lambda$adReceived$0((AppLovinAd) obj);
                break;
            case 3:
                ((ComponentActivity) obj2).addObserverForBackInvoker((u) obj);
                break;
            case 4:
                q qVar = (q) obj;
                n1.b bVar = ((p) obj2).f22431b;
                int i11 = j0.f21513a;
                n1 n1Var = n1.this;
                n1Var.J = qVar;
                n1Var.f5157l.I(qVar);
                for (j jVar : n1Var.f5153g) {
                    jVar.I(qVar);
                    jVar.b(qVar.f22433a, qVar.f22436d, qVar.f22434b, qVar.f22435c);
                }
                break;
            case 5:
                l2.j.c((Context) obj2).a((m) obj);
                break;
            default:
                m0 m0Var = (m0) obj2;
                ArrayList arrayList = (ArrayList) obj;
                try {
                    ArrayList arrayListR = m0Var.R();
                    y yVar = new y();
                    boolean zIsEmpty = arrayListR.isEmpty();
                    String[] strArr = k.f36809a;
                    List listSingletonList = arrayListR;
                    if (zIsEmpty) {
                        listSingletonList = Collections.singletonList(new c(i.Radio, ah.a.f(71038759075840L, strArr), ah.a.f(71064528879616L, strArr)));
                    }
                    g0.o((g0) m0Var.f35686f.getValue(), b0.f(new cc.j(ah.a.f(71090298683392L, strArr), ah.a.f(71111773519872L, strArr)), new cc.j(ah.a.f(71137543323648L, strArr), ah.a.f(71167608094720L, strArr)), new cc.j(ah.a.f(71240622538752L, strArr), ah.a.f(71266392342528L, strArr)), new cc.j(ah.a.f(71274982277120L, strArr), ah.a.f(71292162146304L, strArr))), new b(m0Var, listSingletonList, arrayList, yVar, 1), 0, false, 28);
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                break;
        }
    }
}
