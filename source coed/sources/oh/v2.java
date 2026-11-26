package oh;

import android.view.View;
import androidx.fragment.app.FragmentActivity;
import java.lang.ref.WeakReference;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class v2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f30662a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f30663b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ s2 f30664c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.l f30665d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f30666e;

    public v2(WeakReference weakReference, String str, s2 s2Var, pc.l lVar, String str2) {
        this.f30662a = weakReference;
        this.f30663b = str;
        this.f30664c = s2Var;
        this.f30665d = lVar;
        this.f30666e = str2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view;
        s2 s2Var = this.f30664c;
        String str = this.f30663b;
        try {
            WeakReference weakReference = this.f30662a;
            if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                og.v vVarP = og.a0.p(str);
                String[] strArr = xa.k.f36809a;
                String strB = vVarP != null ? vVarP.b() : ah.a.f(116737211105280L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.suggest_better_prov_tpl);
                ah.a.f(116758685941760L, strArr);
                sh.h hVar = new sh.h(string + " (" + strB + ")", (pc.a) null, 6);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_apply);
                ah.a.f(116827405418496L, strArr);
                Integer num = 30;
                sh.h.d(hVar, string2, strB, null, false, false, null, null, null, null, null, null, false, null, new ag.a0((long) (num.doubleValue() * ((double) 1000))), false, new t2(s2Var, str, this.f30665d, this.f30666e), 49148);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider_select_return);
                ah.a.f(116896124895232L, strArr);
                sh.h.d(hVar, string3, null, null, false, false, null, null, null, null, null, null, false, null, null, false, u2.f30649a, 65534);
                FragmentActivity fragmentActivityK = s2Var.K();
                ah.a.f(116960549404672L, strArr);
                hVar.g(fragmentActivityK);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
