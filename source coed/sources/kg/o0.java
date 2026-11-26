package kg;

import ah.l4;
import ah.w4;
import ah.x3;
import android.app.Activity;
import android.text.TextUtils;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class o0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26872a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26873b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26874c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26875d;

    public /* synthetic */ o0(Object obj, Object obj2, Object obj3, int i10) {
        this.f26872a = i10;
        this.f26873b = obj;
        this.f26874c = obj2;
        this.f26875d = obj3;
    }

    public /* synthetic */ o0(ArrayList arrayList, k kVar, c3 c3Var) {
        this.f26872a = 1;
        this.f26874c = arrayList;
        this.f26875d = c3Var;
        this.f26873b = kVar;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x01a4  */
    @Override // pc.a
    public final Object invoke() throws IOException {
        int i10 = 2;
        String str = null;
        switch (this.f26872a) {
            case 0:
                k kVar = (k) this.f26873b;
                z0 z0Var = (z0) this.f26874c;
                z0 z0Var2 = (z0) this.f26875d;
                Activity activity = kVar.f26826a;
                ah.a.f(26431228739584L, xa.k.f36809a);
                wh.n0 n0Var = v0.f26937d;
                if (n0Var != null) {
                    n0Var.invoke(activity);
                } else {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    studio.scillarium.ottnavigator.b.a.b().b();
                    HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
                    v0.f(kVar, z0Var, z0Var2, null, 8);
                    cc.r rVar = cc.r.f5602a;
                }
                break;
            case 1:
                ArrayList arrayList = (ArrayList) this.f26874c;
                c3 c3Var = (c3) this.f26875d;
                k kVar2 = (k) this.f26873b;
                arrayList.remove(c3Var);
                g3.a.c(g3.f26686i, g3.f26725o4, ag.h0.E(dc.s.h0(arrayList, com.huawei.openalliance.ad.constant.w.aG, null, null, null, 62)));
                n1.a(kVar2);
                break;
            case 2:
                Activity activity2 = (Activity) this.f26873b;
                w4 w4Var = new w4(i10, (pc.l) this.f26874c, (ng.e) this.f26875d);
                if (g3.Y.l(true)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        cc.n nVar = x3.f1092a;
                        if (x3.c(2)) {
                            boolean z10 = vh.m1.f35931a;
                            vh.m1.B(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                            x3.d(activity2, 2, true, new ng.a(w4Var, 1));
                        } else {
                            w4Var.invoke();
                        }
                    } else {
                        w4Var.invoke();
                    }
                } else {
                    w4Var.invoke();
                }
                break;
            case 3:
                final og.a0.a aVar = (og.a0.a) this.f26873b;
                final Activity activity3 = (Activity) this.f26874c;
                final oh.a3 a3Var = new oh.a3(aVar, activity3, (oh.h3) this.f26875d);
                sh.h hVar = new sh.h(aVar.f29889d, (pc.a) null, 6);
                String strD = vh.y0.d(aVar, aVar.f29890e, null, 4);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto);
                String[] strArr = xa.k.f36809a;
                ah.a.f(130283537956864L, strArr);
                sh.h.d(hVar, string, strD, null, false, false, null, null, null, null, null, null, false, null, null, false, new l4(4, a3Var, strD), 65532);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_edit);
                ah.a.f(130352257433600L, strArr);
                sh.h.d(hVar, string2, aVar.f29889d, null, false, false, null, null, null, null, null, null, false, null, null, false, new jh.v(aVar, activity3, a3Var, i10), 65532);
                og.a0 a0Var = og.a0.f29882a;
                final int size = ((Collection) og.a0.f29883b).size();
                if (size > 1) {
                    String strH0 = xc.n.h0(aVar.f29889d, ' ');
                    final String str2 = TextUtils.isDigitsOnly(strH0) ? strH0 : null;
                    String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_priority);
                    ah.a.f(130420976910336L, strArr);
                    sh.h.d(hVar, string3, str2, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.b3
                        @Override // pc.a
                        public final Object invoke() {
                            Integer numN;
                            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_priority);
                            ah.a.f(130214818480128L, xa.k.f36809a);
                            sh.h hVar2 = new sh.h(string4, (pc.a) null, 6);
                            Iterator it = new uc.f(1, size + 1, 1).iterator();
                            while (((uc.e) it).f34761c) {
                                final int iNextInt = ((uc.e) it).nextInt();
                                final String str3 = str2;
                                if (str3 == null || (numN = xc.k.n(10, str3)) == null || numN.intValue() != iNextInt) {
                                    String strValueOf = String.valueOf(iNextInt);
                                    final a3 a3Var2 = a3Var;
                                    final og.a0.a aVar2 = aVar;
                                    sh.h.d(hVar2, strValueOf, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.d3
                                        @Override // pc.a
                                        public final Object invoke() {
                                            String str4 = str3;
                                            int i11 = iNextInt;
                                            og.a0.a aVar3 = aVar2;
                                            a3Var2.invoke(str4 == null ? androidx.appcompat.widget.z.e(i11, " ", aVar3.f29889d) : xc.l.u(aVar3.f29889d, str4, String.valueOf(i11), false));
                                            return cc.r.f5602a;
                                        }
                                    }, 65534);
                                } else {
                                    sh.h.d(hVar2, String.valueOf(iNextInt), null, null, false, false, null, null, null, null, null, null, true, null, null, false, new ah.w(14), 63486);
                                }
                            }
                            hVar2.g(activity3);
                            return cc.r.f5602a;
                        }
                    }, 65532);
                }
                hVar.g(activity3);
                break;
            case 4:
                nh.u uVar = (nh.u) this.f26873b;
                ng.h hVar2 = (ng.h) this.f26874c;
                ng.e eVar = (ng.e) this.f26875d;
                PlayerActivity playerActivity = uVar.f29189a;
                ng.c cVar = eVar.f29048f;
                if (cVar != null || cVar != null) {
                    str = cVar.f29019c;
                }
                PlayerActivity.B(playerActivity, 1, hVar2, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                break;
            default:
                ch.m mVar = (ch.m) this.f26873b;
                ag.y yVar = (ag.y) this.f26874c;
                og.a0.a aVar2 = (og.a0.a) this.f26875d;
                ArrayList arrayList2 = new ArrayList();
                Iterator it = yVar.iterator();
                while (true) {
                    ag.y.a aVar3 = (ag.y.a) it;
                    if (!aVar3.hasNext()) {
                        mVar.invoke(new ArrayList(arrayList2));
                        break;
                    } else {
                        Object next = aVar3.next();
                        if (next instanceof ng.e) {
                            if (((ng.e) next).f29054m == aVar2.f29886a) {
                                arrayList2.add(next);
                            }
                        } else if ((next instanceof jh.j) && ((jh.j) next).f25969e == aVar2.f29886a) {
                            arrayList2.add(next);
                        }
                    }
                }
                break;
        }
        return cc.r.f5602a;
    }
}
