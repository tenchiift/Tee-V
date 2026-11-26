package c7;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface w {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5502a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f5503b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f5504c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f5505d;

        public a(int i10, int i11, int i12, int i13) {
            this.f5502a = i10;
            this.f5503b = i11;
            this.f5504c = i12;
            this.f5505d = i13;
        }

        public final boolean a(int i10) {
            if (i10 == 1) {
                if (this.f5502a - this.f5503b <= 1) {
                    return false;
                }
            } else if (this.f5504c - this.f5505d <= 1) {
                return false;
            }
            return true;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5506a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f5507b;

        public b(int i10, long j) {
            d7.a.b(j >= 0);
            this.f5506a = i10;
            this.f5507b = j;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final IOException f5508a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f5509b;

        public c(int i10, IOException iOException) {
            this.f5508a = iOException;
            this.f5509b = i10;
        }
    }
}
