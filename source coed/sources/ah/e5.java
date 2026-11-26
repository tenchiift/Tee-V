package ah;

import android.app.Activity;
import android.content.Intent;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.VodPlayActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class e5 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f778a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ boolean f779b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ d5 f780c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ jh.j f781d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Activity f782e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ boolean f783f;

    public e5(String str, boolean z10, d5 d5Var, jh.j jVar, Activity activity, boolean z11) {
        this.f778a = str;
        this.f779b = z10;
        this.f780c = d5Var;
        this.f781d = jVar;
        this.f782e = activity;
        this.f783f = z11;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str = this.f778a;
        try {
            String strA = fh.b.a(str);
            d5 d5Var = this.f780c;
            Activity activity = this.f782e;
            jh.j jVar = this.f781d;
            if (strA != null) {
                d5Var.J(jVar);
                fh.b.b(str, strA, activity);
                return;
            }
            boolean zA = true;
            String strY = kg.g3.f26776x4.y(true);
            if (!this.f779b && kotlin.jvm.internal.l.a(strY, "internal")) {
                d5Var.f747h = new WeakReference<>(jVar);
                Intent intent = new Intent(activity, (Class<?>) VodPlayActivity.class);
                intent.putExtra("vod_title", jVar.f25967c.e());
                intent.putExtra("vod_url", str);
                og.m mVarB = og.a0.b(jVar);
                intent.putExtra("vod_ua", mVarB != null ? mVarB.p(null) : null);
                og.m mVarB2 = og.a0.b(jVar);
                intent.putExtra("vod_ref", mVarB2 != null ? mVarB2.j(null) : null);
                intent.putExtra("vod_name", jVar.f25967c.f22868a);
                intent.putExtra("vod_season", jVar.f25967c.j);
                intent.putExtra("vod_ep", jVar.f25967c.f22877k);
                intent.putExtra("vod_part", jVar.f25967c.f22879m);
                intent.putExtra("vod_ep_name", jVar.f25967c.f22878l);
                activity.startActivity(intent);
            } else if (kotlin.jvm.internal.l.a(strY, "chooser")) {
                cc.n nVar = og.l.f30053a;
                og.l.i iVar = new og.l.i(activity, true);
                iVar.a(str);
                iVar.f30060d = jVar.f25967c.e();
                zA = og.l.a(iVar, 2);
            } else {
                boolean zA2 = kotlin.jvm.internal.l.a(strY, "external");
                boolean z10 = this.f783f;
                if (zA2 || !z10) {
                    cc.n nVar2 = og.l.f30053a;
                    og.l.i iVar2 = new og.l.i(activity, z10);
                    iVar2.a(str);
                    iVar2.f30060d = jVar.f25967c.e();
                    zA = og.l.a(iVar2, 2);
                } else {
                    cc.n nVar3 = og.l.f30053a;
                    og.l.i iVar3 = new og.l.i(activity, true);
                    iVar3.a(str);
                    iVar3.f30060d = jVar.f25967c.e();
                    zA = og.l.a(iVar3, 2);
                }
            }
            if (zA) {
                d5Var.J(jVar);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
