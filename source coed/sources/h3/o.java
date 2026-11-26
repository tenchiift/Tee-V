package h3;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.widget.ImageView;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y2.f f23803a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m3.r f23804b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m3.n f23805c;

    public o(y2.f fVar, m3.r rVar) {
        m3.n pVar;
        this.f23803a = fVar;
        this.f23804b = rVar;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 26) {
            if (!m3.d.f28029a) {
                pVar = (i10 == 26 || i10 == 27) ? new androidx.lifecycle.s() : new m3.p(true);
            }
            this.f23805c = pVar;
        }
        boolean z10 = m3.d.f28029a;
        pVar = new m3.p(false);
        this.f23805c = pVar;
    }

    public static e a(g gVar, Throwable th2) {
        Drawable drawableB;
        if (th2 instanceof j) {
            gVar.getClass();
            b bVar = gVar.f23763z;
            bVar.getClass();
            b bVar2 = m3.h.f28035a;
            Integer num = gVar.f23761x;
            bVar.getClass();
            drawableB = m3.h.b(gVar, num);
        } else {
            Integer num2 = gVar.f23761x;
            gVar.f23763z.getClass();
            drawableB = m3.h.b(gVar, num2);
        }
        return new e(drawableB, gVar, th2);
    }

    public static boolean b(g gVar, Bitmap.Config config) {
        if (!m3.a.b(config)) {
            return true;
        }
        if (!gVar.f23750l) {
            return false;
        }
        j3.b bVar = gVar.f23742c;
        if (!(bVar instanceof j3.c)) {
            return true;
        }
        ImageView imageViewF = ((j3.c) bVar).f();
        return !imageViewF.isAttachedToWindow() || imageViewF.isHardwareAccelerated();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    public final l c(g gVar, i3.g gVar2) {
        List<k3.b> list = gVar.f23746g;
        Bitmap.Config config = gVar.f23744e;
        if (!list.isEmpty() && !dc.k.u(m3.j.f28036a, config)) {
            config = Bitmap.Config.ARGB_8888;
        } else if (m3.a.b(config)) {
            if (b(gVar, config)) {
                if (!this.f23805c.d(gVar2)) {
                }
            }
            config = Bitmap.Config.ARGB_8888;
        }
        i3.a aVar = gVar2.f24198a;
        i3.a.b bVar = i3.a.b.f24188a;
        return new l(gVar.f23740a, config, null, gVar2, (kotlin.jvm.internal.l.a(aVar, bVar) || kotlin.jvm.internal.l.a(gVar2.f24199b, bVar)) ? i3.f.f24195b : gVar.u, m3.h.a(gVar), gVar.f23751m && list.isEmpty() && config != Bitmap.Config.ALPHA_8, gVar.f23752n, null, gVar.f23748i, gVar.j, gVar.f23759v, gVar.A, gVar.B, gVar.C);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0039  */
    public final l d(l lVar) {
        boolean z10;
        int i10;
        boolean z11;
        Bitmap.Config config = lVar.f23787b;
        int i11 = lVar.f23799o;
        boolean z12 = true;
        if (!m3.a.b(config) || this.f23805c.c()) {
            z10 = false;
        } else {
            config = Bitmap.Config.ARGB_8888;
            z10 = true;
        }
        Bitmap.Config config2 = config;
        if (androidx.appcompat.view.menu.r.b(lVar.f23799o)) {
            m3.r rVar = this.f23804b;
            synchronized (rVar) {
                rVar.a();
                z11 = rVar.f28059e;
            }
            if (z11) {
                i10 = i11;
                z12 = z10;
            } else {
                i10 = 4;
            }
        } else {
            i10 = i11;
            z12 = z10;
        }
        return z12 ? new l(lVar.f23786a, config2, lVar.f23788c, lVar.f23789d, lVar.f23790e, lVar.f23791f, lVar.f23792g, lVar.f23793h, lVar.f23794i, lVar.j, lVar.f23795k, lVar.f23796l, lVar.f23797m, lVar.f23798n, i10) : lVar;
    }
}
