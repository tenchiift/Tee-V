package mg;

import ag.g0;
import ag.h0;
import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashSet;
import og.a0;
import oh.d1;
import oh.h3;
import sh.p3;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;
import vh.m1;
import vh.y0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f28439a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f28440b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f28441c;

    public /* synthetic */ s(int i10, Object obj, Object obj2) {
        this.f28439a = i10;
        this.f28440b = obj;
        this.f28441c = obj2;
    }

    public /* synthetic */ s(ArrayList arrayList, JsonReader jsonReader) {
        this.f28439a = 6;
        this.f28441c = arrayList;
        this.f28440b = jsonReader;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int iR;
        int i10 = this.f28439a;
        String str = null;
        Object obj2 = this.f28440b;
        Object obj3 = this.f28441c;
        switch (i10) {
            case 0:
                t.a aVar = (t.a) obj2;
                ArrayList arrayList = (ArrayList) obj3;
                ag.m mVar = (ag.m) obj;
                byte bV = mVar.f608a.v();
                oe.m mVar2 = mVar.f608a;
                if (mVar2.d() == oe.b.f29812f) {
                    mVar2.D();
                    iR = 0;
                } else {
                    iR = mVar2.r();
                }
                Integer numValueOf = Integer.valueOf(iR);
                if (iR <= 0) {
                    numValueOf = null;
                }
                if (numValueOf != null) {
                    int iIntValue = numValueOf.intValue();
                    for (int i11 = 0; i11 < iIntValue; i11++) {
                        pc.p pVar = aVar.f28445c;
                        if (pVar == null) {
                            pVar = null;
                        }
                        arrayList.add(pVar.invoke(mVar, Byte.valueOf(bV)));
                    }
                }
                break;
            case 1:
                ng.c cVar = (ng.c) obj3;
                ng.e eVar = (ng.e) obj;
                PlayerActivity playerActivity = ((nh.o) obj2).f29152a;
                if (cVar != null) {
                    str = cVar.f29019c;
                } else {
                    ng.c cVar2 = eVar.f29048f;
                    if (cVar2 != null) {
                        str = cVar2.f29019c;
                    }
                }
                PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                break;
            case 2:
                h3 h3Var = (h3) obj2;
                Activity activity = (Activity) obj3;
                og.v vVar = (og.v) obj;
                String[] strArr = xa.k.f36809a;
                if (vVar == null) {
                    boolean z10 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
                    ah.a.f(129720897241088L, strArr);
                    m1.B(activity, string, null);
                } else if ((vVar.f30097f & 16) == 16) {
                    a0.a aVar2 = new a0.a(vVar.f30092a, vVar.b(), vVar);
                    aVar2.f29889d = y0.d(aVar2, null, null, 14);
                    aVar2.f29895k = true;
                    new sh.a(aVar2, vVar, new dh.i(h3Var, 4), 2).m(activity);
                } else if ((vVar.f30095d & 128) == 128) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.try_pin_activation);
                    ah.a.f(129789616717824L, strArr);
                    Integer num = 10;
                    sh.h.a.a(activity, string2, vVar.b(), null, new ag.a0((long) (num.doubleValue() * 1000)), new d1(activity, vVar, h3Var, 1), new ag.i(activity, vVar, h3Var, 5), 8);
                } else {
                    WeakReference<h3> weakReference = EditProviderActivity.f33392m;
                    EditProviderActivity.a.a(activity, vVar, null, h3Var);
                }
                break;
            case 3:
                lh.f fVar = (lh.f) obj2;
                oh.p pVar2 = (oh.p) obj3;
                String strE = h0.E((String) obj);
                if (strE != null) {
                    pVar2.invoke(strE);
                } else {
                    fVar.invoke();
                }
                break;
            case 4:
                ((sh.h.c) obj).a(((HashSet) obj2).contains(Integer.valueOf(((a0.a) obj3).f29886a)));
                break;
            case 5:
                p3 p3Var = (p3) obj2;
                cc.n nVar = g0.f588c;
                ListWDesc listWDesc = p3Var.f33087b;
                Integer num2 = -1;
                long jLongValue = num2.longValue();
                p3.q qVar = new p3.q(listWDesc != null ? new WeakReference(listWDesc) : null, p3Var, obj3);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(qVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(qVar, jLongValue);
                }
                break;
            default:
                ArrayList arrayList2 = (ArrayList) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                if (kotlin.jvm.internal.l.a((String) obj, "kid")) {
                    arrayList2.add(jsonReader.nextString());
                } else {
                    jsonReader.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
