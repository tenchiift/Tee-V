package c4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface d0 {

    public interface a {
        void a() throws IOException;

        MediaFormat b(int i10);

        void c(long j);

        long g();

        int getTrackCount();

        long h(int i10);

        boolean j(long j);

        void m(int i10);

        void n(int i10, long j);

        int p(int i10, long j, a0 a0Var, c0 c0Var);

        boolean q(int i10, long j);

        void release();
    }

    a o();
}
