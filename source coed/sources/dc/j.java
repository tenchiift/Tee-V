package dc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class j implements wc.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object[] f21751a;

    public j(Object[] objArr) {
        this.f21751a = objArr;
    }

    @Override // wc.h
    public final Iterator<Object> iterator() {
        return new kotlin.jvm.internal.b(this.f21751a);
    }
}
