package ch;

import ah.y0;
import android.app.Activity;
import androidx.lifecycle.s;
import cc.r;
import cg.z;
import java.io.IOException;
import jg.j1;
import studio.scillarium.ottnavigator.ui.LauncherButtons;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5954a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5955b;

    public /* synthetic */ k(Object obj, int i10) {
        this.f5954a = i10;
        this.f5955b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int i10 = this.f5954a;
        String[] strArr = xa.k.f36809a;
        Object obj3 = this.f5955b;
        switch (i10) {
            case 0:
                ((Integer) obj).getClass();
                ah.a.f(145341693296640L, strArr);
                ((fh.f) obj3).invoke(null);
                break;
            case 1:
                Activity activity = (Activity) obj;
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj2;
                ah.a.f(113073604001792L, strArr);
                ah.a.f(113090783870976L, strArr);
                ng.c cVarA = LauncherButtons.a.a(LauncherButtons.f33641f, ((z) obj3).c());
                if (cVarA != null && !ng.b.a(20, activity, cVarA, null, new jg.j(cVar, 1))) {
                    String strF = ah.a.f(113129438576640L, strArr);
                    j1 j1Var = new j1();
                    j1Var.X = new y0(cVarA, 5);
                    r rVar = r.f5602a;
                    cVar.l0(strF, j1Var, true, new s());
                }
                break;
            default:
                ((j) obj3).invoke((studio.scillarium.ottnavigator.c) obj2);
                break;
        }
        return r.f5602a;
    }
}
