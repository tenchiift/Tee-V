package wc;

import ag.w;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class k implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ic.h f36255a;

    /* JADX WARN: Multi-variable type inference failed */
    public k(pc.p pVar) {
        this.f36255a = (ic.h) pVar;
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [ic.h, pc.p] */
    @Override // wc.h
    public final Iterator<Object> iterator() {
        return w.i(this.f36255a);
    }
}
