package jg;

import ah.d5;
import ah.e2;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.view.View;
import androidx.fragment.app.FragmentActivity;
import sh.i4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25731a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25732b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25733c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f25734d;

    public /* synthetic */ n(Object obj, Object obj2, Object obj3, int i10) {
        this.f25731a = i10;
        this.f25732b = obj;
        this.f25733c = obj2;
        this.f25734d = obj3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f25731a;
        Object obj = this.f25734d;
        Object obj2 = this.f25733c;
        Object obj3 = this.f25732b;
        switch (i10) {
            case 0:
                PackageManager packageManager = (PackageManager) obj3;
                String str = (String) obj2;
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                try {
                    Intent leanbackLaunchIntentForPackage = packageManager.getLeanbackLaunchIntentForPackage(str);
                    if (leanbackLaunchIntentForPackage == null) {
                        leanbackLaunchIntentForPackage = packageManager.getLaunchIntentForPackage(str);
                    }
                    cc.n nVar = ag.g0.f588c;
                    cVar.K().startActivity(leanbackLaunchIntentForPackage);
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                    return;
                }
                break;
            default:
                i4 i4Var = (i4) obj3;
                FragmentActivity fragmentActivity = (FragmentActivity) obj2;
                i4Var.d();
                e2.f761a.getClass();
                d5 d5Var = e2.f768h;
                jh.j jVar2 = (jh.j) ((kotlin.jvm.internal.a0) obj).f27018a;
                if (jVar2 == null) {
                    jVar2 = i4Var.f32905e;
                }
                d5.A(d5Var, fragmentActivity, jVar2, 28);
                break;
        }
    }
}
