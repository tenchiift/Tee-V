package oh;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.R;
import wh.k0.d;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30212a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30213b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30214c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30215d;

    public /* synthetic */ d1(Object obj, Object obj2, Object obj3, int i10) {
        this.f30212a = i10;
        this.f30213b = obj;
        this.f30214c = obj2;
        this.f30215d = obj3;
    }

    /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.Object, java.util.Map] */
    @Override // pc.a
    public final Object invoke() throws IOException {
        gg.a aVar;
        int i10 = this.f30212a;
        String[] strArr = xa.j.f36808a;
        int i11 = 0;
        Object obj = this.f30215d;
        Object obj2 = this.f30214c;
        ?? r10 = this.f30213b;
        switch (i10) {
            case 0:
                i1 i1Var = (i1) r10;
                i1Var.f30358c.f24130a.q().a(new hh.u(i11, (hh.v.a) obj, (hh.v.b) obj2));
                boolean z10 = vh.m1.f35931a;
                Activity activity = i1Var.f30356a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.map_channel_to_epg_after, activity, null);
                break;
            case 1:
                WeakReference<h3> weakReference = EditProviderActivity.f33392m;
                EditProviderActivity.a.a((Activity) r10, (og.v) obj2, null, (h3) obj);
                break;
            case 2:
                JsonReader jsonReader = (JsonReader) r10;
                vg.u0.d dVar = new vg.u0.d();
                ((ArrayList) obj2).add(dVar);
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new ah.h4(dVar, jsonReader, (String) obj));
                break;
            case 3:
                vh.r0 r0Var = (vh.r0) obj2;
                og.a0.a aVar2 = r0Var.f35982b;
                LinkedHashMap linkedHashMap = new LinkedHashMap((Map) r10);
                linkedHashMap.remove(((Map.Entry) obj).getKey());
                boolean zIsEmpty = linkedHashMap.isEmpty();
                String[] strArr2 = xa.k.f36809a;
                if (zIsEmpty) {
                    aVar2.f29897m.i(ah.a.f(11368778432512L, strArr2), null);
                } else {
                    ag.z<String, String> zVar = aVar2.f29897m;
                    String strF = ah.a.f(11390253268992L, strArr2);
                    ah.a.f(11411728105472L, strArr2);
                    zVar.i(strF, new JSONObject(linkedHashMap).toString());
                }
                vh.r0.d(null);
                r0Var.c();
                break;
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_new_cat), false, null, 14).q((Activity) r10, new ah.v2((pc.a) obj2, 14), new vh.k1((pc.l) obj));
                break;
            case 5:
                wh.a.a(new ch.m((ah.b0) obj, 11), new zf.a(ah.a.f(2521145802752L, strArr), ah.a.f(2555505541120L, strArr), dc.b0.g(new cc.j(ah.a.f(2572685410304L, strArr), (String) r10), new cc.j(ah.a.f(2598455214080L, strArr), (String) obj2)), true));
                break;
            case 6:
                wh.e eVar = (wh.e) r10;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.password);
                ah.a.f(9444633083904L, strArr);
                new sh.a3(string, false, null, 6).q(eVar.f36444a, new ah.d0(eVar, 16), new ah.e1(eVar, (String) obj2, (String) obj, 3));
                break;
            case 7:
                wh.e eVar2 = (wh.e) r10;
                wh.t0 t0Var = (wh.t0) obj;
                Activity activity2 = eVar2.f36444a;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider);
                ah.a.f(8950711844864L, strArr);
                sh.h hVar = new sh.h("☁ ".concat(string2), (pc.a) null, 6);
                hVar.f32805b = true;
                hVar.f32815m = new wh.o(eVar2);
                for (og.a0.a aVar3 : (Iterable) obj2) {
                    String str = aVar3.f29889d;
                    gg.a aVar4 = new gg.a(aVar3.f29895k ? 20 : 87);
                    List<wh.t0.b> list = t0Var.f36545g;
                    if (!(list instanceof Collection) || !list.isEmpty()) {
                        Iterator<T> it = list.iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                aVar = null;
                                break;
                            }
                            if (kotlin.jvm.internal.l.a(((wh.t0.b) it.next()).f36549a, aVar3.f29889d)) {
                                aVar = new gg.a(67);
                                break;
                            }
                        }
                    } else {
                        aVar = null;
                        break;
                        break;
                    }
                    sh.h.d(hVar, str, null, null, false, false, aVar4, null, aVar, null, null, null, false, null, null, false, new wh.t(aVar3, eVar2), 65374);
                }
                hVar.g(activity2);
                break;
            default:
                cc.n nVar2 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                wh.k0.d dVar2 = ((wh.k0) r10).new d((String) obj2, (String) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(dVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar2, jLongValue);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
