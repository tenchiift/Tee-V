package com.huawei.openalliance.ad.ppskit;

/* JADX INFO: loaded from: classes3.dex */
public class mi {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16911a = "MediaState";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f16912b = a.IDLE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final byte[] f16913c = new byte[0];

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.mi$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f16914a;

        static {
            int[] iArr = new int[a.values().length];
            f16914a = iArr;
            try {
                iArr[a.PREPARED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f16914a[a.PLAYING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f16914a[a.PAUSED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f16914a[a.PLAYBACK_COMPLETED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public enum a {
        END(-2),
        ERROR(-1),
        IDLE(0),
        INITIALIZED(1),
        PREPARING(2),
        PREPARED(3),
        PLAYING(4),
        PAUSED(5),
        PLAYBACK_COMPLETED(6);

        int j;

        a(int i10) {
            this.j = i10;
        }

        public int a() {
            return this.j;
        }

        @Override // java.lang.Enum
        public String toString() {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(name());
            sb2.append("(");
            return a0.g.c(sb2, this.j, ")");
        }
    }

    public boolean a() {
        boolean z10;
        synchronized (this.f16913c) {
            int i10 = AnonymousClass1.f16914a[this.f16912b.ordinal()];
            z10 = true;
            if (i10 != 1 && i10 != 2 && i10 != 3 && i10 != 4) {
                z10 = false;
            }
        }
        return z10;
    }

    public boolean a(a aVar) {
        boolean z10;
        synchronized (this.f16913c) {
            z10 = this.f16912b == aVar;
        }
        return z10;
    }

    public int b() {
        int iA;
        synchronized (this.f16913c) {
            iA = this.f16912b.a();
        }
        return iA;
    }

    public boolean b(a aVar) {
        return !a(aVar);
    }

    public void c(a aVar) {
        if (aVar == null) {
            return;
        }
        synchronized (this.f16913c) {
            try {
                if (this.f16912b != a.END) {
                    lw.b(f16911a, "switchToState: %s", aVar);
                    this.f16912b = aVar;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String toString() {
        String string;
        synchronized (this.f16913c) {
            string = this.f16912b.toString();
        }
        return string;
    }
}
