package oh;

import ah.d5;
import android.app.Activity;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.util.HashSet;
import java.util.Iterator;
import sh.q4;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c4 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30203a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30204b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30205c;

    public /* synthetic */ c4(int i10, Object obj, Object obj2) {
        this.f30203a = i10;
        this.f30204b = obj;
        this.f30205c = obj2;
    }

    public /* synthetic */ c4(FragmentActivity fragmentActivity, jh.j jVar) {
        this.f30203a = 2;
        this.f30205c = fragmentActivity;
        this.f30204b = jVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f30203a) {
            case 0:
                jh.j jVar = (jh.j) this.f30204b;
                d4 d4Var = (d4) this.f30205c;
                ng.j jVar2 = jVar.f25966b;
                ag.y<jh.j> yVar = jVar.f25968d;
                if (jVar2 != ng.j.f29082g) {
                    if (jVar2 == ng.j.f29081f && !yVar.isEmpty() && jVar.f25967c.j == 0) {
                        HashSet hashSet = new HashSet();
                        Iterator it = yVar.iterator();
                        while (true) {
                            ag.y.a aVar = (ag.y.a) it;
                            if (!aVar.hasNext()) {
                                break;
                            }
                            jh.j jVar3 = (jh.j) aVar.next();
                            int i10 = jVar3.f25967c.j;
                            if (i10 == 0 || hashSet.contains(Integer.valueOf(i10))) {
                                break;
                            } else {
                                hashSet.add(Integer.valueOf(jVar3.f25967c.j));
                            }
                        }
                        if (hashSet.size() == yVar.f624b) {
                            new sh.i4(jVar, true).m(d4Var.K());
                        }
                    }
                    d4.V(d4Var, jVar, null, 6);
                } else if (!kg.g3.A4.l(true)) {
                    ah.e2.f761a.getClass();
                    d5.A(ah.e2.f768h, d4Var.K(), jVar, 28);
                } else {
                    new sh.i4(jVar, false).m(d4Var.K());
                }
                break;
            case 1:
                Activity activity = (Activity) this.f30204b;
                sh.a3 a3Var = (sh.a3) this.f30205c;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!studio.scillarium.ottnavigator.b.a.a().l()) {
                    boolean z10 = vh.m1.f35931a;
                    a3.c.e(R.string.feature_requires_premium, activity, null);
                } else {
                    new q4(activity, new ah.q(4, a3Var, activity));
                }
                break;
            case 2:
                FragmentActivity fragmentActivity = (FragmentActivity) this.f30205c;
                jh.j jVar4 = (jh.j) this.f30204b;
                ah.e2.f761a.getClass();
                d5.A(ah.e2.f768h, fragmentActivity, jVar4, 28);
                break;
            default:
                ((th.c) this.f30204b).h((ng.h) this.f30205c);
                break;
        }
    }
}
