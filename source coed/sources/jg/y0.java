package jg;

import ah.b5;
import ah.e2;
import ah.t2;
import android.app.Activity;
import android.os.Handler;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.Semaphore;
import sh.g2;
import sh.h2;
import sh.k2;
import sh.k3;
import sh.k3.f;
import sh.l2;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.StudioActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25815a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25816b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25817c;

    public /* synthetic */ y0(int i10, Object obj, Object obj2) {
        this.f25815a = i10;
        this.f25816b = obj;
        this.f25817c = obj2;
    }

    /* JADX WARN: Type inference failed for: r0v50, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // pc.a
    public final Object invoke() {
        ag.y<jh.j> yVar;
        String strF;
        int i10 = this.f25815a;
        ng.e eVar = null;
        Object obj = this.f25817c;
        Object obj2 = this.f25816b;
        switch (i10) {
            case 0:
                StudioActivity.u((StudioActivity) obj2, (String) obj);
                break;
            case 1:
                studio.scillarium.ottnavigator.i iVar = (studio.scillarium.ottnavigator.i) obj2;
                sh.x xVar = (sh.x) obj;
                ArrayList arrayList = new ArrayList();
                studio.scillarium.ottnavigator.f.a aVar = iVar.f33616b.f33540c;
                jh.j jVar = (aVar != null ? aVar : null).f33567f;
                if (jVar != null) {
                    jh.j jVar2 = jVar.f25965a;
                    if (jVar2 != null && (yVar = jVar2.f25968d) != null) {
                        Iterator it = yVar.iterator();
                        while (true) {
                            ag.y.a aVar2 = (ag.y.a) it;
                            if (!aVar2.hasNext()) {
                                break;
                            }
                            jh.j jVar3 = (jh.j) aVar2.next();
                            if (jVar3.f25967c.j == jVar.f25967c.j) {
                                arrayList.add(jVar3);
                            }
                        }
                    }
                    cc.n nVar = ag.g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    y1 y1Var = new y1(xVar, arrayList, iVar, jVar);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(y1Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(y1Var, jLongValue);
                    }
                }
                break;
            case 2:
                LinkedHashSet<T> linkedHashSet = ((lh.t) obj2).f27966e;
                if (linkedHashSet.contains(obj)) {
                    linkedHashSet.remove(obj);
                } else {
                    linkedHashSet.add((T) obj);
                }
                break;
            case 3:
                Activity activity = (Activity) obj;
                og.a0.a aVar3 = ((og.m) obj2).f30064a;
                if (aVar3 == null) {
                    aVar3 = null;
                }
                new sh.a(aVar3, null, null, 14).m(activity);
                break;
            case 4:
                ng.h hVar = (ng.h) obj2;
                nh.f0 f0Var = (nh.f0) obj;
                long jV = hVar.v() - (hVar.p() / ((long) 2));
                e2.f761a.getClass();
                ah.v0 v0Var = e2.f766f;
                nh.u uVar = f0Var.f29124b;
                PlayerActivity playerActivity = f0Var.f29123a;
                ng.e eVar2 = uVar.f29190b;
                v0Var.getClass();
                fg.c cVarG = ah.v0.g(eVar2, jV, true);
                cc.n nVar2 = ag.g0.f588c;
                if (cVarG == null) {
                    Semaphore semaphore = vh.h0.f35876a;
                    ng.h hVarA = vh.h0.a(hVar.v(), uVar.f29190b);
                    nh.m mVar = playerActivity.L;
                    nh.m.a(mVar != null ? mVar : null, new b5(5, f0Var, hVarA));
                } else {
                    nh.m mVar2 = playerActivity.L;
                    nh.m.a(mVar2 != null ? mVar2 : null, new t2(3, cVarG, f0Var));
                }
                break;
            case 5:
                oh.n1 n1Var = (oh.n1) obj2;
                cc.n nVar3 = (cc.n) obj;
                e2.f761a.getClass();
                int i11 = 0;
                List listL = ah.i0.l(e2.f765e, n1Var.f30451b, false, 50);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj3 : listL) {
                    ng.e eVar3 = (ng.e) obj3;
                    if (((int[]) nVar3.getValue()).length != 0) {
                        if (dc.k.s(eVar3.f29054m, (int[]) nVar3.getValue())) {
                        }
                    }
                    arrayList2.add(obj3);
                }
                ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList2));
                int size = arrayList2.size();
                int i12 = 0;
                while (i12 < size) {
                    Object obj4 = arrayList2.get(i12);
                    i12++;
                    arrayList3.add(((ng.e) obj4).q());
                }
                int size2 = arrayList3.size();
                while (i11 < size2) {
                    Object obj5 = arrayList3.get(i11);
                    i11++;
                    ah.m1 m1Var = (ah.m1) obj5;
                    if (kotlin.jvm.internal.l.a(m1Var.f910s, Boolean.TRUE)) {
                        m1Var.f910s = Boolean.FALSE;
                        cc.r rVar = cc.r.f5602a;
                        e2.f761a.getClass();
                        ah.v1 v1Var = e2.f769i;
                        v1Var.getClass();
                        cc.n nVar4 = ag.g0.f588c;
                        v1Var.f1057f.a();
                    }
                }
                new oh.n1(n1Var.f30450a, n1Var.f30451b, null, n1Var.f30453d, null, 32);
                break;
            case 6:
                ((sh.q1) obj2).p((Activity) obj);
                break;
            case 7:
                new g2((Activity) obj2, new ah.q1((pc.a) obj, 9));
                break;
            case 8:
                ng.e eVar4 = (ng.e) obj2;
                h2 h2Var = (h2) obj;
                Integer num2 = -1;
                og.m mVarA = og.a0.a(eVar4);
                if (mVarA != null && (strF = mVarA.f(eVar4)) != null) {
                    cc.n nVar5 = ag.g0.f588c;
                    long jLongValue2 = num2.longValue();
                    k2 k2Var = new k2(h2Var, strF, eVar4);
                    if (jLongValue2 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(k2Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(k2Var, jLongValue2);
                    }
                    e2.f761a.getClass();
                    ah.v0 v0Var2 = e2.f766f;
                    long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                    v0Var2.getClass();
                    fg.c cVarF = ah.v0.f(jCurrentTimeMillis, eVar4);
                    if (cVarF != null) {
                        h2.a aVar4 = h2Var.f32872g;
                        if (aVar4 == null) {
                            ah.a.f(139998753980416L, xa.k.f36809a);
                            aVar4 = null;
                        }
                        TextView textView = aVar4.f32881h;
                        long jLongValue3 = num2.longValue();
                        l2 l2Var = new l2(textView != null ? new WeakReference(textView) : null, h2Var, cVarF);
                        if (jLongValue3 <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(l2Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(l2Var, jLongValue3);
                        }
                    }
                }
                break;
            default:
                ng.e eVar5 = (ng.e) obj2;
                k3 k3Var = (k3) obj;
                if (eVar5 == null) {
                    mh.p pVar = (mh.p) k3Var.f32950f.get(2);
                    Object objH = pVar != null ? pVar.h() : null;
                    if (objH instanceof ng.e) {
                        eVar = (ng.e) objH;
                    }
                } else {
                    eVar = eVar5;
                }
                List<Object> listF = k3Var.f32946b.f(eVar);
                Object objC = k3Var.c(listF, eVar);
                cc.n nVar6 = ag.g0.f588c;
                Integer num3 = -1;
                long jLongValue4 = num3.longValue();
                k3.f fVar = k3Var.new f(listF, objC);
                if (jLongValue4 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(fVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(fVar, jLongValue4);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
