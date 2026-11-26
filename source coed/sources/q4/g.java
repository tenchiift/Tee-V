package q4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g extends i {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f31208c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f31209d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List<a> f31210e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f31211f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f31212g;

    public static final class a implements Comparable<Long> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f31213a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final double f31214b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f31215c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f31216d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f31217e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f31218f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final String f31219g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long f31220h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f31221i;

        public a(String str, double d10, int i10, long j, boolean z10, String str2, String str3, long j10, long j11) {
            this.f31213a = str;
            this.f31214b = d10;
            this.f31215c = i10;
            this.f31216d = j;
            this.f31217e = z10;
            this.f31218f = str2;
            this.f31219g = str3;
            this.f31220h = j10;
            this.f31221i = j11;
        }

        @Override // java.lang.Comparable
        public final int compareTo(Long l10) {
            Long l11 = l10;
            long jLongValue = l11.longValue();
            long j = this.f31216d;
            if (j > jLongValue) {
                return 1;
            }
            return j < l11.longValue() ? -1 : 0;
        }
    }

    public g(String str, int i10, int i11, boolean z10, List list) {
        super(str, 1);
        this.f31208c = i10;
        this.f31209d = i11;
        this.f31211f = z10;
        this.f31210e = list;
        if (list.isEmpty()) {
            this.f31212g = 0L;
        } else {
            a aVar = (a) list.get(list.size() - 1);
            this.f31212g = aVar.f31216d + ((long) (aVar.f31214b * 1000000.0d));
        }
    }
}
