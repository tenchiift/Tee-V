package mg;

import ag.g0;
import android.app.Activity;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f28417a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ o f28418b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h f28419c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f28420d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f28421e;

    public m(Activity activity, String str, String str2, h hVar, o oVar) {
        this.f28417a = activity;
        this.f28418b = oVar;
        this.f28419c = hVar;
        this.f28420d = str;
        this.f28421e = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            a3 a3Var = new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.password), false, null, 6);
            Activity activity = this.f28417a;
            o oVar = this.f28418b;
            a3Var.q(activity, null, new j(activity, this.f28420d, this.f28421e, this.f28419c, oVar));
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
