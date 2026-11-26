package g6;

import c5.m1;
import com.google.android.exoplayer2.source.TrackGroupArray;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface o extends b0 {

    public interface a extends b0.a<o> {
        void e(o oVar);
    }

    long c(long j);

    long f(long j, m1 m1Var);

    void h(a aVar, long j);

    long k();

    long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j);

    void n() throws IOException;

    TrackGroupArray q();

    void s(long j, boolean z10);
}
