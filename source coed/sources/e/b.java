package e;

import android.window.BackEvent;
import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f21861a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f21862b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f21863c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f21864d;

    public b(BackEvent backEvent) {
        a aVar = a.f21860a;
        float fD = aVar.d(backEvent);
        float fE = aVar.e(backEvent);
        float fB = aVar.b(backEvent);
        int iC = aVar.c(backEvent);
        this.f21861a = fD;
        this.f21862b = fE;
        this.f21863c = fB;
        this.f21864d = iC;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("BackEventCompat{touchX=");
        sb2.append(this.f21861a);
        sb2.append(", touchY=");
        sb2.append(this.f21862b);
        sb2.append(", progress=");
        sb2.append(this.f21863c);
        sb2.append(", swipeEdge=");
        return y.f(sb2, this.f21864d, '}');
    }
}
