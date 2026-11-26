package xc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class m implements wc.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ CharSequence f36838a;

    public m(String str) {
        this.f36838a = str;
    }

    @Override // wc.h
    public final Iterator<String> iterator() {
        return new c(this.f36838a);
    }
}
