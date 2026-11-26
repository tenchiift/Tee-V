package e7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f22358a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a f22359b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f22360c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f22361d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22362e;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f22363a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f22364b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f22365c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f22366d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f22367e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f22368f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final boolean[] f22369g = new boolean[15];

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f22370h;

        public final boolean a() {
            return this.f22366d > 15 && this.f22370h == 0;
        }

        public final void b(long j) {
            long j10 = this.f22366d;
            if (j10 == 0) {
                this.f22363a = j;
            } else if (j10 == 1) {
                long j11 = j - this.f22363a;
                this.f22364b = j11;
                this.f22368f = j11;
                this.f22367e = 1L;
            } else {
                long j12 = j - this.f22365c;
                int i10 = (int) (j10 % 15);
                long jAbs = Math.abs(j12 - this.f22364b);
                boolean[] zArr = this.f22369g;
                if (jAbs <= 1000000) {
                    this.f22367e++;
                    this.f22368f += j12;
                    if (zArr[i10]) {
                        zArr[i10] = false;
                        this.f22370h--;
                    }
                } else if (!zArr[i10]) {
                    zArr[i10] = true;
                    this.f22370h++;
                }
            }
            this.f22366d++;
            this.f22365c = j;
        }

        public final void c() {
            this.f22366d = 0L;
            this.f22367e = 0L;
            this.f22368f = 0L;
            this.f22370h = 0;
            Arrays.fill(this.f22369g, false);
        }
    }
}
