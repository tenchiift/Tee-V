package tc;

import j$.util.concurrent.ThreadLocalRandom;
import java.util.Random;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends sc.a {
    @Override // sc.d
    public final int t(int i10, int i11) {
        return ThreadLocalRandom.current().nextInt(i10, i11);
    }

    @Override // sc.d
    public final long v(long j) {
        return ThreadLocalRandom.current().nextLong(j);
    }

    @Override // sc.d
    public final long w(long j, long j10) {
        return ThreadLocalRandom.current().nextLong(j, j10);
    }

    @Override // sc.a
    public final Random x() {
        return ThreadLocalRandom.current();
    }
}
