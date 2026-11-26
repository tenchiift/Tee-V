package e5;

import c5.f1;
import com.google.android.exoplayer2.Format;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public interface m {

    public static final class a extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Format f22216a;

        public a(g.b bVar, Format format) {
            super(bVar);
            this.f22216a = format;
        }

        public a(String str, Format format) {
            super(str);
            this.f22216a = format;
        }
    }

    public static final class b extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f22217a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f22218b;

        /* JADX WARN: Illegal instructions before constructor call */
        public b(int i10, int i11, int i12, int i13, Format format, boolean z10, RuntimeException runtimeException) {
            StringBuilder sbF = androidx.appcompat.widget.z.f("AudioTrack init failed ", i10, " Config(", i11, ", ");
            sbF.append(i12);
            sbF.append(", ");
            sbF.append(i13);
            sbF.append(")");
            sbF.append(z10 ? " (recoverable)" : "");
            super(sbF.toString(), runtimeException);
            this.f22217a = z10;
            this.f22218b = format;
        }
    }

    public interface c {
        void a(boolean z10);

        void b(long j);

        void c(long j);

        void d(Exception exc);

        void e();

        void f(int i10, long j, long j10);

        void g();
    }

    public static final class d extends Exception {
    }

    public static final class e extends Exception {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f22219a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f22220b;

        public e(int i10, Format format, boolean z10) {
            super(androidx.appcompat.view.menu.r.f(i10, "AudioTrack write failed: "));
            this.f22219a = z10;
            this.f22220b = format;
        }
    }

    boolean a();

    void b(p pVar);

    void c(int i10);

    void d(Format format, int[] iArr) throws a;

    void e();

    void f(c cVar);

    void flush();

    boolean g(ByteBuffer byteBuffer, long j, int i10) throws b, e;

    f1 getPlaybackParameters();

    int h(Format format);

    void i(e5.d dVar);

    boolean isEnded();

    void j();

    void k() throws e;

    long l(boolean z10);

    void m();

    void n(float f10);

    void o();

    void p(boolean z10);

    void pause();

    void play();

    void reset();

    void setPlaybackParameters(f1 f1Var);

    boolean supportsFormat(Format format);
}
