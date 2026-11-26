package a1;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes.dex */
public final class t extends kotlin.jvm.internal.m implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final t f232a = new t(2);

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        r.a aVar = (r.a) obj;
        Throwable cancellationException = (Throwable) obj2;
        if (aVar instanceof r.a.b) {
            zc.p pVar = ((r.a.b) aVar).f226b;
            if (cancellationException == null) {
                cancellationException = new CancellationException("DataStore scope was cancelled before updateData could complete");
            }
            pVar.h(cancellationException);
        }
        return cc.r.f5602a;
    }
}
