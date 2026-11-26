package oh;

import android.app.Activity;
import android.widget.TextView;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30456a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30457b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30458c;

    public /* synthetic */ n2(int i10, Object obj, Object obj2) {
        this.f30456a = i10;
        this.f30457b = obj;
        this.f30458c = obj2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f30456a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f30458c;
        Object obj3 = this.f30457b;
        switch (i10) {
            case 0:
                s2.a aVar = (s2.a) obj3;
                ah.a.f(135712376619008L, strArr);
                TextView textView = aVar.f30609f;
                textView.setText((String) obj);
                aVar.a(textView);
                ((s2) obj2).Y(true);
                break;
            case 1:
                ah.a.f(131095286775808L, strArr);
                ag.g0.d(new cg.d((sh.b2) obj, (Activity) obj3, (h3) obj2, 7));
                break;
            case 2:
                sh.q1 q1Var = (sh.q1) obj3;
                q1Var.getClass();
                ((sh.h.c) obj).a(!sh.q1.s().contains(((sh.q1.c) obj2).f33178a));
                q1Var.r();
                break;
            default:
                th.h hVar = (th.h) obj2;
                sh.h hVar2 = (sh.h) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                hVar2.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.streams_just_started));
                ng.e eVar = (ng.e) obj3;
                sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.remove), eVar.displayName(), null, false, true, new gg.a(85), null, null, null, null, null, false, null, null, false, new ah.r2(hVar, obj3), 65484);
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.remove);
                ng.c cVar = eVar.f29048f;
                sh.h.d(hVar2, string, cVar != null ? cVar.f29018b : null, null, false, true, new gg.a(85), null, null, null, null, null, false, null, null, false, new ah.c1(hVar, obj3), 65484);
                List listH = th.h.h();
                if (!listH.isEmpty()) {
                    sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_modifications), String.valueOf(listH.size()), null, false, false, new gg.a(74), null, null, null, null, null, false, null, null, false, new ah.e(18), 65500);
                }
                break;
        }
        return cc.r.f5602a;
    }
}
