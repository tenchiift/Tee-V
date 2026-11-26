package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.util.LruCache;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentLinkedQueue;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f929a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f930b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f931c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f932d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f933e;

    public /* synthetic */ n3(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f929a = i10;
        this.f930b = obj;
        this.f931c = obj2;
        this.f932d = obj3;
        this.f933e = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x01fa  */
    /* JADX WARN: Code duplicated, block: B:75:0x022d  */
    @Override // pc.a
    public final Object invoke() throws IOException {
        pc.a<String> aVar;
        String strE;
        long jDoubleValue;
        int i10 = this.f929a;
        String[] strArr = xa.k.f36809a;
        int i11 = 1;
        int i12 = 3;
        vg.a1.f fVar = null;
        Object obj = this.f933e;
        Object obj2 = this.f932d;
        Object obj3 = this.f931c;
        Object obj4 = this.f930b;
        switch (i10) {
            case 0:
                og.a0.a aVar2 = (og.a0.a) obj4;
                String str = (String) obj3;
                p3 p3Var = (p3) obj2;
                ch.n nVar = (ch.n) obj;
                og.m mVar = aVar2.j;
                if (mVar == null) {
                    mVar = null;
                }
                if (mVar.E(str)) {
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    o3 o3Var = new o3(nVar, aVar2);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(o3Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(o3Var, jLongValue);
                    }
                } else {
                    og.a0 a0Var = og.a0.f29882a;
                    kg.g3.f26686i.getClass();
                    a0Var.n(aVar2, kg.g3.a.f());
                    boolean z10 = vh.m1.f35931a;
                    Activity activity = p3Var.f962a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    a3.c.e(R.string.error_occurred, activity, null);
                }
                break;
            case 1:
                kg.z0 z0Var = (kg.z0) obj4;
                kg.k kVar = (kg.k) obj3;
                kg.z0 z0Var2 = (kg.z0) obj2;
                kg.z0 z0Var3 = (kg.z0) obj;
                pc.l<kg.k, cc.r> lVar = z0Var.f27001p;
                cg.z zVar = z0Var.f26995i;
                if (lVar != null) {
                    kVar.j = new cg.d(kVar, z0Var2, z0Var3, i12);
                    lVar.invoke(kVar);
                } else {
                    pc.l<kg.k, String> lVar2 = z0Var.f26988b;
                    if (lVar2 == null || (strE = (String) lVar2.invoke(kVar)) == null) {
                        aVar = zVar.f5935k;
                        if (aVar != null || (strE = (String) aVar.invoke()) == null) {
                            strE = "";
                        } else if (strE.length() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            char cCharAt = strE.charAt(0);
                            strE = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), strE, 1);
                        }
                    } else {
                        if (strE.length() > 0) {
                            StringBuilder sb3 = new StringBuilder();
                            char cCharAt2 = strE.charAt(0);
                            strE = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), strE, 1);
                        }
                        if (strE == null) {
                            aVar = zVar.f5935k;
                            if (aVar != null) {
                                strE = "";
                            } else {
                                strE = "";
                            }
                        }
                    }
                    sh.a3 a3Var = new sh.a3(strE, zVar.f5931f, null, 12);
                    sh.a3.p(a3Var, zVar.c(), 2);
                    a3Var.q(kVar.f26826a, null, new bg.e(z0Var, kVar, z0Var2, i11));
                }
                break;
            case 2:
                cc.n nVar3 = (cc.n) obj2;
                pc.a aVar3 = (pc.a) obj;
                List list = (List) nVar3.getValue();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
                a.f(126095944843264L, strArr);
                lh.t tVar = new lh.t((Activity) obj4, list, (lh.f) obj3, new kg.t1(27));
                List list2 = (List) nVar3.getValue();
                ArrayList arrayList = new ArrayList();
                for (Object obj5 : list2) {
                    if (kotlin.jvm.internal.l.a(((ng.e) obj5).q().f910s, Boolean.TRUE)) {
                        arrayList.add(obj5);
                    }
                }
                tVar.b(arrayList, new com.unity3d.services.core.configuration.a(aVar3, i12));
                break;
            case 3:
                ng.c cVar = (ng.c) obj4;
                r rVarP = cVar.p();
                rVarP.getClass();
                a.f(125675038048256L, strArr);
                rVarP.f992f = (Integer) obj;
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                e2.f769i.m();
                oh.u.c(cVar, (Activity) obj3, (pc.a) obj2, 8);
                break;
            case 4:
                sh.p3 p3Var2 = (sh.p3) obj4;
                ng.e eVar = (ng.e) obj3;
                sh.p3.j jVar = (sh.p3.j) obj2;
                sh.p3.d dVar = (sh.p3.d) obj;
                cc.n nVar4 = p3Var2.f33093h;
                if (((Number) nVar4.getValue()).intValue() == 0 || !eVar.f29052k) {
                    jDoubleValue = 0;
                } else {
                    cc.n nVar5 = ag.g0.f588c;
                    jDoubleValue = (long) (((Number) nVar4.getValue()).doubleValue() * 3600000);
                }
                e2.f761a.getClass();
                i0 i0Var = e2.f765e;
                ng.h hVarU = i0.u(i0Var, eVar, false, jDoubleValue, 2);
                if (hVarU.f29073k == null && j2.c(0L, eVar)) {
                    hVarU = i0.u(i0Var, eVar, false, jDoubleValue, 2);
                }
                LruCache<String, cc.j<Long, ng.h>> lruCache = sh.p3.f33085v;
                String str2 = eVar.f29043a;
                cc.n nVar6 = ag.g0.f588c;
                lruCache.put(str2, new cc.j(Long.valueOf(System.currentTimeMillis() + ag.g0.f586a), hVarU));
                ListWDesc listWDesc = p3Var2.f33087b;
                Integer num2 = -1;
                long jLongValue2 = num2.longValue();
                sh.u3 u3Var = new sh.u3(listWDesc != null ? new WeakReference(listWDesc) : null, jVar, eVar, dVar);
                if (jLongValue2 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(u3Var);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(u3Var, jLongValue2);
                }
                break;
            default:
                vg.a1 a1Var = (vg.a1) obj4;
                d5.a aVar4 = (d5.a) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                ArrayList arrayList2 = (ArrayList) obj;
                vg.a1.f fVar2 = new vg.a1.f();
                try {
                    cc.n nVar7 = ag.k.f605a;
                    ag.k.d(jsonReader, new u2(3, fVar2, jsonReader));
                    fVar = fVar2;
                } catch (Exception unused) {
                    cc.n nVar8 = ag.g0.f588c;
                    ConcurrentLinkedQueue concurrentLinkedQueue = aVar4.f748a;
                    og.a0.a aVar5 = a1Var.f35511a.f30064a;
                    if (aVar5 == null) {
                        aVar5 = null;
                    }
                    String str3 = aVar5.f29889d;
                    Object objValueOf = fVar2.f35553a;
                    if (objValueOf == null) {
                        objValueOf = Integer.valueOf(fVar2.f35554b);
                    }
                    concurrentLinkedQueue.add(str3 + ": invalid item (" + objValueOf + "): " + jsonReader);
                    jsonReader.skipValue();
                }
                if (fVar != null) {
                    arrayList2.add(fVar);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
