package c7;

import android.net.Uri;
import j$.util.DesugarCollections;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f5414a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f5415b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f5416c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Map<String, String> f5417d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f5418e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f5419f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f5420g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f5421h;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Uri f5422a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5423b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public byte[] f5424c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Map<String, String> f5425d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f5426e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f5427f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f5428g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f5429h;
    }

    public l(Uri uri) {
        this(uri, 0L, -1L);
    }

    public l(Uri uri, int i10, byte[] bArr, Map map, long j, long j10, String str, int i11) {
        d7.a.b(j >= 0);
        d7.a.b(j >= 0);
        d7.a.b(j10 > 0 || j10 == -1);
        this.f5414a = uri;
        this.f5415b = i10;
        this.f5416c = (bArr == null || bArr.length == 0) ? null : bArr;
        this.f5417d = DesugarCollections.unmodifiableMap(new HashMap(map));
        this.f5418e = j;
        this.f5419f = j10;
        this.f5420g = str;
        this.f5421h = i11;
    }

    public l(Uri uri, long j, long j10) {
        this(uri, 1, null, Collections.EMPTY_MAP, j, j10, null, 0);
    }

    public final a a() {
        a aVar = new a();
        aVar.f5422a = this.f5414a;
        aVar.f5423b = this.f5415b;
        aVar.f5424c = this.f5416c;
        aVar.f5425d = this.f5417d;
        aVar.f5426e = this.f5418e;
        aVar.f5427f = this.f5419f;
        aVar.f5428g = this.f5420g;
        aVar.f5429h = this.f5421h;
        return aVar;
    }

    public final l b(long j) {
        long j10 = this.f5419f;
        long j11 = j10 != -1 ? j10 - j : -1L;
        if (j == 0 && j10 == j11) {
            return this;
        }
        return new l(this.f5414a, this.f5415b, this.f5416c, this.f5417d, this.f5418e + j, j11, this.f5420g, this.f5421h);
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder("DataSpec[");
        int i10 = this.f5415b;
        if (i10 == 1) {
            str = "GET";
        } else if (i10 == 2) {
            str = "POST";
        } else {
            if (i10 != 3) {
                throw new IllegalStateException();
            }
            str = "HEAD";
        }
        sb2.append(str);
        sb2.append(" ");
        sb2.append(this.f5414a);
        sb2.append(", ");
        sb2.append(this.f5418e);
        sb2.append(", ");
        sb2.append(this.f5419f);
        sb2.append(", ");
        sb2.append(this.f5420g);
        sb2.append(", ");
        return a0.g.c(sb2, this.f5421h, "]");
    }
}
