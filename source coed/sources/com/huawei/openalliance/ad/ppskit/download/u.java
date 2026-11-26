package com.huawei.openalliance.ad.ppskit.download;

import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f15521a = "DownloadWorker.SpeedAdjuster";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f15522b = 100;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f15523c = 1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final long f15524d = 120000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f15525e = 30;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f15526f = 1024;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f15527g = 10;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final a f15528h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final int f15529i;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f15530a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f15531b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f15532c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        long f15533d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        long f15534e;

        public int a() {
            return this.f15530a;
        }

        public void a(int i10) {
            this.f15530a = i10;
        }

        public void a(long j) {
            this.f15533d = j;
        }

        public void a(boolean z10) {
            this.f15531b = z10;
        }

        public void b(int i10) {
            this.f15532c = i10;
        }

        public void b(long j) {
            this.f15534e = j;
        }

        public boolean b() {
            return this.f15531b;
        }

        public int c() {
            return this.f15532c;
        }

        public long d() {
            return this.f15533d;
        }

        public long e() {
            return this.f15534e;
        }
    }

    public u(e eVar, int i10) {
        this.f15529i = i10;
        a aVar = new a();
        this.f15528h = aVar;
        boolean zF = eVar.f();
        aVar.f15531b = zF;
        aVar.f15530a = zF ? 100 : i10;
        aVar.f15532c = eVar.g();
        aVar.f15533d = System.currentTimeMillis();
        aVar.f15534e = 0L;
    }

    public a a() {
        return this.f15528h;
    }

    public void a(int i10) {
        a aVar = this.f15528h;
        aVar.f15534e += (long) i10;
        if (aVar.f15531b) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            a aVar2 = this.f15528h;
            long j = jCurrentTimeMillis - aVar2.f15533d;
            if (j >= 10) {
                lw.a(f15521a, "totalReadLengthDuringCheckPoints: %d checkDuration: %d", Long.valueOf(aVar2.f15534e), Long.valueOf(j));
                a aVar3 = this.f15528h;
                aVar3.f15533d = jCurrentTimeMillis;
                long j10 = ((aVar3.f15534e * 100000) / j) / 100;
                long jAbs = Math.abs(j10 - ((long) aVar3.f15532c));
                lw.a(f15521a, "current speed: %d target speed: %d diff: %d maxReadDSize: %d", Long.valueOf(j10), Integer.valueOf(this.f15528h.f15532c), Long.valueOf(jAbs), Integer.valueOf(this.f15528h.f15530a));
                if (jAbs > 1024) {
                    a aVar4 = this.f15528h;
                    if (j10 > aVar4.f15532c) {
                        int i11 = aVar4.f15530a;
                        if (i11 <= 1) {
                            long j11 = (((j * jAbs) * 100) / j10) / 100;
                            if (j11 > 120000) {
                                j11 = 120000;
                            }
                            lw.a(f15521a, "sleep time: %d", Long.valueOf(j11));
                            try {
                                Thread.sleep(j11);
                            } catch (InterruptedException unused) {
                            }
                        } else {
                            int i12 = i11 - 30;
                            aVar4.f15530a = i12;
                            if (i12 < 1) {
                                i12 = 1;
                            }
                            aVar4.f15530a = i12;
                        }
                    } else {
                        int i13 = aVar4.f15530a + 30;
                        aVar4.f15530a = i13;
                        int i14 = this.f15529i;
                        if (i13 > i14) {
                            i13 = i14;
                        }
                        aVar4.f15530a = i13;
                    }
                }
                lw.a(f15521a, "max read size: %d", Integer.valueOf(this.f15528h.f15530a));
                this.f15528h.f15534e = 0L;
            }
        }
    }
}
