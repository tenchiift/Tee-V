package q5;

import java.io.IOException;
import java.util.ArrayDeque;
import l5.i;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f31300a = new byte[8];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayDeque<C0308a> f31301b = new ArrayDeque<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f31302c = new d();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b.a f31303d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f31304e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31305f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f31306g;

    /* JADX INFO: renamed from: q5.a$a, reason: collision with other inner class name */
    public static final class C0308a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f31307a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f31308b;

        public C0308a(int i10, long j) {
            this.f31307a = i10;
            this.f31308b = j;
        }
    }

    public final long a(i iVar, int i10) throws IOException {
        byte[] bArr = this.f31300a;
        iVar.readFully(bArr, 0, i10);
        long j = 0;
        for (int i11 = 0; i11 < i10; i11++) {
            j = (j << 8) | ((long) (bArr[i11] & 255));
        }
        return j;
    }
}
