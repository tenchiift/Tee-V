package i3;

import android.view.View;
import android.view.ViewTreeObserver;
import androidx.appcompat.app.s;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class e implements k {

    /* JADX INFO: Incorrect field signature: TT; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f24193a;

    public e(View view) {
        this.f24193a = view;
    }

    @Override // i3.h
    public final Object a(y2.i iVar) {
        g gVarB = s.b(this);
        if (gVarB != null) {
            return gVarB;
        }
        zc.i iVar2 = new zc.i(1, androidx.appcompat.widget.i.n(iVar));
        iVar2.s();
        ViewTreeObserver viewTreeObserver = this.f24193a.getViewTreeObserver();
        j jVar = new j(this, viewTreeObserver, iVar2);
        viewTreeObserver.addOnPreDrawListener(jVar);
        iVar2.u(new i(this, viewTreeObserver, jVar));
        return iVar2.r();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof e) {
            return l.a(this.f24193a, ((e) obj).f24193a);
        }
        return false;
    }

    /* JADX WARN: Incorrect return type in method signature: ()TT; */
    @Override // i3.k
    public final View getView() {
        return this.f24193a;
    }

    public final int hashCode() {
        return (this.f24193a.hashCode() * 31) + 1231;
    }
}
