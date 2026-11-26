package jg;

import android.app.Activity;
import android.view.View;
import oh.h3;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v1 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25793a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25794b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25795c;

    public /* synthetic */ v1(int i10, Object obj, Object obj2) {
        this.f25793a = i10;
        this.f25794b = obj;
        this.f25795c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f25793a;
        Object obj = this.f25795c;
        Object obj2 = this.f25794b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.i.d dVar = (studio.scillarium.ottnavigator.i.d) obj2;
                studio.scillarium.ottnavigator.i.g gVar = (studio.scillarium.ottnavigator.i.g) obj;
                if (view != null) {
                    dVar.getClass();
                    dVar.f33621e.invoke();
                    if (((Boolean) dVar.f33619c.invoke()).booleanValue()) {
                        mh.p<studio.scillarium.ottnavigator.i.d> pVar = gVar.f33623b;
                        if (pVar != null) {
                            pVar.f28488i.notifyDataSetChanged();
                            pVar.f28489k.invalidate();
                        }
                    } else {
                        gVar.f33622a.setVisibility(8);
                    }
                    break;
                }
                break;
            case 1:
                h3.p((h3) obj2, (Activity) obj);
                break;
            case 2:
                Activity activity = (Activity) obj2;
                a3 a3Var = (a3) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                pc.a aVar = null;
                if (studio.scillarium.ottnavigator.b.a.a().l()) {
                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recent_channels), aVar, 6);
                    for (String str : a3Var.f32692k) {
                        sh.h.d(hVar, str, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new ag.i(a3Var, str, activity, 7), 65534);
                    }
                    hVar.g(activity);
                } else {
                    boolean z10 = vh.m1.f35931a;
                    a3.c.e(R.string.feature_requires_premium, activity, null);
                }
                break;
            default:
                uh.g gVar2 = (uh.g) obj;
                ng.e eVar = ((uh.b) obj2).f34796f;
                if (eVar != null) {
                    gVar2.g(gVar2.f34825f.f34805b, eVar);
                }
                break;
        }
    }
}
