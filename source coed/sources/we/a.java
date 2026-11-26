package we;

import java.lang.reflect.Array;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f36331a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f36332b = new int[4];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f36333c = new g();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final short[][] f36334d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final short[] f36335e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final short[] f36336f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final short[] f36337g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final short[] f36338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final short[][] f36339i;
    public final short[][] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final short[][] f36340k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final short[] f36341l;

    /* JADX INFO: renamed from: we.a$a, reason: collision with other inner class name */
    public abstract class AbstractC0382a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final short[] f36342a = new short[2];

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final short[][] f36343b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final short[][] f36344c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final short[] f36345d;

        public AbstractC0382a() {
            Class cls = Short.TYPE;
            this.f36343b = (short[][]) Array.newInstance((Class<?>) cls, 16, 8);
            this.f36344c = (short[][]) Array.newInstance((Class<?>) cls, 16, 8);
            this.f36345d = new short[256];
        }

        public void a() {
            short[][] sArr;
            k7.c.m(this.f36342a);
            int i10 = 0;
            while (true) {
                sArr = this.f36343b;
                if (i10 >= sArr.length) {
                    break;
                }
                k7.c.m(sArr[i10]);
                i10++;
            }
            for (int i11 = 0; i11 < sArr.length; i11++) {
                k7.c.m(this.f36344c[i11]);
            }
            k7.c.m(this.f36345d);
        }
    }

    public abstract class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36346a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f36347b;

        /* JADX INFO: renamed from: we.a$b$a, reason: collision with other inner class name */
        public abstract class AbstractC0383a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final short[] f36348a = new short[768];
        }

        public b(int i10, int i11) {
            this.f36346a = i10;
            this.f36347b = (1 << i11) - 1;
        }

        public final int a(int i10, int i11) {
            int i12 = this.f36346a;
            return (i10 >> (8 - i12)) + ((i11 & this.f36347b) << i12);
        }
    }

    public a(int i10) {
        Class cls = Short.TYPE;
        this.f36334d = (short[][]) Array.newInstance((Class<?>) cls, 12, 16);
        this.f36335e = new short[12];
        this.f36336f = new short[12];
        this.f36337g = new short[12];
        this.f36338h = new short[12];
        this.f36339i = (short[][]) Array.newInstance((Class<?>) cls, 12, 16);
        this.j = (short[][]) Array.newInstance((Class<?>) cls, 4, 64);
        this.f36340k = new short[][]{new short[2], new short[2], new short[4], new short[4], new short[8], new short[8], new short[16], new short[16], new short[32], new short[32]};
        this.f36341l = new short[16];
        this.f36331a = (1 << i10) - 1;
    }

    public void a() {
        int[] iArr = this.f36332b;
        int i10 = 0;
        iArr[0] = 0;
        iArr[1] = 0;
        iArr[2] = 0;
        iArr[3] = 0;
        this.f36333c.f36386a = 0;
        int i11 = 0;
        while (true) {
            short[][] sArr = this.f36334d;
            if (i11 >= sArr.length) {
                break;
            }
            k7.c.m(sArr[i11]);
            i11++;
        }
        k7.c.m(this.f36335e);
        k7.c.m(this.f36336f);
        k7.c.m(this.f36337g);
        k7.c.m(this.f36338h);
        int i12 = 0;
        while (true) {
            short[][] sArr2 = this.f36339i;
            if (i12 >= sArr2.length) {
                break;
            }
            k7.c.m(sArr2[i12]);
            i12++;
        }
        int i13 = 0;
        while (true) {
            short[][] sArr3 = this.j;
            if (i13 >= sArr3.length) {
                break;
            }
            k7.c.m(sArr3[i13]);
            i13++;
        }
        while (true) {
            short[][] sArr4 = this.f36340k;
            if (i10 >= sArr4.length) {
                k7.c.m(this.f36341l);
                return;
            } else {
                k7.c.m(sArr4[i10]);
                i10++;
            }
        }
    }
}
