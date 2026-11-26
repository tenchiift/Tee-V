package s5;

import d7.x;
import java.util.ArrayList;
import java.util.Arrays;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f32410a;

    /* JADX INFO: renamed from: s5.a$a, reason: collision with other inner class name */
    public static final class C0336a extends a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f32411b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f32412c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList f32413d;

        public C0336a(int i10, long j) {
            super(i10);
            this.f32411b = j;
            this.f32412c = new ArrayList();
            this.f32413d = new ArrayList();
        }

        public final C0336a c(int i10) {
            ArrayList arrayList = this.f32413d;
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                C0336a c0336a = (C0336a) arrayList.get(i11);
                if (c0336a.f32410a == i10) {
                    return c0336a;
                }
            }
            return null;
        }

        public final b d(int i10) {
            ArrayList arrayList = this.f32412c;
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                b bVar = (b) arrayList.get(i11);
                if (bVar.f32410a == i10) {
                    return bVar;
                }
            }
            return null;
        }

        @Override // s5.a
        public final String toString() {
            return a.a(this.f32410a) + " leaves: " + Arrays.toString(this.f32412c.toArray()) + " containers: " + Arrays.toString(this.f32413d.toArray());
        }
    }

    public static final class b extends a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final x f32414b;

        public b(int i10, x xVar) {
            super(i10);
            this.f32414b = xVar;
        }
    }

    public a(int i10) {
        this.f32410a = i10;
    }

    public static String a(int i10) {
        return "" + ((char) ((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) + ((char) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) + ((char) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG)) + ((char) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG));
    }

    public static int b(int i10) {
        return (i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG;
    }

    public String toString() {
        return a(this.f32410a);
    }
}
