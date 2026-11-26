package id;

import ed.x;
import java.util.concurrent.atomic.AtomicReferenceArray;

/* JADX INFO: loaded from: classes3.dex */
public final class m extends x {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ AtomicReferenceArray f24554e;

    public m(long j, m mVar, int i10) {
        super(j, mVar, i10);
        this.f24554e = new AtomicReferenceArray(l.f24553f);
    }

    @Override // ed.x
    public final int g() {
        return l.f24553f;
    }

    @Override // ed.x
    public final void h(int i10, gc.f fVar) {
        this.f24554e.set(i10, l.f24552e);
        i();
    }

    public final String toString() {
        return "SemaphoreSegment[id=" + this.f22577c + ", hashCode=" + hashCode() + ']';
    }
}
