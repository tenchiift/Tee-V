package d1;

import android.util.AndroidRuntimeException;
import l9.o;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public f f21283s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f21284t;
    public boolean u;

    public e(o oVar, k7.c cVar) {
        super(oVar, cVar);
        this.f21283s = null;
        this.f21284t = Float.MAX_VALUE;
        this.u = false;
    }

    public final void d(float f10) {
        if (this.f21275f) {
            this.f21284t = f10;
            return;
        }
        if (this.f21283s == null) {
            this.f21283s = new f(f10);
        }
        f fVar = this.f21283s;
        double d10 = f10;
        fVar.f21293i = d10;
        double d11 = (float) d10;
        if (d11 > this.f21276g) {
            throw new UnsupportedOperationException("Final position of the spring cannot be greater than the max value.");
        }
        if (d11 < this.f21277h) {
            throw new UnsupportedOperationException("Final position of the spring cannot be less than the min value.");
        }
        double dAbs = Math.abs(this.j * 0.75f);
        fVar.f21288d = dAbs;
        fVar.f21289e = dAbs * 62.5d;
        a.d dVar = d.b().f21253e;
        dVar.getClass();
        if (Thread.currentThread() != dVar.f21261b.getThread()) {
            throw new AndroidRuntimeException("Animations may only be started on the same thread as the animation handler");
        }
        boolean z10 = this.f21275f;
        if (z10 || z10) {
            return;
        }
        this.f21275f = true;
        if (!this.f21272c) {
            this.f21271b = this.f21274e.l(this.f21273d);
        }
        float f11 = this.f21271b;
        if (f11 > this.f21276g || f11 < this.f21277h) {
            throw new IllegalArgumentException("Starting value need to be in between min value and max value");
        }
        d.b().a(this);
    }

    public final void e() {
        if (this.f21283s.f21286b <= 0.0d) {
            throw new UnsupportedOperationException("Spring animations can only come to an end when there is damping");
        }
        a.d dVar = d.b().f21253e;
        dVar.getClass();
        if (Thread.currentThread() != dVar.f21261b.getThread()) {
            throw new AndroidRuntimeException("Animations may only be started on the same thread as the animation handler");
        }
        if (this.f21275f) {
            this.u = true;
        }
    }
}
