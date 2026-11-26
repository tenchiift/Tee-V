package ag;

import ah.a1;
import ah.e2;
import ah.i0;
import ah.m3;
import ah.p3;
import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.util.JsonReader;
import android.util.JsonToken;
import android.view.View;
import android.widget.EditText;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Set;
import kg.c3;
import kg.l1;
import kg.m1;
import kg.o0;
import oh.h3;
import oh.i1;
import oh.n1;
import pg.m.d;
import sh.a3;
import studio.scillarium.ottnavigator.R;
import vh.t0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f599b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f600c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f601d;

    public /* synthetic */ i(Object obj, Object obj2, Object obj3, int i10) {
        this.f598a = i10;
        this.f599b = obj;
        this.f600c = obj2;
        this.f601d = obj3;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        int i10 = 4;
        int i11 = 1;
        int i12 = 0;
        int i13 = 2;
        switch (this.f598a) {
            case 0:
                JsonReader jsonReader = (JsonReader) this.f599b;
                String str = (String) this.f600c;
                Set set = (Set) this.f601d;
                JsonToken jsonTokenPeek = jsonReader.peek();
                if ((jsonTokenPeek != null ? k.a.f606a[jsonTokenPeek.ordinal()] : -1) == 2) {
                    return String.valueOf(jsonReader.nextInt());
                }
                cc.n nVar = k.f605a;
                return k.b(jsonReader, str, set);
            case 1:
                kg.k kVar = (kg.k) this.f599b;
                c3 c3Var = (c3) this.f600c;
                ArrayList arrayList = (ArrayList) this.f601d;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_vod_sources), new l1(kVar, i12), i10);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url), c3Var.f26531b, null, false, false, null, 2302, null, null, null, null, false, null, null, false, new hh.t(arrayList, kVar, c3Var), 65468);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename), c3Var.f26530a, null, false, false, null, 1108, null, null, null, null, false, null, null, false, new jh.z(c3Var, kVar, arrayList, i11), 65468);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete), null, null, false, false, null, 447, null, null, null, null, false, null, null, false, new o0(arrayList, kVar, c3Var), 65470);
                hVar.g(kVar.f26826a);
                return cc.r.f5602a;
            case 2:
                return Boolean.valueOf(og.h.a((og.h) this.f599b, (Context) this.f600c, (File) this.f601d));
            case 3:
                ng.c cVar = (ng.c) this.f599b;
                pc.a aVar = (pc.a) this.f600c;
                Activity activity = (Activity) this.f601d;
                e2.f761a.getClass();
                i0.w(e2.f765e, cVar, null, true, 2);
                if (aVar != null) {
                    aVar.invoke();
                }
                new n1(activity, null, cVar, aVar, new jh.r(cVar, aVar, i13), 18);
                return cc.r.f5602a;
            case 4:
                ((i1) this.f599b).a((ArrayList) this.f600c, (hh.v.b) this.f601d, null);
                return cc.r.f5602a;
            case 5:
                Activity activity2 = (Activity) this.f599b;
                og.v vVar = (og.v) this.f600c;
                new a3("PIN", true, null, 4).q(activity2, null, new m3(i12, new p3(activity2, vVar), new ch.n(vVar, activity2, (h3) this.f601d, i13)));
                return cc.r.f5602a;
            case 6:
                pg.m mVar = (pg.m) this.f599b;
                String str2 = (String) this.f600c;
                c5.n1 n1Var = (c5.n1) this.f601d;
                nh.u uVar = mVar.f29996a;
                String strD = uVar.d(uVar.f29194f);
                if (strD == null) {
                    return cc.r.f5602a;
                }
                cc.n nVar2 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                pg.m.d dVar = mVar.new d(strD, str2, n1Var);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                }
                return cc.r.f5602a;
            case 7:
                a3 a3Var = (a3) this.f599b;
                String str3 = (String) this.f600c;
                Activity activity3 = (Activity) this.f601d;
                EditText editText = a3Var.f32693l;
                if (editText == null) {
                    editText = null;
                }
                editText.setText(str3);
                a3Var.o(activity3);
                View view = a3Var.f32694m;
                (view != null ? view : null).requestFocus();
                return cc.r.f5602a;
            case 8:
                JsonReader jsonReader2 = (JsonReader) this.f599b;
                LinkedHashMap linkedHashMap = (LinkedHashMap) this.f600c;
                hh.n nVar3 = (hh.n) this.f601d;
                fg.c cVar2 = new fg.c();
                cc.n nVar4 = k.f605a;
                k.d(jsonReader2, new j(cVar2, jsonReader2));
                ng.e eVar = (ng.e) linkedHashMap.get(cVar2.f22876i);
                if (eVar != null) {
                    long j = cVar2.f22874g;
                    if (j > 0 && cVar2.f22875h > j && !xc.n.J(cVar2.f22868a)) {
                        cVar2.f22876i = eVar.f29043a;
                        synchronized (nVar3) {
                            try {
                                if (!kotlin.jvm.internal.l.a(nVar3.f24096c, eVar)) {
                                    nVar3.b();
                                    nVar3.f24097d.clear();
                                    nVar3.f24096c = eVar;
                                }
                                nVar3.f24097d.add(cVar2);
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                }
                return cc.r.f5602a;
            case 9:
                cg.w wVar = (cg.w) this.f599b;
                String str4 = (String) this.f600c;
                pc.a aVar2 = (pc.a) this.f601d;
                ch.o oVar = new ch.o();
                t0 t0Var = new t0(wVar, str4, aVar2);
                String[] strArr = xa.k.f36809a;
                ah.a.f(144774757613568L, strArr);
                oVar.c(ah.a.f(144787642515456L, strArr), dc.v.f21756a, new ch.g(t0Var, i12));
                return cc.r.f5602a;
            default:
                wh.e eVar2 = (wh.e) this.f599b;
                String str5 = (String) this.f600c;
                String str6 = (String) this.f601d;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
                ah.a.f(9526237462528L, xa.j.f36808a);
                new a3(string, false, null, 6).q(eVar2.f36444a, new a1(eVar2, 14), new m1(eVar2, str5, str6, i13));
                return cc.r.f5602a;
        }
    }
}
