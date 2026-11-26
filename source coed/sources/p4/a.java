package p4;

import java.io.IOException;
import java.util.Stack;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f30783a = new byte[8];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Stack<C0302a> f30784b = new Stack<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f30785c = new c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d.a f30786d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f30787e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f30788f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f30789g;

    /* JADX INFO: renamed from: p4.a$a, reason: collision with other inner class name */
    public static final class C0302a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f30790a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f30791b;

        public C0302a(int i10, long j) {
            this.f30790a = i10;
            this.f30791b = j;
        }
    }

    public final long a(i4.b bVar, int i10) throws InterruptedException, IOException {
        byte[] bArr = this.f30783a;
        bVar.e(bArr, 0, i10, false);
        long j = 0;
        for (int i11 = 0; i11 < i10; i11++) {
            j = (j << 8) | ((long) (bArr[i11] & 255));
        }
        return j;
    }
}
