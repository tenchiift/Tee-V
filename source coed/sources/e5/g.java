package e5;

import d7.j0;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/* JADX INFO: loaded from: classes.dex */
public interface g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ByteBuffer f22196a = ByteBuffer.allocateDirect(0).order(ByteOrder.nativeOrder());

    public static final class a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final a f22197e = new a(-1, -1, -1);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f22198a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f22199b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22200c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f22201d;

        public a(int i10, int i11, int i12) {
            this.f22198a = i10;
            this.f22199b = i11;
            this.f22200c = i12;
            this.f22201d = j0.D(i12) ? j0.x(i12, i11) : -1;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("AudioFormat[sampleRate=");
            sb2.append(this.f22198a);
            sb2.append(", channelCount=");
            sb2.append(this.f22199b);
            sb2.append(", encoding=");
            return androidx.appcompat.widget.y.f(sb2, this.f22200c, ']');
        }
    }

    public static final class b extends Exception {
        public b(a aVar) {
            super("Unhandled format: " + aVar);
        }
    }

    ByteBuffer a();

    void b(ByteBuffer byteBuffer);

    a c(a aVar) throws b;

    void d();

    void flush();

    boolean isActive();

    boolean isEnded();

    void reset();
}
