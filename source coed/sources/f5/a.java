package f5;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f22699a;

    public a(int i10) {
        this.f22699a = i10;
    }

    public void c(int i10) {
        this.f22699a = i10 | this.f22699a;
    }

    public void f() {
        this.f22699a = 0;
    }

    public boolean g(int i10) {
        return (this.f22699a & i10) == i10;
    }
}
