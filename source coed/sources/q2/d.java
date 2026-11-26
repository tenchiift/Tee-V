package q2;

import android.os.Build;
import k2.l;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public final class d extends c {
    @Override // q2.c
    public final boolean b(p pVar) {
        return pVar.j.f26150a == l.f26176b;
    }

    @Override // q2.c
    public final boolean c(Object obj) {
        p2.b bVar = (p2.b) obj;
        if (Build.VERSION.SDK_INT >= 26) {
            return (bVar.f30767a && bVar.f30768b) ? false : true;
        }
        return !bVar.f30767a;
    }
}
