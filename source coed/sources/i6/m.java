package i6;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends e {
    public final long j;

    public m(c7.i iVar, c7.l lVar, Format format, int i10, Object obj, long j, long j10, long j11) {
        super(iVar, lVar, 1, format, i10, obj, j, j10);
        format.getClass();
        this.j = j11;
    }

    public long c() {
        long j = this.j;
        if (j != -1) {
            return j + 1;
        }
        return -1L;
    }

    public abstract boolean d();
}
