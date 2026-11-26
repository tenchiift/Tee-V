package qe;

import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class o extends k7.c implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f31702a;

    @Override // qe.l
    public final int b() {
        return (q.b(this.f31702a) / 1024) + 104;
    }

    @Override // qe.l
    public final InputStream d(InputStream inputStream, a aVar) {
        return new q(inputStream, this.f31702a, aVar);
    }
}
