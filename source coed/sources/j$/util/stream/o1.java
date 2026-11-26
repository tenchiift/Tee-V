package j$.util.stream;

import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class o1 implements Supplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25233a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ u1 f25234b;

    public /* synthetic */ o1(u1 u1Var, int i10) {
        this.f25233a = i10;
        this.f25234b = u1Var;
    }

    @Override // java.util.function.Supplier
    public final Object get() {
        switch (this.f25233a) {
            case 0:
                return new r1(this.f25234b);
            case 1:
                return new q1(this.f25234b);
            default:
                return new s1(this.f25234b);
        }
    }
}
