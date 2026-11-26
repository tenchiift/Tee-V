package oh;

import android.view.View;
import androidx.fragment.app.FragmentActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30418a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30419b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30420c;

    public /* synthetic */ l2(int i10, Object obj, Object obj2) {
        this.f30418a = i10;
        this.f30419b = obj;
        this.f30420c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30418a;
        Object obj = this.f30420c;
        Object obj2 = this.f30419b;
        switch (i10) {
            case 0:
                s2.a aVar = (s2.a) obj2;
                s2 s2Var = (s2) obj;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url);
                String[] strArr = xa.k.f36809a;
                ah.a.f(135330124529664L, strArr);
                sh.a3 a3Var = new sh.a3(string, false, null, 6);
                sh.a3.p(a3Var, aVar.f30605b.getText(), 2);
                FragmentActivity fragmentActivityK = s2Var.K();
                ah.a.f(135394549039104L, strArr);
                a3Var.q(fragmentActivityK, null, new hh.d(3, aVar, s2Var));
                break;
            default:
                d4.V((d4) obj2, (jh.j) obj, null, 6);
                break;
        }
    }
}
