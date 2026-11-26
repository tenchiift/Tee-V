package f1;

import d7.j;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f22636a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ByteBuffer f22637b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f22638c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f22639d;

    public c() {
        if (j.f21509a == null) {
            j.f21509a = new j();
        }
    }

    public final int a(int i10) {
        if (i10 < this.f22639d) {
            return this.f22637b.getShort(this.f22638c + i10);
        }
        return 0;
    }
}
