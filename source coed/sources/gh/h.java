package gh;

import ag.g0;
import ag.z;
import ah.e2;
import ah.r0;
import android.app.Activity;
import android.util.JsonReader;
import cc.r;
import hh.q;
import java.io.IOException;
import java.io.Reader;
import java.util.LinkedHashMap;
import jh.e0;
import kg.g3;
import kg.v0;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.w;
import og.i0;
import oh.d4;
import oh.m3;
import oh.p3;
import sh.e4;
import sh.q1;
import sh.x;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23561a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23562b;

    public /* synthetic */ h(Object obj, int i10) {
        this.f23561a = i10;
        this.f23562b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        boolean z10 = false;
        switch (this.f23561a) {
            case 0:
                return Boolean.valueOf(xc.l.w((String) ((a0) this.f23562b).f27018a, (String) obj, false));
            case 1:
                z.a aVar = (z.a) obj;
                ((LinkedHashMap) this.f23562b).put((String) aVar.f630a, (String) aVar.f631b);
                return r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.f fVar = (studio.scillarium.ottnavigator.f) this.f23562b;
                Integer num = (Integer) obj;
                if (num.intValue() != 0) {
                    long jDoubleValue = (long) (num.doubleValue() * 1000);
                    cc.n nVar = g0.f588c;
                    System.currentTimeMillis();
                    int iT = (int) (jDoubleValue / (((long) ((int) g3.f26724o3.t(true))) * 1000));
                    fVar.f33546i = iT != 0 ? new ng.f(iT, 0L) : null;
                    fVar.l();
                    fVar.g(true);
                    fVar.f();
                }
                return r.f5602a;
            case 3:
                String str = (String) obj;
                studio.scillarium.ottnavigator.f.a aVar2 = ((studio.scillarium.ottnavigator.i) this.f23562b).f33616b.f33540c;
                (aVar2 != null ? aVar2 : null).f33568g = new xg.b(str);
                return r.f5602a;
            case 4:
                ag.n nVar2 = (ag.n) this.f23562b;
                e0 e0Var = (e0) obj;
                nVar2.d(e0Var.f25907a);
                nVar2.d(e0Var.f25908b);
                nVar2.e(e0Var.f25909c);
                short s10 = (short) e0Var.f25910d;
                oe.i iVar = nVar2.f611a;
                iVar.s(s10);
                iVar.s((short) e0Var.f25911e);
                iVar.s((short) e0Var.f25912f);
                nVar2.e(e0Var.f25913g);
                nVar2.e(e0Var.f25914h);
                nVar2.e(e0Var.f25915i);
                nVar2.e(e0Var.j);
                return r.f5602a;
            case 5:
                Activity activity = (Activity) this.f23562b;
                if (kotlin.jvm.internal.l.a((String) obj, g3.f26661d0.y(true))) {
                    v0.g(activity, true);
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 6:
                ((sh.h.c) obj).a(((w) this.f23562b).f27027a);
                return r.f5602a;
            case 7:
                p3 p3Var = (p3) this.f23562b;
                g0.d(new m3((ng.c) obj, new x(p3Var.f30528a), p3Var, z10));
                return r.f5602a;
            case 8:
                d4 d4Var = (d4) this.f23562b;
                jh.j jVar = (jh.j) obj;
                ShowDescriptionView showDescriptionView = d4Var.f30226b0;
                if (showDescriptionView == null) {
                    showDescriptionView = null;
                }
                if (showDescriptionView.getVisibility() == 0) {
                    ShowDescriptionView showDescriptionView2 = d4Var.f30226b0;
                    if (showDescriptionView2 == null) {
                        showDescriptionView2 = null;
                    }
                    ShowDescriptionView.b(showDescriptionView2, jVar, null, 14);
                }
                d4Var.Y(jVar);
                return r.f5602a;
            case 9:
                i0 i0Var = ((q1) this.f23562b).f33159e.f29189a.f33405s;
                (i0Var != null ? i0Var : null).w(true);
                return r.f5602a;
            case 10:
                uh.g gVar = (uh.g) this.f23562b;
                ng.h hVar = (ng.h) obj;
                uh.d dVar = gVar.f34825f;
                e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(e2.f765e, hVar.f29064a);
                if (eVarH != null) {
                    long jU = hVar.u();
                    long jV = hVar.v();
                    cc.n nVar3 = g0.f588c;
                    long jCurrentTimeMillis = System.currentTimeMillis() + g0.f586a;
                    if (jU <= jCurrentTimeMillis && jCurrentTimeMillis <= jV) {
                        e4 e4Var = gVar.f34822c;
                        ng.c cVar = dVar.f34807d;
                        if (cVar == null) {
                            cVar = eVarH.f29048f;
                        }
                        e4Var.invoke(eVarH, cVar);
                    } else if (System.currentTimeMillis() + g0.f586a > hVar.v()) {
                        r0.b bVar = r0.f995a;
                        cc.j jVarB = r0.b(gVar.f34820a, eVarH, hVar.A());
                        if (jVarB != null) {
                            fg.c cVar2 = (fg.c) jVarB.f5588a;
                            ng.e eVar = (ng.e) jVarB.f5589b;
                            q qVar = gVar.f34823d;
                            ng.h hVar2 = new ng.h(cVar2);
                            ng.c cVar3 = dVar.f34807d;
                            if (cVar3 == null) {
                                cVar3 = eVar.f29048f;
                            }
                            qVar.invoke(hVar2, eVar, cVar3);
                        }
                    } else {
                        gVar.f34824e.invoke(hVar);
                    }
                }
                return r.f5602a;
            case 11:
                wg.d dVar2 = (wg.d) this.f23562b;
                ah.a.f(67993627262976L, xa.k.f36809a);
                cc.n nVar4 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new ah.g(6, jsonReaderE, dVar2));
                    r rVar = r.f5602a;
                    jsonReaderE.close();
                    return r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
            case 12:
                wh.h hVar3 = (wh.h) this.f23562b;
                String str2 = (String) obj;
                if (str2 == null) {
                    hVar3.invoke(null);
                    return r.f5602a;
                }
                w wVar = new w();
                a0 a0Var = new a0();
                try {
                    cc.n nVar5 = ag.k.f605a;
                    JsonReader jsonReaderF = ag.k.f(str2);
                    try {
                        ag.k.d(jsonReaderF, new jh.f(wVar, jsonReaderF, a0Var));
                        r rVar2 = r.f5602a;
                        jsonReaderF.close();
                        hVar3.invoke(wVar.f27027a ? (String) a0Var.f27018a : null);
                        return r.f5602a;
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            jd.a.c(jsonReaderF, th4);
                            throw th5;
                        }
                    }
                } catch (Exception unused) {
                    cc.n nVar6 = g0.f588c;
                    xa.j.a(3792456122368L);
                }
                break;
            default:
                xg.c cVar4 = (xg.c) this.f23562b;
                String str3 = (String) obj;
                if (xc.n.J(str3)) {
                    return r.f5602a;
                }
                g0.d(new oh.e(cVar4, str3, new nh.k(cVar4, 7), new x(cVar4.f36863a), 1));
                return r.f5602a;
        }
    }
}
