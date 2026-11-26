package zd;

import a0.g;
import k7.c;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f37585a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f37586b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f37587c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f37588d = new a(Math.min(642, 11), 0.75f, true);

    public final String toString() {
        int size = this.f37588d.size();
        long j = this.f37587c;
        long j10 = this.f37585a;
        long j11 = this.f37586b;
        StringBuilder sb2 = new StringBuilder("LRUCache{usage=");
        sb2.append(size);
        sb2.append("/512, hits=");
        sb2.append(j);
        sb2.append(", misses=");
        sb2.append(j10);
        sb2.append(", expires=");
        return g.d(sb2, j11, "}");
    }
}
