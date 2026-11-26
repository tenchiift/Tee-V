package kg;

import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.util.JsonReader;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26887a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26888b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26889c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f26890d;

    public /* synthetic */ q0(Object obj, Object obj2, Object obj3, int i10) {
        this.f26887a = i10;
        this.f26888b = obj;
        this.f26889c = obj2;
        this.f26890d = obj3;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f26887a;
        int i11 = 8;
        int i12 = 1;
        String str = null;
        cVar = null;
        cVar = null;
        fg.c cVar = null;
        Object obj = this.f26890d;
        Object obj2 = this.f26889c;
        Object obj3 = this.f26888b;
        switch (i10) {
            case 0:
                v0.f((k) obj3, (z0) obj2, (z0) obj, null, 8);
                break;
            case 1:
                Activity activity = (Activity) obj3;
                String str2 = (String) obj2;
                h3.g.a aVar = new h3.g.a(activity);
                aVar.f23766c = Uri.parse(str2);
                aVar.c(1, 1);
                aVar.f23783v = 4;
                aVar.f23784w = 4;
                h3.h hVar = (h3.h) zc.f.c(gc.g.f23466a, new z2.a(activity, aVar.a(), null));
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                z2.b bVar = new z2.b((sh.x) obj, hVar, activity, str2);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                }
                break;
            case 2:
                Activity activity2 = (Activity) obj3;
                new oh.n1(activity2, (ng.c) obj2, null, new og.h0(i12, (oh.b0) obj, activity2), null, 36);
                break;
            case 3:
                og.a0.a aVar2 = (og.a0.a) obj3;
                Activity activity3 = (Activity) obj2;
                oh.h3 h3Var = (oh.h3) obj;
                int i13 = 6;
                if (aVar2.f29895k) {
                    ag.g0.d(new ig.a(i13, aVar2, h3Var));
                } else {
                    aVar2.f29895k = true;
                    new sh.a(aVar2, null, new dh.h(h3Var, i11), 6).m(activity3);
                }
                break;
            case 4:
                ng.e eVar = (ng.e) obj2;
                ng.c cVar2 = (ng.c) obj;
                nh.u uVar = ((sh.o0) obj3).f33058a;
                PlayerActivity playerActivity = uVar.f29189a;
                int i14 = PlayerActivity.O;
                playerActivity.w(true);
                PlayerActivity playerActivity2 = uVar.f29189a;
                if (cVar2 == null) {
                    cVar2 = eVar.f29048f;
                }
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                } else {
                    ng.c cVar3 = eVar.f29048f;
                    if (cVar3 != null) {
                        str = cVar3.f29019c;
                    }
                }
                PlayerActivity.B(playerActivity2, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                break;
            default:
                JsonReader jsonReader = (JsonReader) obj3;
                ArrayList arrayList = (ArrayList) obj;
                fg.c cVar4 = new fg.c();
                cVar4.f22876i = ((ng.e) obj2).f29043a;
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new gh.g(2, cVar4, jsonReader));
                long j = cVar4.f22874g;
                if (j > 0 && cVar4.f22875h > j && !xc.n.J(cVar4.f22868a)) {
                    cVar = cVar4;
                }
                if (cVar != null) {
                    arrayList.add(cVar);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
