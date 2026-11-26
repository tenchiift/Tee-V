package q2;

import android.os.Build;
import k2.k;
import k2.l;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public final class f extends c {
    static {
        k.e("NetworkNotRoamingCtrlr");
    }

    @Override // q2.c
    public final boolean b(p pVar) {
        return pVar.j.f26150a == l.f26178d;
    }

    @Override // q2.c
    public final boolean c(Object obj) {
        p2.b bVar = (p2.b) obj;
        if (Build.VERSION.SDK_INT >= 24) {
            return (bVar.f30767a && bVar.f30770d) ? false : true;
        }
        k.c().a(new Throwable[0]);
        return !bVar.f30767a;
    }
}
