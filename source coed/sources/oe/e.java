package oe;

import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public final class e extends l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final BigInteger f29832a;

    public e(BigInteger bigInteger) {
        this.f29832a = bigInteger;
    }

    @Override // java.lang.Throwable
    public final String getMessage() {
        return this.f29832a.toString();
    }
}
