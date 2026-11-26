package q4;

import android.net.Uri;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class d implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f31160a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a5.l f31161b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f31162c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final f f31163d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final q4.b f31164e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a5.j f31165f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final bb.a f31166g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f31167h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList<b> f31168i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public s[] f31169k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g[] f31170l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long[] f31171m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long[] f31172n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f31173o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f31174p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public byte[] f31175q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f31176r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f31177s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public IOException f31178t;
    public Uri u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public byte[] f31179v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public String f31180w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public byte[] f31181x;

    public static final class a extends e4.n {
        public final String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f31182k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public byte[] f31183l;

        public a(a5.l lVar, a5.g gVar, byte[] bArr, String str, int i10) {
            super(lVar, gVar, 3, bArr);
            this.j = str;
            this.f31182k = i10;
        }

        @Override // e4.n
        public final void k(int i10, byte[] bArr) throws IOException {
            this.f31183l = Arrays.copyOf(bArr, i10);
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final s[] f31184a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f31185b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f31186c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f31187d;

        public b(s sVar) {
            this.f31184a = new s[]{sVar};
            this.f31185b = 0;
            this.f31186c = -1;
            this.f31187d = -1;
        }

        public b(s[] sVarArr, int i10, int i11, int i12) {
            this.f31184a = sVarArr;
            this.f31185b = i10;
            this.f31186c = i11;
            this.f31187d = i12;
        }
    }

    public static final class c extends e4.n {
        public final int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final j f31188k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final String f31189l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public byte[] f31190m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public g f31191n;

        public c(a5.l lVar, a5.g gVar, byte[] bArr, j jVar, int i10, String str) {
            super(lVar, gVar, 4, bArr);
            this.j = i10;
            this.f31188k = jVar;
            this.f31189l = str;
        }

        @Override // e4.n
        public final void k(int i10, byte[] bArr) throws IOException {
            this.f31190m = Arrays.copyOf(bArr, i10);
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(this.f31190m);
            this.f31188k.getClass();
            this.f31191n = (g) j.b(this.f31189l, byteArrayInputStream);
        }
    }

    public d(boolean z10, a5.l lVar, i iVar, q4.b bVar, a5.j jVar, bb.a aVar) {
        this.f31160a = z10;
        this.f31161b = lVar;
        this.f31164e = bVar;
        this.f31165f = jVar;
        this.f31166g = aVar;
        String str = iVar.f31222a;
        this.f31167h = str;
        this.f31162c = new j();
        this.f31168i = new ArrayList<>();
        if (iVar.f31223b == 0) {
            this.f31163d = (f) iVar;
            return;
        }
        e4.o oVar = new e4.o("0", "application/x-mpegURL", -1, -1, -1.0f, -1, -1, -1, null, null);
        ArrayList arrayList = new ArrayList();
        arrayList.add(new s(str, oVar));
        List list = Collections.EMPTY_LIST;
        this.f31163d = new f(str, arrayList, list, list, null, null);
    }

    public final int a(e4.o oVar) {
        int i10 = 0;
        while (true) {
            s[] sVarArr = this.f31169k;
            if (i10 >= sVarArr.length) {
                throw new IllegalStateException("Invalid format: " + oVar);
            }
            if (sVarArr[i10].f31292b.equals(oVar)) {
                return i10;
            }
            i10++;
        }
    }

    public final int b(long j) {
        if (j == -1) {
            j = 0;
        }
        int i10 = (int) (j * 0.8f);
        int i11 = 0;
        int i12 = -1;
        while (true) {
            s[] sVarArr = this.f31169k;
            if (i11 >= sVarArr.length) {
                a1.h.f(i12 != -1);
                return i12;
            }
            if (this.f31172n[i11] == 0) {
                if (sVarArr[i11].f31292b.f22104c <= i10) {
                    return i11;
                }
                i12 = i11;
            }
            i11++;
        }
    }

    public final c c(int i10) {
        Uri uriO = a4.c.o(this.f31167h, this.f31169k[i10].f31291a);
        return new c(this.f31161b, new a5.g(uriO, 0L, 0L, -1L, null, 1), this.f31175q, this.f31162c, i10, uriO.toString());
    }

    public final void d(int i10) {
        this.j = i10;
        b bVar = this.f31168i.get(i10);
        this.f31173o = bVar.f31185b;
        s[] sVarArr = bVar.f31184a;
        this.f31169k = sVarArr;
        this.f31170l = new g[sVarArr.length];
        this.f31171m = new long[sVarArr.length];
        this.f31172n = new long[sVarArr.length];
    }

    public final void e(Uri uri, String str, byte[] bArr) {
        byte[] byteArray = new BigInteger(str.toLowerCase(Locale.getDefault()).startsWith("0x") ? str.substring(2) : str, 16).toByteArray();
        byte[] bArr2 = new byte[16];
        int length = byteArray.length > 16 ? byteArray.length - 16 : 0;
        System.arraycopy(byteArray, length, bArr2, (16 - byteArray.length) + length, byteArray.length - length);
        this.u = uri;
        this.f31179v = bArr;
        this.f31180w = str;
        this.f31181x = bArr2;
    }
}
