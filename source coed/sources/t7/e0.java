package t7;

/* JADX INFO: loaded from: classes.dex */
public abstract class e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Boolean f34337a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f34338b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ a f34339c;

    public e0(a aVar) {
        Boolean bool = Boolean.TRUE;
        this.f34339c = aVar;
        this.f34337a = bool;
        this.f34338b = false;
    }

    public abstract void a();

    public final void b() {
        synchronized (this) {
            this.f34337a = null;
        }
    }

    public final void c() {
        b();
        synchronized (this.f34339c.f34304l) {
            this.f34339c.f34304l.remove(this);
        }
    }
}
