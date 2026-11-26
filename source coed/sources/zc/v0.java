package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class v0 implements d1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f37563a;

    public v0(boolean z10) {
        this.f37563a = z10;
    }

    @Override // zc.d1
    public final s1 c() {
        return null;
    }

    @Override // zc.d1
    public final boolean isActive() {
        return this.f37563a;
    }

    public final String toString() {
        return androidx.appcompat.widget.x.e(new StringBuilder("Empty{"), this.f37563a ? "Active" : "New", '}');
    }
}
