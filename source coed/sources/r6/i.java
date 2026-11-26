package r6;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends f5.i implements d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d f32083d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f32084e;

    @Override // r6.d
    public final int a(long j) {
        d dVar = this.f32083d;
        dVar.getClass();
        return dVar.a(j - this.f32084e);
    }

    @Override // r6.d
    public final List<a> b(long j) {
        d dVar = this.f32083d;
        dVar.getClass();
        return dVar.b(j - this.f32084e);
    }

    @Override // r6.d
    public final long d(int i10) {
        d dVar = this.f32083d;
        dVar.getClass();
        return dVar.d(i10) + this.f32084e;
    }

    @Override // r6.d
    public final int e() {
        d dVar = this.f32083d;
        dVar.getClass();
        return dVar.e();
    }

    @Override // f5.a
    public final void f() {
        this.f22699a = 0;
        this.f32083d = null;
    }
}
