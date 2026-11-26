package q4;

import c4.b0;
import j$.util.DesugarCollections;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class j implements a5.s.a<i> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f31224a = Pattern.compile("BANDWIDTH=(\\d+)\\b");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Pattern f31225b = Pattern.compile("CODECS=\"(.+?)\"");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f31226c = Pattern.compile("RESOLUTION=(\\d+x\\d+)");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f31227d = Pattern.compile("#EXTINF:([\\d.]+)\\b");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f31228e = Pattern.compile("#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Pattern f31229f = Pattern.compile("#EXT-X-TARGETDURATION:(\\d+)\\b");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f31230g = Pattern.compile("#EXT-X-VERSION:(\\d+)\\b");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Pattern f31231h = Pattern.compile("#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Pattern f31232i = Pattern.compile("METHOD=(NONE|AES-128)");
    public static final Pattern j = Pattern.compile("URI=\"(.+?)\"");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Pattern f31233k = Pattern.compile("IV=([^,.*]+)");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Pattern f31234l = Pattern.compile("TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Pattern f31235m = Pattern.compile("LANGUAGE=\"(.+?)\"");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Pattern f31236n = Pattern.compile("NAME=\"(.+?)\"");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Pattern f31237o = Pattern.compile("INSTREAM-ID=\"(.+?)\"");

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final BufferedReader f31238a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final LinkedList f31239b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f31240c;

        public a(LinkedList linkedList, BufferedReader bufferedReader) {
            this.f31239b = linkedList;
            this.f31238a = bufferedReader;
        }

        public final boolean a() throws IOException {
            String strTrim;
            if (this.f31240c == null) {
                LinkedList linkedList = this.f31239b;
                if (!linkedList.isEmpty()) {
                    this.f31240c = (String) linkedList.poll();
                    return true;
                }
                do {
                    String line = this.f31238a.readLine();
                    this.f31240c = line;
                    if (line == null) {
                        return false;
                    }
                    strTrim = line.trim();
                    this.f31240c = strTrim;
                } while (strTrim.isEmpty());
            }
            return true;
        }
    }

    public static i b(String str, InputStream inputStream) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream));
        LinkedList linkedList = new LinkedList();
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null) {
                    int i10 = b5.r.f4539a;
                    try {
                        bufferedReader.close();
                    } catch (IOException unused) {
                    }
                    throw new b0("Failed to parse the playlist, could not identify any tags.");
                }
                String strTrim = line.trim();
                if (!strTrim.isEmpty()) {
                    if (strTrim.startsWith("#EXT-X-STREAM-INF")) {
                        linkedList.add(strTrim);
                        f fVarC = c(new a(linkedList, bufferedReader), str);
                        int i11 = b5.r.f4539a;
                        try {
                            bufferedReader.close();
                        } catch (IOException unused2) {
                        }
                        return fVarC;
                    }
                    if (!strTrim.startsWith("#EXT-X-TARGETDURATION") && !strTrim.startsWith("#EXT-X-MEDIA-SEQUENCE") && !strTrim.startsWith("#EXTINF") && !strTrim.startsWith("#EXT-X-KEY") && !strTrim.startsWith("#EXT-X-BYTERANGE") && !strTrim.equals("#EXT-X-DISCONTINUITY") && !strTrim.equals("#EXT-X-DISCONTINUITY-SEQUENCE") && !strTrim.equals("#EXT-X-ENDLIST")) {
                        linkedList.add(strTrim);
                    }
                    linkedList.add(strTrim);
                    g gVarD = d(new a(linkedList, bufferedReader), str);
                    int i12 = b5.r.f4539a;
                    try {
                        bufferedReader.close();
                    } catch (IOException unused3) {
                    }
                    return gVarD;
                }
            } catch (Throwable th2) {
                int i13 = b5.r.f4539a;
                try {
                    bufferedReader.close();
                } catch (IOException unused4) {
                }
                throw th2;
            }
        }
    }

    public static f c(a aVar, String str) throws IOException {
        String str2;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        String strA = null;
        String str3 = null;
        String strA2 = null;
        String strA3 = null;
        boolean z10 = false;
        int i10 = 0;
        int i11 = -1;
        int i12 = -1;
        while (aVar.a()) {
            if (aVar.a()) {
                str2 = aVar.f31240c;
                aVar.f31240c = null;
            } else {
                str2 = null;
            }
            boolean zStartsWith = str2.startsWith("#EXT-X-MEDIA");
            Pattern pattern = f31236n;
            if (zStartsWith) {
                String strB = h.b(str2, f31234l, "TYPE");
                boolean zEquals = "CLOSED-CAPTIONS".equals(strB);
                Pattern pattern2 = f31235m;
                if (!zEquals) {
                    boolean zEquals2 = "SUBTITLES".equals(strB);
                    Pattern pattern3 = j;
                    if (zEquals2) {
                        arrayList3.add(new s(h.b(str2, pattern3, "URI"), new e4.o(h.b(str2, pattern, "NAME"), "application/x-mpegURL", -1, -1, -1.0f, -1, -1, -1, h.a(str2, pattern2), strA2)));
                    } else if ("AUDIO".equals(strB)) {
                        String strA4 = h.a(str2, pattern2);
                        String strA5 = h.a(str2, pattern3);
                        if (strA5 != null) {
                            arrayList2.add(new s(strA5, new e4.o(h.b(str2, pattern, "NAME"), "application/x-mpegURL", -1, -1, -1.0f, -1, -1, -1, strA4, strA2)));
                        } else {
                            str3 = strA4;
                        }
                    }
                } else if ("CC1".equals(h.b(str2, f31237o, "INSTREAM-ID"))) {
                    strA = h.a(str2, pattern2);
                }
            } else if (str2.startsWith("#EXT-X-STREAM-INF")) {
                i10 = Integer.parseInt(h.b(str2, f31224a, "BANDWIDTH"));
                strA2 = h.a(str2, f31225b);
                strA3 = h.a(str2, pattern);
                String strA6 = h.a(str2, f31226c);
                z10 = true;
                if (strA6 != null) {
                    String[] strArrSplit = strA6.split("x");
                    int i13 = Integer.parseInt(strArrSplit[0]);
                    if (i13 <= 0) {
                        i13 = -1;
                    }
                    int i14 = Integer.parseInt(strArrSplit[1]);
                    if (i14 <= 0) {
                        i14 = -1;
                    }
                    i12 = i14;
                    i11 = i13;
                } else {
                    i11 = -1;
                    i12 = -1;
                }
            } else if (str2.startsWith("#") || !z10) {
                i11 = i11;
                i12 = i12;
                i10 = i10;
            } else {
                if (strA3 == null) {
                    strA3 = Integer.toString(arrayList.size());
                }
                arrayList.add(new s(str2, new e4.o(strA3, "application/x-mpegURL", i11, i12, -1.0f, -1, -1, i10, null, strA2)));
                strA2 = null;
                strA3 = null;
                z10 = false;
                i10 = 0;
                i11 = -1;
                i12 = -1;
            }
        }
        return new f(str, arrayList, arrayList2, arrayList3, str3, strA);
    }

    public static g d(a aVar, String str) throws IOException {
        char c10;
        String str2;
        String hexString;
        ArrayList arrayList = new ArrayList();
        int i10 = 1;
        long j10 = 0;
        long j11 = 0;
        long j12 = -1;
        String strA = null;
        String str3 = null;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        boolean z10 = true;
        double d10 = 0.0d;
        int i14 = 0;
        boolean zEquals = false;
        while (aVar.a()) {
            if (aVar.a()) {
                c10 = 0;
                str2 = aVar.f31240c;
                aVar.f31240c = null;
            } else {
                c10 = 0;
                str2 = null;
            }
            if (str2.startsWith("#EXT-X-TARGETDURATION")) {
                i13 = Integer.parseInt(h.b(str2, f31229f, "#EXT-X-TARGETDURATION"));
            } else if (str2.startsWith("#EXT-X-MEDIA-SEQUENCE")) {
                i11 = Integer.parseInt(h.b(str2, f31228e, "#EXT-X-MEDIA-SEQUENCE"));
                i12 = i11;
            } else if (str2.startsWith("#EXT-X-VERSION")) {
                Integer.parseInt(h.b(str2, f31230g, "#EXT-X-VERSION"));
            } else if (str2.startsWith("#EXTINF")) {
                d10 = Double.parseDouble(h.b(str2, f31227d, "#EXTINF"));
            } else if (str2.startsWith("#EXT-X-KEY")) {
                zEquals = "AES-128".equals(h.b(str2, f31232i, "METHOD"));
                if (zEquals) {
                    String strB = h.b(str2, j, "URI");
                    strA = h.a(str2, f31233k);
                    str3 = strB;
                } else {
                    strA = null;
                    str3 = null;
                }
            } else if (str2.startsWith("#EXT-X-BYTERANGE")) {
                String[] strArrSplit = h.b(str2, f31231h, "#EXT-X-BYTERANGE").split("@");
                j12 = Long.parseLong(strArrSplit[c10]);
                if (strArrSplit.length > i10) {
                    j10 = Long.parseLong(strArrSplit[i10]);
                }
            } else if (str2.startsWith("#EXT-X-DISCONTINUITY-SEQUENCE")) {
                i14 = Integer.parseInt(str2.substring(str2.indexOf(58) + i10));
            } else if (str2.equals("#EXT-X-DISCONTINUITY")) {
                i14++;
            } else if (!str2.startsWith("#")) {
                if (zEquals) {
                    hexString = strA != null ? strA : Integer.toHexString(i11);
                } else {
                    hexString = null;
                }
                i11++;
                long j13 = j12 == -1 ? 0L : j10;
                arrayList.add(new g.a(str2, d10, i14, j11, zEquals, str3, hexString, j13, j12));
                j11 += (long) (d10 * 1000000.0d);
                if (j12 != -1) {
                    j13 += j12;
                }
                j10 = j13;
                j12 = -1;
                i10 = 1;
                d10 = 0.0d;
            } else if (str2.equals("#EXT-X-ENDLIST")) {
                i10 = 1;
                z10 = false;
            } else {
                i10 = 1;
            }
        }
        return new g(str, i12, i13, z10, DesugarCollections.unmodifiableList(arrayList));
    }

    @Override // a5.s.a
    public final /* bridge */ /* synthetic */ Object a(String str, a5.f fVar) throws IOException {
        return b(str, fVar);
    }
}
