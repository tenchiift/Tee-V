package q2;

import android.os.Build;
import k2.l;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public final class g extends c {
    @Override // q2.c
    public final boolean b(p pVar) {
        l lVar = pVar.j.f26150a;
        if (lVar != l.f26177c) {
            return Build.VERSION.SDK_INT >= 30 && lVar == l.f26180f;
        }
        return true;
    }

    @Override // q2.c
    public final boolean c(Object obj) {
        p2.b bVar = (p2.b) obj;
        return !bVar.f30767a || bVar.f30769c;
    }
}
