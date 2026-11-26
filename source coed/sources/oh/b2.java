package oh;

import java.util.LinkedHashSet;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p1 f30146a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ LinkedHashSet f30147b;

    public b2(p1 p1Var, LinkedHashSet linkedHashSet) {
        this.f30146a = p1Var;
        this.f30147b = linkedHashSet;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String string;
        p1 p1Var = this.f30146a;
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories), (pc.a) null, 6);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new z1(p1Var), 65534);
            for (String str : dc.s.q0(dc.s.x0(this.f30147b))) {
                if (str.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = str.charAt(0);
                    sb2.append((Object) (Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt)));
                    sb2.append(str.substring(1));
                    string = sb2.toString();
                } else {
                    string = str;
                }
                sh.h.d(hVar, string, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new a2(p1Var, str), 65534);
            }
            hVar.g(p1Var.K());
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
