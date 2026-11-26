package ed;

/* JADX INFO: loaded from: classes3.dex */
public class w extends zc.a implements ic.d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final gc.d<T> f22575d;

    public w(gc.d dVar, gc.f fVar) {
        super(fVar, true);
        this.f22575d = dVar;
    }

    @Override // zc.p1
    public final boolean W() {
        return true;
    }

    @Override // ic.d
    public final ic.d getCallerFrame() {
        Object obj = this.f22575d;
        if (obj instanceof ic.d) {
            return (ic.d) obj;
        }
        return null;
    }

    @Override // zc.p1
    public void y(Object obj) {
        i.a(androidx.appcompat.widget.i.n(this.f22575d), b5.i.f(obj));
    }

    @Override // zc.p1
    public void z(Object obj) {
        this.f22575d.resumeWith(b5.i.f(obj));
    }
}
