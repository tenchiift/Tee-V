package oh;

import ah.l4;
import android.app.Activity;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30155a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f30156b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Serializable f30157c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f30158d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30159e;

    public /* synthetic */ c(Activity activity, Serializable serializable, pc.a aVar, Object obj, int i10) {
        this.f30155a = i10;
        this.f30156b = activity;
        this.f30157c = serializable;
        this.f30158d = aVar;
        this.f30159e = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30155a;
        int i11 = 4;
        String[] strArr = xa.k.f36809a;
        Object obj = this.f30159e;
        Serializable serializable = this.f30157c;
        switch (i10) {
            case 0:
                ng.c cVar = (ng.c) serializable;
                Activity activity = this.f30156b;
                pc.a aVar = this.f30158d;
                hh.k kVar = new hh.k(cVar, activity, aVar, (pc.l) obj, 1);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_category);
                ah.a.f(122964913684480L, strArr);
                sh.h hVar = new sh.h(string, kVar, 4);
                String str = cVar.p().f993g;
                if (str != null) {
                    String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                    ah.a.f(123033633161216L, strArr);
                    sh.h.d(hVar, string2, str, null, false, false, null, 883, null, null, null, null, false, null, null, false, new l4(2, cVar, aVar), 65468);
                }
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_new_cat);
                ah.a.f(123102352637952L, strArr);
                sh.h.d(hVar, string3, null, null, false, false, null, 1044, null, null, null, null, false, null, null, false, new hh.k(activity, kVar, cVar, aVar, 2), 65470);
                ah.e2.f761a.getClass();
                List listJ = ah.i0.j(ah.e2.f765e, 5);
                ArrayList arrayList = new ArrayList();
                Iterator it = listJ.iterator();
                while (it.hasNext()) {
                    String str2 = ((ng.c) it.next()).p().f993g;
                    if (str2 != null) {
                        arrayList.add(str2);
                    }
                }
                for (String str3 : dc.s.r0(dc.s.V(arrayList), new t(0))) {
                    sh.h.d(hVar, str3, null, null, false, false, null, 586, null, null, null, null, false, null, null, false, new jh.w((Object) cVar, aVar, str3, 2), 65470);
                }
                hVar.g(activity);
                break;
            default:
                cc.j jVar = (cc.j) serializable;
                lh.f fVar = (lh.f) this.f30158d;
                List list = (List) ((cc.n) obj).getValue();
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec);
                ah.a.f(126911988629504L, strArr);
                int iIntValue = ((Number) jVar.f5589b).intValue();
                if (iIntValue == 0) {
                    ah.a.f(126976413138944L, strArr);
                } else {
                    studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                    ah.a.f(126980708106240L, strArr);
                }
                new lh.t(this.f30156b, list, fVar, new kg.t1(28)).b(null, new com.unity3d.services.core.configuration.a(jVar, i11));
                break;
        }
        return cc.r.f5602a;
    }
}
