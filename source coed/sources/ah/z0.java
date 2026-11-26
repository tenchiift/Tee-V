package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import android.widget.FrameLayout;
import com.applovin.impl.v8;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Locale;
import java.util.NoSuchElementException;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1130a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1131b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1132c;

    public /* synthetic */ z0(int i10, Object obj, Object obj2) {
        this.f1130a = i10;
        this.f1131b = obj;
        this.f1132c = obj2;
    }

    public /* synthetic */ z0(d1.a aVar, ng.e eVar, ng.h hVar) {
        this.f1130a = 0;
        this.f1131b = aVar;
        this.f1132c = hVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v47, types: [T, java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v27, types: [T, java.lang.String] */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1130a;
        int i11 = 2;
        int i12 = 4;
        int i13 = 6;
        int i14 = 1;
        int i15 = 0;
        Object obj = this.f1132c;
        Object obj2 = this.f1131b;
        switch (i10) {
            case 0:
                ((d1.a) obj2).k((ng.h) obj);
                return cc.r.f5602a;
            case 1:
                ng.e eVar = ((hh.v) obj).f24130a;
                Iterator it = ((Iterable) ((hh.v.a) obj2).f24132b).iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                double dG = jd.a.g((String) it.next(), eVar.f29045c);
                while (it.hasNext()) {
                    dG = Math.max(dG, jd.a.g((String) it.next(), eVar.f29045c));
                }
                return Double.valueOf(dG);
            case 2:
                kg.z0 z0Var = (kg.z0) obj2;
                kg.k kVar = (kg.k) obj;
                kg.g3.a aVar = kg.g3.f26686i;
                kg.g3 g3Var = z0Var.f26994h;
                kg.g3.a.c(aVar, g3Var, Boolean.valueOf(!g3Var.l(true)));
                og.b0.h(g3Var.f26789a);
                pc.l<kg.k, cc.r> lVar = z0Var.f27000o;
                if (lVar != null) {
                    lVar.invoke(kVar);
                }
                if (kVar.f26826a instanceof MainActivity) {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    kg.v0.c cVar = new kg.v0.c(kVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(cVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
                    }
                }
                return cc.r.f5602a;
            case 3:
                Activity activity = (Activity) obj2;
                FrameLayout frameLayout = (FrameLayout) obj;
                if (lh.q.f27954a) {
                    lh.q.f27954a = false;
                    lh.q.a(frameLayout, activity);
                    lh.q.c(activity, frameLayout, SnappyFramed.STREAM_IDENTIFIER_FLAG);
                } else {
                    lh.q.f27954a = true;
                    lh.q.a(frameLayout, activity);
                    lh.q.c(activity, frameLayout, 90);
                }
                return cc.r.f5602a;
            case 4:
                pc.a aVar2 = (pc.a) obj;
                e2.f761a.getClass();
                i0.w(e2.f765e, (ng.c) obj2, null, false, 2);
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels);
                e2.f761a.getClass();
                ((oh.b0) obj2).p((Activity) obj, string, dc.s.r0(i0.l(e2.f765e, null, false, 51), new oh.f0()));
                return cc.r.f5602a;
            case 6:
                oh.p1 p1Var = (oh.p1) obj2;
                oh.p1.c cVar2 = (oh.p1.c) obj;
                oh.p1.c cVar3 = p1Var.V;
                if (cVar3 == null) {
                    cVar3 = null;
                }
                if (cVar3.f30508n.getVisibility() == 0) {
                    oh.p1.c cVar4 = p1Var.V;
                    (cVar4 == null ? null : cVar4).f30508n.requestFocus();
                } else {
                    cVar2.f30504i.requestFocus();
                }
                return cc.r.f5602a;
            case 7:
                new ch.o();
                jg.w wVar = new jg.w((qh.a) obj, 3);
                String[] strArr = xa.k.f36809a;
                a.f(144895016697856L, strArr);
                a.f(144916491534336L, strArr);
                ch.o.a(new zf.a(a.f(144929376436224L, strArr), a.f(144968031141888L, strArr), i12, Collections.singletonMap(a.f(144989505978368L, strArr), (String) obj2)), new ch.i(wVar, i15), new ch.j(wVar, i15));
                return cc.r.f5602a;
            case 8:
                sh.q1 q1Var = (sh.q1) obj2;
                nh.u uVar = q1Var.f33159e;
                m1 m1VarQ = uVar.f29190b.q();
                m1VarQ.getClass();
                m1VarQ.f902k = ((pg.m) obj).f31044v ? null : Boolean.TRUE;
                cc.r rVar = cc.r.f5602a;
                e2.f761a.getClass();
                v1 v1Var = e2.f769i;
                v1Var.getClass();
                cc.n nVar2 = ag.g0.f588c;
                v1Var.f1057f.a();
                og.i0.a.c(1, uVar, new hh.a0(q1Var, i11));
                return cc.r.f5602a;
            case 9:
                sh.q1 q1Var2 = (sh.q1) obj2;
                q1Var2.u(new ag.h(i13, q1Var2, (pc.a) obj));
                return cc.r.f5602a;
            case 10:
                Activity activity2 = (Activity) obj2;
                sh.q1 q1Var3 = (sh.q1) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_num_columns), ")"), new jg.y0(i13, q1Var3, activity2), i12);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
                if (string2.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string2.charAt(0);
                    string2 = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string2, 1);
                }
                sh.h.d(hVar, string2, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new b5(10, q1Var3, activity2), 65534);
                Iterator it2 = new uc.f(1, 10, 1).iterator();
                while (((uc.e) it2).f34761c) {
                    int iNextInt = ((uc.e) it2).nextInt();
                    sh.h.d(hVar, String.valueOf(iNextInt), null, null, false, iNextInt > 1, null, null, null, null, null, null, false, null, null, false, new jg.z0(iNextInt, q1Var3, activity2), 65518);
                }
                hVar.g(activity2);
                return cc.r.f5602a;
            case 11:
                pc.a aVar3 = (pc.a) obj2;
                final Activity activity3 = (Activity) obj;
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                new sh.c4(null, null, null, new f1(activity3, i14), new pc.q() { // from class: sh.d2
                    @Override // pc.q
                    public final Object invoke(Object obj3, Object obj4, Object obj5) {
                        Semaphore semaphore = vh.h0.f35876a;
                        Activity activity4 = activity3;
                        vh.h0.g(activity4, (ng.e) obj4, (ng.h) obj5, (ng.c) obj3);
                        return cc.r.f5602a;
                    }
                }, null, false, 207).m(activity3);
                return cc.r.f5602a;
            case 12:
                Integer num2 = (Integer) obj;
                sh.d dVar = (sh.d) ((WeakReference) obj2).get();
                if (dVar == null) {
                    return cc.r.f5602a;
                }
                if (dVar.c()) {
                    sh.w4 w4Var = dVar.f32751b;
                    if ((w4Var != null ? w4Var : null).isShowing()) {
                        cc.n nVar3 = ag.g0.f588c;
                        Integer num3 = -1;
                        long jLongValue2 = num3.longValue();
                        sh.t4 t4Var = new sh.t4(dVar);
                        if (jLongValue2 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(t4Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(t4Var, jLongValue2);
                        }
                    }
                } else {
                    dVar.l(num2);
                }
                return cc.r.f5602a;
            case 13:
                nh.u uVar2 = (nh.u) obj2;
                fg.c cVar5 = (fg.c) obj;
                if (!uVar2.f29189a.isFinishing() && kotlin.jvm.internal.l.a(uVar2.m(false), cVar5)) {
                    AtomicInteger atomicInteger = vh.e1.f35834a;
                    ArrayList arrayList = new ArrayList(vh.e1.d(cVar5.f22868a, false));
                    if (!arrayList.isEmpty()) {
                        ArrayList arrayList2 = new ArrayList();
                        int size = arrayList.size();
                        int i16 = 0;
                        while (i16 < size) {
                            Object obj3 = arrayList.get(i16);
                            i16++;
                            ng.h hVar2 = (ng.h) obj3;
                            e2.f761a.getClass();
                            if (i0.h(e2.f765e, hVar2.f29064a) != null) {
                                fg.c cVarA = hVar2.A();
                                if (cVar5.f22874g != cVarA.f22874g || cVar5.f22875h != cVarA.f22875h || !kotlin.jvm.internal.l.a(cVar5.f22876i, cVarA.f22876i)) {
                                    arrayList2.add(obj3);
                                }
                            }
                        }
                        Collection collectionF = vh.c0.f(arrayList2, null);
                        if (!collectionF.isEmpty()) {
                            fg.c cVarM = uVar2.m(false);
                            if (kotlin.jvm.internal.l.a(cVarM != null ? cVarM.f22868a : null, cVar5.f22868a)) {
                                uVar2.f29207t = dc.s.x0(collectionF);
                            }
                        }
                    }
                    return cc.r.f5602a;
                }
                return cc.r.f5602a;
            default:
                JsonReader jsonReader = (JsonReader) obj2;
                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                String[] strArr2 = xa.j.f36808a;
                a0Var.f27018a = a.f(1108101562368L, strArr2);
                kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                a0Var2.f27018a = a.f(1112396529664L, strArr2);
                cc.n nVar4 = ag.k.f605a;
                ag.k.d(jsonReader, new cg.j(a0Var, jsonReader, a0Var2, (String) obj));
                return new wh.t0.b((String) a0Var.f27018a, (String) a0Var2.f27018a);
        }
    }
}
