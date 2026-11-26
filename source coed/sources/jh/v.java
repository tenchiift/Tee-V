package jh;

import android.app.Activity;
import android.util.JsonReader;
import java.util.Iterator;
import java.util.Map;
import kg.g3;
import oh.d4;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26019a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26020b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26021c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26022d;

    public /* synthetic */ v(Object obj, Object obj2, Object obj3, int i10) {
        this.f26019a = i10;
        this.f26020b = obj;
        this.f26021c = obj2;
        this.f26022d = obj3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() {
        String string;
        int i10 = this.f26019a;
        Object obj = this.f26022d;
        Object obj2 = this.f26021c;
        Object obj3 = this.f26020b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.k.f605a;
                return xc.n.l0(ag.k.b((JsonReader) obj3, (String) obj2, ((a0) obj).f25837k)).toString();
            case 1:
                lh.f fVar = (lh.f) obj3;
                Activity activity = (Activity) obj2;
                cc.n nVar2 = (cc.n) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec);
                String[] strArr = xa.k.f36809a;
                ah.a.f(127049427582976L, strArr);
                sh.h hVar = new sh.h(string2, fVar, 4);
                g3.f26686i.getClass();
                Iterator it = g3.a.g().entrySet().iterator();
                while (it.hasNext()) {
                    cc.j jVar = (cc.j) ((Map.Entry) it.next()).getValue();
                    int iIntValue = ((Number) jVar.f5589b).intValue();
                    if (iIntValue == 0) {
                        string = ah.a.f(127113852092416L, strArr);
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                        ah.a.f(127118147059712L, strArr);
                    }
                    String str = string;
                    sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new oh.c(activity, jVar, fVar, nVar2, 1), 65534);
                    strArr = strArr;
                }
                hVar.g(activity);
                return cc.r.f5602a;
            case 2:
                og.a0.a aVar = (og.a0.a) obj3;
                a3 a3Var = new a3(aVar.f29889d, false, null, 14);
                a3.p(a3Var, aVar.f29889d, 2);
                a3Var.q((Activity) obj2, null, new ah.c0((oh.a3) obj, 6));
                return cc.r.f5602a;
            default:
                ((d4) obj3).W((j) obj2, (j) obj);
                return cc.r.f5602a;
        }
    }
}
