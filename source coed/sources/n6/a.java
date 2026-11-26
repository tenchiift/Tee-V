package n6;

import c5.c1;
import d7.j0;
import java.util.HashMap;
import java.util.regex.Pattern;
import q9.t;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f28813a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28814b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f28815c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f28816d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f28817e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f28818f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f28819g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f28820h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final t<String, String> f28821i;
    public final b j;

    /* JADX INFO: renamed from: n6.a$a, reason: collision with other inner class name */
    public static final class C0286a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f28822a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f28823b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f28824c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f28825d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final HashMap<String, String> f28826e = new HashMap<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f28827f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public String f28828g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f28829h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public String f28830i;

        public C0286a(int i10, String str, int i11, String str2) {
            this.f28822a = str;
            this.f28823b = i10;
            this.f28824c = str2;
            this.f28825d = i11;
        }

        public final a a() {
            HashMap<String, String> map = this.f28826e;
            try {
                d7.a.d(map.containsKey("rtpmap"));
                String str = map.get("rtpmap");
                int i10 = j0.f21513a;
                return new a(this, t.a(map), b.a(str));
            } catch (c1 e10) {
                throw new IllegalStateException(e10);
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f28831a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f28832b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f28833c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f28834d;

        public b(int i10, String str, int i11, int i12) {
            this.f28831a = i10;
            this.f28832b = str;
            this.f28833c = i11;
            this.f28834d = i12;
        }

        public static b a(String str) throws c1 {
            int i10 = j0.f21513a;
            String[] strArrSplit = str.split(" ", 2);
            d7.a.b(strArrSplit.length == 2);
            String str2 = strArrSplit[0];
            Pattern pattern = com.google.android.exoplayer2.source.rtsp.h.f9926a;
            try {
                int i11 = Integer.parseInt(str2);
                int i12 = -1;
                String[] strArrSplit2 = strArrSplit[1].trim().split("/", -1);
                d7.a.b(strArrSplit2.length >= 2);
                String str3 = strArrSplit2[1];
                try {
                    int i13 = Integer.parseInt(str3);
                    if (strArrSplit2.length == 3) {
                        String str4 = strArrSplit2[2];
                        try {
                            i12 = Integer.parseInt(str4);
                        } catch (NumberFormatException e10) {
                            throw c1.b(e10, str4);
                        }
                    }
                    return new b(i11, strArrSplit2[0], i13, i12);
                } catch (NumberFormatException e11) {
                    throw c1.b(e11, str3);
                }
            } catch (NumberFormatException e12) {
                throw c1.b(e12, str2);
            }
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && b.class == obj.getClass()) {
                b bVar = (b) obj;
                if (this.f28831a == bVar.f28831a && this.f28832b.equals(bVar.f28832b) && this.f28833c == bVar.f28833c && this.f28834d == bVar.f28834d) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return ((a0.a.a((217 + this.f28831a) * 31, 31, this.f28832b) + this.f28833c) * 31) + this.f28834d;
        }
    }

    public a() {
        throw null;
    }

    public a(C0286a c0286a, t tVar, b bVar) {
        this.f28813a = c0286a.f28822a;
        this.f28814b = c0286a.f28823b;
        this.f28815c = c0286a.f28824c;
        this.f28816d = c0286a.f28825d;
        this.f28818f = c0286a.f28828g;
        this.f28819g = c0286a.f28829h;
        this.f28817e = c0286a.f28827f;
        this.f28820h = c0286a.f28830i;
        this.f28821i = tVar;
        this.j = bVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && a.class == obj.getClass()) {
            a aVar = (a) obj;
            if (this.f28813a.equals(aVar.f28813a) && this.f28814b == aVar.f28814b && this.f28815c.equals(aVar.f28815c) && this.f28816d == aVar.f28816d && this.f28817e == aVar.f28817e && this.f28821i.equals(aVar.f28821i) && this.j.equals(aVar.j) && j0.a(this.f28818f, aVar.f28818f) && j0.a(this.f28819g, aVar.f28819g) && j0.a(this.f28820h, aVar.f28820h)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int iHashCode = (this.j.hashCode() + ((this.f28821i.hashCode() + ((((a0.a.a((a0.a.a(217, 31, this.f28813a) + this.f28814b) * 31, 31, this.f28815c) + this.f28816d) * 31) + this.f28817e) * 31)) * 31)) * 31;
        String str = this.f28818f;
        int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
        String str2 = this.f28819g;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.f28820h;
        return iHashCode3 + (str3 != null ? str3.hashCode() : 0);
    }
}
