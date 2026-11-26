package jh;

import ah.e2;
import ah.i0;
import ah.m4;
import ah.x2;
import android.util.JsonReader;
import android.util.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.concurrent.Semaphore;
import kg.g3;
import sh.p3;
import sh.q1;
import sh.w4;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.h0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25905a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25906b;

    public /* synthetic */ e(Object obj, int i10) {
        this.f25905a = i10;
        this.f25906b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = 0;
        int i11 = -1;
        int i12 = 3;
        int i13 = 1;
        switch (this.f25905a) {
            case 0:
                g gVar = (g) this.f25906b;
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    try {
                        JsonToken jsonTokenPeek = jsonReaderE.peek();
                        if (jsonTokenPeek != null) {
                            i11 = g.f.f25952a[jsonTokenPeek.ordinal()];
                        }
                        if (i11 == 1) {
                            ag.k.a(jsonReaderE, new m4(i12, jsonReaderE, gVar));
                        } else if (i11 != 2) {
                            cc.n nVar2 = ag.g0.f588c;
                        } else {
                            ag.k.d(jsonReaderE, new ch.e(i13, gVar, jsonReaderE));
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(jsonReaderE, th2);
                            throw th3;
                        }
                    }
                } catch (Exception e10) {
                    cc.n nVar3 = ag.g0.f588c;
                    ag.g0.b(e10, jsonReaderE.toString());
                }
                cc.r rVar = cc.r.f5602a;
                jsonReaderE.close();
                return cc.r.f5602a;
            case 1:
                mg.h hVar = (mg.h) this.f25906b;
                Integer num = 10;
                e2.f(e2.f761a, new x2(hVar, (String) obj, new sh.x(hVar.f28375a, num.longValue()), i12));
                return cc.r.f5602a;
            case 2:
                nh.l lVar = (nh.l) this.f25906b;
                Integer num2 = (Integer) obj;
                int iIntValue = num2.intValue();
                nh.u uVar = lVar.f29142b;
                PlayerActivity playerActivity = lVar.f29141a;
                if (uVar.g()) {
                    if (iIntValue < 0) {
                        Semaphore semaphore = h0.f35876a;
                        h0.b(uVar, false, (long) (num2.doubleValue() * 1000));
                    }
                } else if (iIntValue != 0) {
                    long jDoubleValue = (long) (num2.doubleValue() * 1000);
                    cc.n nVar4 = ag.g0.f588c;
                    System.currentTimeMillis();
                    int iT = (int) (jDoubleValue / (((long) ((int) g3.f26724o3.t(true))) * 1000));
                    playerActivity.H(iT == 0 ? null : new ng.f(iT, 0L));
                    PlayerLayerOverlayView playerLayerOverlayView = playerActivity.f33406t;
                    (playerLayerOverlayView != null ? playerLayerOverlayView : null).a(PlayerLayerOverlayView.b.f33794d);
                }
                return cc.r.f5602a;
            case 3:
                String str = (String) this.f25906b;
                ah.a.f(107614700568576L, xa.k.f36809a);
                String str2 = ((xc.e) obj).a().get(1);
                cc.n nVar5 = ag.g0.f588c;
                xa.k.a(107640470372352L);
                return str2 + "\n" + str;
            case 4:
                sh.w wVar = (sh.w) this.f25906b;
                ng.h hVar2 = (ng.h) obj;
                hVar2.getClass();
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, hVar2.f29064a);
                if (eVarH != null) {
                    w4 w4Var = wVar.f32751b;
                    (w4Var != null ? w4Var : null).dismiss();
                    pc.p<ng.e, ng.h, cc.r> pVar = wVar.f33332f;
                    if (pVar != null) {
                        pVar.invoke(eVarH, hVar2);
                    }
                }
                return cc.r.f5602a;
            case 5:
                og.i0 i0Var = ((q1) this.f25906b).f33159e.f29189a.f33405s;
                (i0Var != null ? i0Var : null).w(true);
                return cc.r.f5602a;
            case 6:
                p3.h((p3) this.f25906b, (ng.c) obj, null, null, null, 30);
                return cc.r.f5602a;
            case 7:
                ArrayList arrayList = (ArrayList) this.f25906b;
                ah.a.f(80320183402496L, xa.k.f36809a);
                cc.n nVar6 = ag.k.f605a;
                JsonReader jsonReaderE2 = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE2, new ag.f(i12, jsonReaderE2, arrayList));
                    cc.r rVar2 = cc.r.f5602a;
                    jsonReaderE2.close();
                    return cc.r.f5602a;
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(jsonReaderE2, th4);
                        throw th5;
                    }
                }
            case 8:
                ((pc.a) this.f25906b).invoke();
                return cc.r.f5602a;
            default:
                zf.g gVar2 = (zf.g) this.f25906b;
                String str3 = (String) obj;
                try {
                    cc.n nVar7 = ag.k.f605a;
                    if (!kotlin.jvm.internal.l.a(ag.k.j(str3).get("status"), "1")) {
                        i10 = -1;
                    }
                    gVar2.invoke(Integer.valueOf(i10));
                    break;
                } catch (Exception unused) {
                    cc.n nVar8 = ag.g0.f588c;
                    gVar2.invoke(-1);
                }
                return cc.r.f5602a;
        }
    }
}
