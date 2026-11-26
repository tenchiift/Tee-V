package oh;

import android.app.Activity;
import android.util.JsonReader;
import com.applovin.impl.v8;
import java.io.Serializable;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30309a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30310b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30311c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Serializable f30312d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30313e;

    public /* synthetic */ h(Object obj, Object obj2, Serializable serializable, Object obj3, int i10) {
        this.f30309a = i10;
        this.f30310b = obj;
        this.f30311c = obj2;
        this.f30312d = serializable;
        this.f30313e = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30309a;
        int i11 = 1;
        Object obj = this.f30313e;
        Serializable serializable = this.f30312d;
        Object obj2 = this.f30311c;
        Object obj3 = this.f30310b;
        switch (i10) {
            case 0:
                Activity activity = (Activity) obj3;
                ah.x3.d(activity, 2, true, new kg.r0(activity, (lh.f) obj2, (cc.n) serializable, (pc.a) obj, 1));
                break;
            case 1:
                JsonReader jsonReader = (JsonReader) obj3;
                vg.u0.a aVar = new vg.u0.a();
                ((ArrayList) obj2).add(aVar);
                cc.n nVar = ag.k.f605a;
                ag.k.d(jsonReader, new vg.c(jsonReader, (String) serializable, (String) obj, aVar));
                break;
            default:
                wh.e eVar = (wh.e) obj3;
                wh.t0.a aVar2 = (wh.t0.a) obj;
                Activity activity2 = eVar.f36444a;
                sh.h hVar = new sh.h(v8.d((String) obj2, " (", (String) serializable, ")"), (pc.a) null, 6);
                hVar.f32805b = true;
                hVar.f32815m = new jg.h1(eVar, i11);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_load);
                String[] strArr = xa.j.f36808a;
                ah.a.f(9294309228544L, strArr);
                sh.h.d(hVar, string, null, null, false, false, null, 215, null, null, null, null, false, null, null, false, new wh.i(eVar, aVar2), 65470);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_more_hide_desc);
                ah.a.f(9363028705280L, strArr);
                sh.h.d(hVar, string2, null, null, false, false, null, 2533, null, null, null, null, false, null, null, false, new wh.l(eVar, aVar2), 65470);
                hVar.g(activity2);
                break;
        }
        return cc.r.f5602a;
    }
}
