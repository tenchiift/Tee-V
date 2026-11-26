package dc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class r implements wc.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Iterable f21753a;

    public r(Iterable iterable) {
        this.f21753a = iterable;
    }

    @Override // wc.h
    public final Iterator<Object> iterator() {
        return this.f21753a.iterator();
    }
}
