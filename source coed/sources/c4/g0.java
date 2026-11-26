package c4;

import android.os.SystemClock;

/* JADX INFO: loaded from: classes.dex */
public interface g0 {

    public static final class a implements g0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f4786a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f4787b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f4788c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f4789d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final a4.b f4790e;

        public a(long j, long j10, long j11, long j12, a4.b bVar) {
            this.f4786a = j;
            this.f4787b = j10;
            this.f4788c = j11;
            this.f4789d = j12;
            this.f4790e = bVar;
        }

        @Override // c4.g0
        public final long[] a(long[] jArr) {
            if (jArr == null || jArr.length < 2) {
                jArr = new long[2];
            }
            this.f4790e.getClass();
            long jMin = Math.min(this.f4787b, (SystemClock.elapsedRealtime() * 1000) - this.f4788c);
            long jMax = this.f4786a;
            long j = this.f4789d;
            if (j != -1) {
                jMax = Math.max(jMax, jMin - j);
            }
            jArr[0] = jMax;
            jArr[1] = jMin;
            return jArr;
        }

        public final boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj != null && a.class == obj.getClass()) {
                a aVar = (a) obj;
                if (aVar.f4786a == this.f4786a && aVar.f4787b == this.f4787b && aVar.f4788c == this.f4788c && aVar.f4789d == this.f4789d) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return ((((((527 + ((int) this.f4786a)) * 31) + ((int) this.f4787b)) * 31) + ((int) this.f4788c)) * 31) + ((int) this.f4789d);
        }
    }

    public static final class b implements g0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f4791a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f4792b;

        public b(long j, long j10) {
            this.f4791a = j;
            this.f4792b = j10;
        }

        @Override // c4.g0
        public final long[] a(long[] jArr) {
            if (jArr == null || jArr.length < 2) {
                jArr = new long[2];
            }
            jArr[0] = this.f4791a;
            jArr[1] = this.f4792b;
            return jArr;
        }

        public final boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (obj != null && b.class == obj.getClass()) {
                b bVar = (b) obj;
                if (bVar.f4791a == this.f4791a && bVar.f4792b == this.f4792b) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return ((527 + ((int) this.f4791a)) * 31) + ((int) this.f4792b);
        }
    }

    long[] a(long[] jArr);
}
