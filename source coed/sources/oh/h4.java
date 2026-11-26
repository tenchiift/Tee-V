package oh;

import java.util.LinkedHashSet;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class h4 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d4 f30344a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ LinkedHashSet f30345b;

    public h4(d4 d4Var, LinkedHashSet linkedHashSet) {
        this.f30344a = d4Var;
        this.f30345b = linkedHashSet;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String string;
        d4 d4Var = this.f30344a;
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_categories), (pc.a) null, 6);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new f4(d4Var), 65534);
            for (String str : dc.s.q0(dc.s.x0(this.f30345b))) {
                if (str.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = str.charAt(0);
                    sb2.append((Object) (Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt)));
                    sb2.append(str.substring(1));
                    string = sb2.toString();
                } else {
                    string = str;
                }
                sh.h.d(hVar, string, null, null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.p(1, str, d4Var), 65534);
            }
            hVar.g(d4Var.K());
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
