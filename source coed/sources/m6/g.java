package m6;

import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import c5.c1;
import c7.z;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.hls.HlsTrackMetadataEntry;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.h0;
import d7.j0;
import d7.p;
import d7.s;
import java.io.BufferedReader;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.TreeMap;
import java.util.UUID;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.json.JSONObject;
import q9.r;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class g implements z.a<f> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f28245a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f28246b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f28222c = Pattern.compile("AVERAGE-BANDWIDTH=(\\d+)\\b");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f28224d = Pattern.compile("VIDEO=\"(.+?)\"");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Pattern f28225e = Pattern.compile("AUDIO=\"(.+?)\"");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Pattern f28226f = Pattern.compile("SUBTITLES=\"(.+?)\"");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f28227g = Pattern.compile("CLOSED-CAPTIONS=\"(.+?)\"");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Pattern f28228h = Pattern.compile("[^-]BANDWIDTH=(\\d+)\\b");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Pattern f28229i = Pattern.compile("CHANNELS=\"(.+?)\"");
    public static final Pattern j = Pattern.compile("CODECS=\"(.+?)\"");

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Pattern f28230k = Pattern.compile("RESOLUTION=(\\d+x\\d+)");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Pattern f28231l = Pattern.compile("FRAME-RATE=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Pattern f28232m = Pattern.compile("#EXT-X-TARGETDURATION:(\\d+)\\b");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Pattern f28233n = Pattern.compile("DURATION=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final Pattern f28234o = Pattern.compile("PART-TARGET=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Pattern f28235p = Pattern.compile("#EXT-X-VERSION:(\\d+)\\b");

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final Pattern f28236q = Pattern.compile("#EXT-X-PLAYLIST-TYPE:(.+)\\b");

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final Pattern f28237r = Pattern.compile("CAN-SKIP-UNTIL=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final Pattern f28238s = c("CAN-SKIP-DATERANGES");

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final Pattern f28239t = Pattern.compile("SKIPPED-SEGMENTS=(\\d+)\\b");
    public static final Pattern u = Pattern.compile("[:|,]HOLD-BACK=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final Pattern f28240v = Pattern.compile("PART-HOLD-BACK=([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final Pattern f28241w = c("CAN-BLOCK-RELOAD");

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final Pattern f28242x = Pattern.compile("#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b");

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final Pattern f28243y = Pattern.compile("#EXTINF:([\\d\\.]+)\\b");

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final Pattern f28244z = Pattern.compile("#EXTINF:(\\s)*([\\d\\.]+)\\b");
    public static final Pattern A = Pattern.compile("#EXTINF:[\\d\\.]+\\b,(.+)");
    public static final Pattern B = Pattern.compile("LAST-MSN=(\\d+)\\b");
    public static final Pattern C = Pattern.compile("LAST-PART=(\\d+)\\b");
    public static final Pattern D = Pattern.compile("TIME-OFFSET=(-?[\\d\\.]+)\\b");
    public static final Pattern E = Pattern.compile("#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b");
    public static final Pattern F = Pattern.compile("BYTERANGE=\"(\\d+(?:@\\d+)?)\\b\"");
    public static final Pattern G = Pattern.compile("BYTERANGE-START=(\\d+)\\b");
    public static final Pattern H = Pattern.compile("BYTERANGE-LENGTH=(\\d+)\\b");
    public static final Pattern I = Pattern.compile("METHOD=(NONE|AES-128|SAMPLE-AES|SAMPLE-AES-CENC|SAMPLE-AES-CTR)\\s*(?:,|$)");
    public static final Pattern J = Pattern.compile("KEYFORMAT=\"(.+?)\"");
    public static final Pattern K = Pattern.compile("KEYFORMATVERSIONS=\"(.+?)\"");
    public static final Pattern L = Pattern.compile("URI=\"(.+?)\"");
    public static final Pattern M = Pattern.compile("IV=([^,.*]+)");
    public static final Pattern N = Pattern.compile("TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)");
    public static final Pattern O = Pattern.compile("TYPE=(PART|MAP)");
    public static final Pattern P = Pattern.compile("LANGUAGE=\"(.+?)\"");
    public static final Pattern Q = Pattern.compile("NAME=\"(.+?)\"");
    public static final Pattern R = Pattern.compile("GROUP-ID=\"(.+?)\"");
    public static final Pattern S = Pattern.compile("CHARACTERISTICS=\"(.+?)\"");
    public static final Pattern T = Pattern.compile("INSTREAM-ID=\"((?:CC|SERVICE)\\d+)\"");
    public static final Pattern U = c("AUTOSELECT");
    public static final Pattern V = c("DEFAULT");
    public static final Pattern W = c("FORCED");
    public static final Pattern X = c("INDEPENDENT");
    public static final Pattern Y = c("GAP");
    public static final Pattern Z = c("PRECISE");

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public static final Pattern f28220a0 = Pattern.compile("VALUE=\"(.+?)\"");

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final Pattern f28221b0 = Pattern.compile("IMPORT=\"(.+?)\"");

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final Pattern f28223c0 = Pattern.compile("\\{\\$([a-zA-Z0-9\\-_]+)\\}");

    public static final class a extends IOException {
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final BufferedReader f28247a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayDeque f28248b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f28249c;

        public b(ArrayDeque arrayDeque, BufferedReader bufferedReader) {
            this.f28248b = arrayDeque;
            this.f28247a = bufferedReader;
        }

        @EnsuresNonNullIf(expression = {"next"}, result = true)
        public final boolean a() throws IOException {
            String strTrim;
            if (this.f28249c == null) {
                ArrayDeque arrayDeque = this.f28248b;
                if (!arrayDeque.isEmpty()) {
                    String str = (String) arrayDeque.poll();
                    str.getClass();
                    this.f28249c = str;
                    return true;
                }
                do {
                    String line = this.f28247a.readLine();
                    this.f28249c = line;
                    if (line == null) {
                        return false;
                    }
                    strTrim = line.trim();
                    this.f28249c = strTrim;
                } while (strTrim.isEmpty());
            }
            return true;
        }

        public final String b() throws IOException {
            if (!a()) {
                throw new NoSuchElementException();
            }
            String str = this.f28249c;
            this.f28249c = null;
            return str;
        }
    }

    public g(d dVar, e eVar) {
        this.f28245a = dVar;
        this.f28246b = eVar;
    }

    public static UUID b(byte[] bArr) {
        long j10 = 0;
        long j11 = 0;
        for (int i10 = 0; i10 < 8; i10++) {
            j11 = (j11 << 8) | (255 & ((long) bArr[i10]));
        }
        for (int i11 = 8; i11 < 16; i11++) {
            j10 = (j10 << 8) | (((long) bArr[i11]) & 255);
        }
        return new UUID(j11, j10);
    }

    public static Pattern c(String str) {
        return Pattern.compile(str.concat("=(NO|YES)"));
    }

    public static DrmInitData d(String str, DrmInitData.SchemeData[] schemeDataArr) {
        DrmInitData.SchemeData[] schemeDataArr2 = new DrmInitData.SchemeData[schemeDataArr.length];
        for (int i10 = 0; i10 < schemeDataArr.length; i10++) {
            DrmInitData.SchemeData schemeData = schemeDataArr[i10];
            schemeDataArr2[i10] = new DrmInitData.SchemeData(schemeData.f9468b, schemeData.f9469c, schemeData.f9470d, null);
        }
        return new DrmInitData(str, true, schemeDataArr2);
    }

    public static ArrayList e(String str, String str2, HashMap map) throws c1 {
        byte[] bArrDecode;
        byte[] bArrDecode2;
        ArrayList arrayList = new ArrayList();
        String strL = l(str, K, "1", map);
        boolean zEquals = "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed".equals(str2);
        Pattern pattern = L;
        if (zEquals) {
            String strM = m(str, pattern, map);
            arrayList.add(new DrmInitData.SchemeData(c5.f.f4988d, null, "video/mp4", Base64.decode(strM.substring(strM.indexOf(44)), 0)));
            return arrayList;
        }
        try {
            if ("PRMNAGRA".equals(str2) && "1".equals(strL)) {
                String strM2 = m(str, pattern, map);
                String str3 = (String) new JSONObject(new String(Base64.decode(strM2.substring(strM2.indexOf(44)), 0), StandardCharsets.UTF_8)).get("key-id");
                if (!TextUtils.isEmpty(str3) && !aw.ex.equals(str3)) {
                    String[] strArrSplit = str3.split("\\s+");
                    UUID[] uuidArr = new UUID[strArrSplit.length];
                    for (int i10 = 0; i10 < strArrSplit.length; i10++) {
                        uuidArr[i10] = UUID.fromString(strArrSplit[i10]);
                    }
                    UUID uuid = c5.f.f4986b;
                    arrayList.add(new DrmInitData.SchemeData(uuid, null, "video/mp4", s5.g.a(uuid, uuidArr, null)));
                    return arrayList;
                }
            } else if ("urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e".equals(str2)) {
                String strM3 = m(str, pattern, map);
                if (strM3.contains(",")) {
                    strM3 = strM3.substring(strM3.indexOf(44) + 1);
                }
                try {
                    try {
                        bArrDecode2 = Base64.decode(strM3, 10);
                    } catch (IllegalArgumentException unused) {
                        bArrDecode2 = Base64.decode(strM3, 0);
                    }
                } catch (IllegalArgumentException unused2) {
                    bArrDecode2 = null;
                }
                if (bArrDecode2 != null && bArrDecode2.length == 16) {
                    UUID uuidB = b(bArrDecode2);
                    UUID uuid2 = c5.f.f4987c;
                    arrayList.add(new DrmInitData.SchemeData(uuid2, null, "video/mp4", s5.g.a(uuid2, new UUID[]{uuidB}, null)));
                } else if (bArrDecode2 != null && bArrDecode2.length > 16) {
                    arrayList.add(new DrmInitData.SchemeData(c5.f.f4987c, null, "video/mp4", bArrDecode2));
                }
            } else if ("urn:uuid:1077efec-c0b2-4d02-ace3-3c1e52e2fb4b".equals(str2)) {
                String strM4 = m(str, pattern, map);
                if (strM4.contains(",")) {
                    strM4 = strM4.substring(strM4.indexOf(44) + 1);
                }
                try {
                    try {
                        bArrDecode = Base64.decode(strM4, 10);
                    } catch (IllegalArgumentException unused3) {
                        bArrDecode = null;
                    }
                } catch (IllegalArgumentException unused4) {
                    bArrDecode = Base64.decode(strM4, 0);
                }
                if (bArrDecode != null && bArrDecode.length == 16) {
                    UUID uuidB2 = b(bArrDecode);
                    UUID uuid3 = c5.f.f4987c;
                    arrayList.add(new DrmInitData.SchemeData(uuid3, null, "video/mp4", s5.g.a(uuid3, new UUID[]{uuidB2}, null)));
                } else if (bArrDecode != null && bArrDecode.length > 16) {
                    arrayList.add(new DrmInitData.SchemeData(c5.f.f4987c, null, "video/mp4", bArrDecode));
                }
            } else {
                if ("com.widevine".equals(str2)) {
                    UUID uuid4 = c5.f.f4988d;
                    int i11 = j0.f21513a;
                    arrayList.add(new DrmInitData.SchemeData(uuid4, null, "hls", str.getBytes(p9.c.f30913c)));
                    return arrayList;
                }
                if ("com.microsoft.playready".equals(str2) && "1".equals(strL)) {
                    String strM5 = m(str, pattern, map);
                    byte[] bArrDecode3 = Base64.decode(strM5.substring(strM5.indexOf(44)), 0);
                    UUID uuid5 = c5.f.f4989e;
                    arrayList.add(new DrmInitData.SchemeData(uuid5, null, "video/mp4", s5.g.a(uuid5, null, bArrDecode3)));
                }
            }
        } catch (Exception unused5) {
        }
        return arrayList;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:115:0x036b  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v41 */
    /* JADX WARN: Type inference failed for: r14v42 */
    /* JADX WARN: Type inference failed for: r14v5 */
    public static d f(b bVar, String str) throws IOException {
        ?? r14;
        ArrayList arrayList;
        int i10;
        ArrayList arrayList2;
        d.b bVar2;
        String strD;
        int i11;
        String str2;
        d.b bVar3;
        String strD2;
        d.b bVar4;
        int i12;
        int i13;
        Uri uriD;
        int i14;
        String str3 = str;
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        ArrayList arrayList5 = new ArrayList();
        ArrayList arrayList6 = new ArrayList();
        ArrayList arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList();
        ArrayList arrayList9 = new ArrayList();
        ArrayList arrayList10 = new ArrayList();
        boolean z10 = false;
        boolean z11 = false;
        while (true) {
            boolean zA = bVar.a();
            Pattern pattern = L;
            ArrayList arrayList11 = arrayList7;
            Pattern pattern2 = Q;
            boolean z12 = z10;
            if (!zA) {
                ArrayList arrayList12 = arrayList8;
                ArrayList arrayList13 = arrayList4;
                ArrayList arrayList14 = arrayList5;
                ArrayList arrayList15 = arrayList6;
                ArrayList arrayList16 = arrayList10;
                ArrayList arrayList17 = arrayList9;
                boolean z13 = z11;
                ArrayList arrayList18 = new ArrayList();
                HashSet hashSet = new HashSet();
                for (int i15 = 0; i15 < arrayList3.size(); i15++) {
                    d.b bVar5 = (d.b) arrayList3.get(i15);
                    Uri uri = bVar5.f28173a;
                    Format format = bVar5.f28174b;
                    if (hashSet.add(uri)) {
                        d7.a.d(format.j == null);
                        ArrayList arrayList19 = (ArrayList) map.get(bVar5.f28173a);
                        arrayList19.getClass();
                        Metadata metadata = new Metadata(new HlsTrackMetadataEntry(null, null, arrayList19));
                        Format.b bVarA = format.a();
                        bVarA.f9447i = metadata;
                        arrayList18.add(new d.b(bVar5.f28173a, new Format(bVarA), bVar5.f28175c, bVar5.f28176d, bVar5.f28177e, bVar5.f28178f));
                    }
                }
                Format format2 = null;
                int i16 = 0;
                List arrayList20 = null;
                while (i16 < arrayList12.size()) {
                    String str4 = (String) arrayList12.get(i16);
                    String strM = m(str4, R, map2);
                    String strM2 = m(str4, pattern2, map2);
                    Format.b bVar6 = new Format.b();
                    bVar6.f9439a = a9.b.c(strM, ":", strM2);
                    bVar6.f9440b = strM2;
                    bVar6.j = "application/x-mpegURL";
                    boolean zH = h(str4, V);
                    if (h(str4, W)) {
                        r14 = zH;
                        r14 = (zH ? 1 : 0) | 2;
                    }
                    r14 = zH;
                    int i17 = r14;
                    if (h(str4, U)) {
                        i17 = (r14 == true ? 1 : 0) | 4;
                    }
                    bVar6.f9442d = i17;
                    String strL = l(str4, S, null, map2);
                    if (TextUtils.isEmpty(strL)) {
                        arrayList = arrayList18;
                        i10 = 0;
                    } else {
                        int i18 = j0.f21513a;
                        arrayList = arrayList18;
                        String[] strArrSplit = strL.split(",", -1);
                        i10 = j0.m(strArrSplit, "public.accessibility.describes-video") ? 512 : 0;
                        if (j0.m(strArrSplit, "public.accessibility.transcribes-spoken-dialog")) {
                            i10 |= 4096;
                        }
                        if (j0.m(strArrSplit, "public.accessibility.describes-music-and-sound")) {
                            i10 |= 1024;
                        }
                        if (j0.m(strArrSplit, "public.easy-to-read")) {
                            i10 |= 8192;
                        }
                    }
                    bVar6.f9443e = i10;
                    bVar6.f9441c = l(str4, P, null, map2);
                    String strL2 = l(str4, pattern, null, map2);
                    Uri uriD2 = strL2 == null ? null : h0.d(str3, strL2);
                    Pattern pattern3 = pattern2;
                    Metadata metadata2 = new Metadata(new HlsTrackMetadataEntry(strM, strM2, Collections.EMPTY_LIST));
                    switch (m(str4, N, map2)) {
                        case "SUBTITLES":
                            arrayList2 = arrayList14;
                            int i19 = 0;
                            while (true) {
                                if (i19 >= arrayList3.size()) {
                                    bVar2 = null;
                                    break;
                                }
                                bVar2 = (d.b) arrayList3.get(i19);
                                if (strM.equals(bVar2.f28177e)) {
                                    break;
                                }
                                i19++;
                            }
                            if (bVar2 != null) {
                                String strR = j0.r(3, bVar2.f28174b.f9423i);
                                bVar6.f9446h = strR;
                                strD = s.d(strR);
                            } else {
                                strD = null;
                            }
                            if (strD == null) {
                                strD = "text/vtt";
                            }
                            bVar6.f9448k = strD;
                            bVar6.f9447i = metadata2;
                            if (uriD2 != null) {
                                d.a aVar = new d.a(uriD2, new Format(bVar6), strM2);
                                arrayList15 = arrayList15;
                                arrayList15.add(aVar);
                                break;
                            } else {
                                arrayList15 = arrayList15;
                                p.f("HlsPlaylistParser", "EXT-X-MEDIA tag with missing mandatory URI attribute: skipping");
                                break;
                            }
                            break;
                        case "CLOSED-CAPTIONS":
                            arrayList2 = arrayList14;
                            String strM3 = m(str4, T, map2);
                            if (strM3.startsWith("CC")) {
                                i11 = Integer.parseInt(strM3.substring(2));
                                str2 = "application/cea-608";
                            } else {
                                i11 = Integer.parseInt(strM3.substring(7));
                                str2 = "application/cea-708";
                            }
                            if (arrayList20 == null) {
                                arrayList20 = new ArrayList();
                            }
                            bVar6.f9448k = str2;
                            bVar6.C = i11;
                            arrayList20.add(new Format(bVar6));
                            break;
                        case "AUDIO":
                            ArrayList arrayList21 = arrayList13;
                            int i20 = 0;
                            while (true) {
                                if (i20 >= arrayList3.size()) {
                                    bVar3 = null;
                                    break;
                                }
                                bVar3 = (d.b) arrayList3.get(i20);
                                int i21 = i20;
                                if (strM.equals(bVar3.f28176d)) {
                                    break;
                                }
                                i20 = i21 + 1;
                            }
                            if (bVar3 != null) {
                                String strR2 = j0.r(1, bVar3.f28174b.f9423i);
                                bVar6.f9446h = strR2;
                                strD2 = s.d(strR2);
                            } else {
                                strD2 = null;
                            }
                            arrayList13 = arrayList21;
                            String strL3 = l(str4, f28229i, null, map2);
                            if (strL3 != null) {
                                int i22 = j0.f21513a;
                                bVar6.f9460x = Integer.parseInt(strL3.split("/", 2)[0]);
                                if ("audio/eac3".equals(strD2) && strL3.endsWith("/JOC")) {
                                    bVar6.f9446h = "ec+3";
                                    strD2 = "audio/eac3-joc";
                                }
                            }
                            bVar6.f9448k = strD2;
                            if (uriD2 != null) {
                                bVar6.f9447i = metadata2;
                                arrayList2 = arrayList14;
                                arrayList2.add(new d.a(uriD2, new Format(bVar6), strM2));
                            } else {
                                arrayList2 = arrayList14;
                                if (bVar3 != null) {
                                    format2 = new Format(bVar6);
                                }
                            }
                            break;
                        case "VIDEO":
                            int i23 = 0;
                            while (true) {
                                if (i23 >= arrayList3.size()) {
                                    bVar4 = null;
                                    break;
                                }
                                bVar4 = (d.b) arrayList3.get(i23);
                                if (strM.equals(bVar4.f28175c)) {
                                    break;
                                }
                                i23++;
                            }
                            if (bVar4 != null) {
                                Format format3 = bVar4.f28174b;
                                String strR3 = j0.r(2, format3.f9423i);
                                bVar6.f9446h = strR3;
                                bVar6.f9448k = s.d(strR3);
                                bVar6.f9453p = format3.f9430q;
                                bVar6.f9454q = format3.f9431r;
                                bVar6.f9455r = format3.f9432s;
                            }
                            if (uriD2 != null) {
                                bVar6.f9447i = metadata2;
                                arrayList13.add(new d.a(uriD2, new Format(bVar6), strM2));
                                break;
                            }
                        default:
                            arrayList2 = arrayList14;
                            break;
                    }
                    i16++;
                    arrayList18 = arrayList;
                    str3 = str;
                    arrayList15 = arrayList15;
                    arrayList14 = arrayList2;
                    pattern2 = pattern3;
                }
                ArrayList arrayList22 = arrayList18;
                ArrayList arrayList23 = arrayList15;
                ArrayList arrayList24 = arrayList14;
                if (z12) {
                    arrayList20 = Collections.EMPTY_LIST;
                }
                return new d(str, arrayList16, arrayList22, arrayList13, arrayList24, arrayList23, arrayList11, format2, arrayList20, z13, map2, arrayList17);
            }
            String strB = bVar.b();
            if (strB.startsWith("#EXT")) {
                arrayList10.add(strB);
            }
            boolean zStartsWith = strB.startsWith("#EXT-X-I-FRAME-STREAM-INF");
            ArrayList arrayList25 = arrayList10;
            if (strB.startsWith("#EXT-X-DEFINE")) {
                map2.put(m(strB, pattern2, map2), m(strB, f28220a0, map2));
            } else {
                if (strB.equals("#EXT-X-INDEPENDENT-SEGMENTS")) {
                    arrayList5 = arrayList5;
                    z10 = z12;
                    z11 = true;
                } else if (strB.startsWith("#EXT-X-MEDIA")) {
                    arrayList8.add(strB);
                } else if (strB.startsWith("#EXT-X-SESSION-KEY")) {
                    ArrayList arrayListE = e(strB, l(strB, J, "identity", map2), map2);
                    if (!arrayListE.isEmpty()) {
                        String strM4 = m(strB, I, map2);
                        arrayList9.add(new DrmInitData(("SAMPLE-AES-CENC".equals(strM4) || "SAMPLE-AES-CTR".equals(strM4)) ? "cenc" : "cbcs", true, (DrmInitData.SchemeData[]) arrayListE.toArray(new DrmInitData.SchemeData[0])));
                    }
                } else if (strB.startsWith("#EXT-X-STREAM-INF") || zStartsWith) {
                    boolean zContains = z12 | strB.contains("CLOSED-CAPTIONS=NONE");
                    int i24 = zStartsWith ? 16384 : 0;
                    int iJ = j(strB, f28228h, -1);
                    int iJ2 = j(strB, f28222c, -1);
                    boolean z14 = z11;
                    String strL4 = l(strB, j, null, map2);
                    String strL5 = l(strB, f28230k, null, map2);
                    if (strL5 != null) {
                        int i25 = j0.f21513a;
                        String[] strArrSplit2 = strL5.split("x", -1);
                        int i26 = Integer.parseInt(strArrSplit2[0]);
                        i13 = Integer.parseInt(strArrSplit2[1]);
                        if (i26 <= 0 || i13 <= 0 || i26 % 2 != 0 || i13 % 2 != 0) {
                            i13 = -1;
                            i14 = -1;
                        } else {
                            i14 = i26;
                        }
                        i12 = i14;
                    } else {
                        i12 = -1;
                        i13 = -1;
                    }
                    String strL6 = l(strB, f28231l, null, map2);
                    float f10 = strL6 != null ? Float.parseFloat(strL6) : -1.0f;
                    String strL7 = l(strB, f28224d, null, map2);
                    String strL8 = l(strB, f28225e, null, map2);
                    String strL9 = l(strB, f28226f, null, map2);
                    String strL10 = l(strB, f28227g, null, map2);
                    if (zStartsWith) {
                        uriD = h0.d(str3, m(strB, pattern, map2));
                    } else {
                        if (!bVar.a()) {
                            throw c1.b(null, "#EXT-X-STREAM-INF must be followed by another line");
                        }
                        uriD = h0.d(str3, n(bVar.b(), map2));
                    }
                    Uri uri2 = uriD;
                    Format.b bVar7 = new Format.b();
                    bVar7.f9439a = Integer.toString(arrayList3.size());
                    bVar7.j = "application/x-mpegURL";
                    bVar7.f9446h = strL4;
                    bVar7.f9444f = iJ2;
                    bVar7.f9445g = iJ;
                    bVar7.f9453p = i12;
                    bVar7.f9454q = i13;
                    bVar7.f9455r = f10;
                    bVar7.f9443e = i24;
                    arrayList3.add(new d.b(uri2, new Format(bVar7), strL7, strL8, strL9, strL10));
                    ArrayList arrayList26 = (ArrayList) map.get(uri2);
                    if (arrayList26 == null) {
                        arrayList26 = new ArrayList();
                        map.put(uri2, arrayList26);
                    }
                    arrayList26.add(new HlsTrackMetadataEntry.VariantInfo(iJ2, iJ, strL7, strL8, strL9, strL10));
                    z10 = zContains;
                    z11 = z14;
                }
                arrayList7 = arrayList11;
                arrayList10 = arrayList25;
                arrayList9 = arrayList9;
                arrayList6 = arrayList6;
                arrayList5 = arrayList5;
                arrayList4 = arrayList4;
                arrayList8 = arrayList8;
            }
            arrayList5 = arrayList5;
            z10 = z12;
            arrayList7 = arrayList11;
            arrayList10 = arrayList25;
            arrayList9 = arrayList9;
            arrayList6 = arrayList6;
            arrayList5 = arrayList5;
            arrayList4 = arrayList4;
            arrayList8 = arrayList8;
        }
    }

    /* JADX WARN: Code duplicated, block: B:224:0x067d  */
    /* JADX WARN: Code duplicated, block: B:226:0x0683  */
    /* JADX WARN: Code duplicated, block: B:227:0x0686  */
    /* JADX WARN: Code duplicated, block: B:263:0x0753 A[PHI: r12
      0x0753: PHI (r12v54 com.google.android.exoplayer2.drm.DrmInitData) = 
      (r12v53 com.google.android.exoplayer2.drm.DrmInitData)
      (r12v53 com.google.android.exoplayer2.drm.DrmInitData)
      (r12v56 com.google.android.exoplayer2.drm.DrmInitData)
     binds: [B:256:0x072d, B:258:0x0733, B:260:0x0748] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:294:0x0807  */
    /* JADX WARN: Code duplicated, block: B:296:0x0822  */
    /* JADX WARN: Code duplicated, block: B:299:0x083c  */
    /* JADX WARN: Code duplicated, block: B:300:0x083f  */
    /* JADX WARN: Multi-variable type inference failed */
    public static e g(d dVar, e eVar, b bVar, String str) throws IOException {
        long j10;
        e.c cVar;
        TreeMap treeMap;
        r rVar;
        String str2;
        DrmInitData drmInitData;
        DrmInitData drmInitDataD;
        long j11;
        long j12;
        DrmInitData drmInitData2;
        DrmInitData drmInitDataD2;
        e.c cVar2;
        DrmInitData drmInitDataD3;
        e.c cVar3;
        long j13;
        long j14;
        long jLongValue;
        dVar = dVar;
        e eVar2 = eVar;
        boolean z10 = dVar.f28219c;
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        HashMap map3 = new HashMap();
        ArrayList arrayList3 = new ArrayList();
        e.C0277e c0277e = new e.C0277e(-9223372036854775807L, false, -9223372036854775807L, -9223372036854775807L, false);
        TreeMap treeMap2 = new TreeMap();
        boolean z11 = z10;
        String strL = "";
        long j15 = -9223372036854775807L;
        long j16 = -9223372036854775807L;
        long j17 = -9223372036854775807L;
        long j18 = 0;
        long j19 = 0;
        long jB = 0;
        long j20 = 0;
        long j21 = 0;
        long j22 = 0;
        long j23 = 0;
        long j24 = 0;
        String str3 = null;
        DrmInitData drmInitData3 = null;
        e.a aVar = null;
        int i10 = 1;
        boolean z12 = false;
        char c10 = 0;
        boolean zH = false;
        e.c cVar4 = null;
        DrmInitData drmInitData4 = null;
        int i11 = 0;
        String strM = null;
        String strL2 = null;
        int i12 = 0;
        boolean z13 = false;
        int i13 = 0;
        long j25 = -1;
        long j26 = -1;
        boolean z14 = false;
        boolean z15 = false;
        while (bVar.a()) {
            String strB = bVar.b();
            if (strB.startsWith("#EXT")) {
                arrayList3.add(strB);
            }
            if (strB.startsWith("#EXT-X-PLAYLIST-TYPE")) {
                String strM2 = m(strB, f28236q, map);
                if ("VOD".equals(strM2)) {
                    i12 = 1;
                } else if ("EVENT".equals(strM2)) {
                    i12 = 2;
                }
            } else if (strB.equals("#EXT-X-I-FRAMES-ONLY")) {
                z14 = true;
            } else {
                if (strB.startsWith("#EXT-X-START")) {
                    arrayList3 = arrayList3;
                    c0277e = c0277e;
                    long j27 = (long) (Double.parseDouble(m(strB, D, Collections.EMPTY_MAP)) * 1000000.0d);
                    zH = h(strB, Z);
                    j15 = j27;
                } else {
                    arrayList3 = arrayList3;
                    c0277e = c0277e;
                    if (strB.startsWith("#EXT-X-SERVER-CONTROL")) {
                        double dI = i(strB, f28237r);
                        long j28 = dI == -9.223372036854776E18d ? -9223372036854775807L : (long) (dI * 1000000.0d);
                        boolean zH2 = h(strB, f28238s);
                        double dI2 = i(strB, u);
                        long j29 = dI2 == -9.223372036854776E18d ? -9223372036854775807L : (long) (dI2 * 1000000.0d);
                        double dI3 = i(strB, f28240v);
                        c0277e = new e.C0277e(j28, zH2, j29, dI3 == -9.223372036854776E18d ? -9223372036854775807L : (long) (dI3 * 1000000.0d), h(strB, f28241w));
                    } else if (strB.startsWith("#EXT-X-PART-INF")) {
                        j17 = (long) (Double.parseDouble(m(strB, f28234o, Collections.EMPTY_MAP)) * 1000000.0d);
                    } else {
                        boolean zStartsWith = strB.startsWith("#EXT-X-MAP");
                        Pattern pattern = F;
                        Pattern pattern2 = L;
                        if (zStartsWith) {
                            String strM3 = m(strB, pattern2, map);
                            DrmInitData drmInitData5 = drmInitData3;
                            String strL3 = l(strB, pattern, null, map);
                            if (strL3 != null) {
                                int i14 = j0.f21513a;
                                String[] strArrSplit = strL3.split("@", -1);
                                j25 = Long.parseLong(strArrSplit[c10]);
                                if (strArrSplit.length > 1) {
                                    j21 = Long.parseLong(strArrSplit[1]);
                                }
                            }
                            long j30 = j25;
                            if (j30 == j26) {
                                j21 = 0;
                            }
                            if (strM != null && strL2 == null) {
                                throw c1.b(null, "The encryption IV attribute must be present when an initialization segment is encrypted with METHOD=AES-128.");
                            }
                            String str4 = strM;
                            e.c cVar5 = new e.c(strM3, j21, j30, str4, strL2);
                            strM = str4;
                            String str5 = strL2;
                            if (j30 != j26) {
                                j21 += j30;
                            }
                            strL2 = str5;
                            drmInitData3 = drmInitData5;
                            cVar4 = cVar5;
                            j25 = j26;
                        } else {
                            drmInitData3 = drmInitData3;
                            strL2 = strL2;
                            String str6 = str3;
                            if (strB.startsWith("#EXT-X-TARGETDURATION")) {
                                j16 = ((long) Integer.parseInt(m(strB, f28232m, Collections.EMPTY_MAP))) * 1000000;
                            } else if (strB.startsWith("#EXT-X-MEDIA-SEQUENCE")) {
                                try {
                                    j10 = Long.parseLong(m(strB, f28242x, Collections.EMPTY_MAP));
                                } catch (c1 e10) {
                                    try {
                                        j10 = Long.parseLong(strB.substring(22).trim());
                                    } catch (NumberFormatException unused) {
                                        throw e10;
                                    }
                                }
                                j20 = j10;
                                j18 = j20;
                                arrayList3 = arrayList3;
                                c0277e = c0277e;
                                strL2 = strL2;
                                str3 = str6;
                            } else if (strB.startsWith("#EXT-X-VERSION")) {
                                i10 = Integer.parseInt(m(strB, f28235p, Collections.EMPTY_MAP));
                            } else {
                                if (strB.startsWith("#EXT-X-DEFINE")) {
                                    String strL4 = l(strB, f28221b0, null, map);
                                    if (strL4 != null) {
                                        String str7 = dVar.f28168l.get(strL4);
                                        if (str7 != null) {
                                            map.put(strL4, str7);
                                        }
                                    } else {
                                        map.put(m(strB, Q, map), m(strB, f28220a0, map));
                                    }
                                } else if (strB.startsWith("#EXTINF")) {
                                    try {
                                        jLongValue = new BigDecimal(m(strB, f28243y, Collections.EMPTY_MAP)).multiply(new BigDecimal(1000000L)).longValue();
                                    } catch (c1 e11) {
                                        try {
                                            jLongValue = new BigDecimal(m(strB, f28244z, Collections.EMPTY_MAP)).multiply(new BigDecimal(1000000L)).longValue();
                                        } catch (Exception unused2) {
                                            throw e11;
                                        }
                                    }
                                    j23 = jLongValue;
                                    strL = l(strB, A, "", map);
                                } else if (strB.startsWith("#EXT-X-SKIP")) {
                                    int i15 = Integer.parseInt(m(strB, f28239t, Collections.EMPTY_MAP));
                                    d7.a.d(eVar2 != null && arrayList.isEmpty());
                                    int i16 = j0.f21513a;
                                    long j31 = eVar2.f28185k;
                                    r rVar2 = eVar2.f28192r;
                                    int i17 = (int) (j18 - j31);
                                    int i18 = i15 + i17;
                                    if (i17 < 0 || i18 > rVar2.size()) {
                                        throw new a();
                                    }
                                    drmInitData3 = drmInitData3;
                                    long j32 = j22;
                                    strL2 = strL2;
                                    while (i17 < i18) {
                                        e.c cVar6 = (e.c) rVar2.get(i17);
                                        if (j18 != eVar2.f28185k) {
                                            int i19 = (eVar2.j - i13) + cVar6.f28205d;
                                            r rVar3 = cVar6.f28201m;
                                            ArrayList arrayList4 = new ArrayList();
                                            long j33 = j32;
                                            int i20 = 0;
                                            while (i20 < rVar3.size()) {
                                                e.a aVar2 = (e.a) rVar3.get(i20);
                                                arrayList4.add(new e.a(aVar2.f28202a, aVar2.f28203b, aVar2.f28204c, i19, j33, aVar2.f28207f, aVar2.f28208g, aVar2.f28209h, aVar2.f28210i, aVar2.j, aVar2.f28211k, aVar2.f28196l, aVar2.f28197m));
                                                j33 += aVar2.f28204c;
                                                i20++;
                                                rVar3 = rVar3;
                                                rVar2 = rVar2;
                                            }
                                            rVar = rVar2;
                                            cVar6 = new e.c(cVar6.f28202a, cVar6.f28203b, cVar6.f28200l, cVar6.f28204c, i19, j32, cVar6.f28207f, cVar6.f28208g, cVar6.f28209h, cVar6.f28210i, cVar6.j, cVar6.f28211k, arrayList4);
                                        } else {
                                            rVar = rVar2;
                                        }
                                        arrayList.add(cVar6);
                                        long j34 = cVar6.f28204c;
                                        String str8 = cVar6.f28209h;
                                        j32 += j34;
                                        long j35 = cVar6.j;
                                        if (j35 != j26) {
                                            j21 = cVar6.f28210i + j35;
                                        }
                                        int i21 = cVar6.f28205d;
                                        e.c cVar7 = cVar6.f28203b;
                                        drmInitData3 = cVar6.f28207f;
                                        String str9 = cVar6.f28208g;
                                        if (str8 == null || !str8.equals(Long.toHexString(j20))) {
                                            strL2 = str8;
                                        }
                                        j20++;
                                        i17++;
                                        i11 = i21;
                                        cVar4 = cVar7;
                                        strM = str9;
                                        i18 = i18;
                                        rVar2 = rVar;
                                        j19 = j32;
                                    }
                                    dVar = dVar;
                                    arrayList3 = arrayList3;
                                    c0277e = c0277e;
                                    str3 = str6;
                                    j22 = j32;
                                } else {
                                    if (strB.startsWith("#EXT-X-KEY")) {
                                        String strM4 = m(strB, I, map);
                                        String strL5 = l(strB, J, "identity", map);
                                        if ("NONE".equals(strM4)) {
                                            treeMap2.clear();
                                            str3 = str6;
                                            drmInitData3 = null;
                                            strM = null;
                                            strL2 = null;
                                        } else {
                                            strL2 = l(strB, M, null, map);
                                            if (!"identity".equals(strL5)) {
                                                String str10 = str6 == null ? ("SAMPLE-AES-CENC".equals(strM4) || "SAMPLE-AES-CTR".equals(strM4)) ? "cenc" : "cbcs" : str6;
                                                ArrayList arrayListE = e(strB, strL5, map);
                                                if (arrayListE.isEmpty()) {
                                                    drmInitData3 = drmInitData3;
                                                } else {
                                                    treeMap2.put(strL5, (DrmInitData.SchemeData) arrayListE.get(0));
                                                    for (int i22 = 1; i22 < arrayListE.size(); i22++) {
                                                        treeMap2.put(strL5 + "_clearkey_" + i22, (DrmInitData.SchemeData) arrayListE.get(i22));
                                                    }
                                                    drmInitData3 = null;
                                                }
                                                strM = null;
                                                str3 = str10;
                                            } else if ("AES-128".equals(strM4)) {
                                                strM = m(strB, pattern2, map);
                                                strL2 = strL2;
                                                drmInitData3 = drmInitData3;
                                                str3 = str6;
                                            } else {
                                                strL2 = strL2;
                                                drmInitData3 = drmInitData3;
                                                str3 = str6;
                                                strM = null;
                                            }
                                        }
                                    } else {
                                        if (strB.startsWith("#EXT-X-BYTERANGE")) {
                                            String strM5 = m(strB, E, map);
                                            int i23 = j0.f21513a;
                                            String[] strArrSplit2 = strM5.split("@", -1);
                                            j25 = Long.parseLong(strArrSplit2[0]);
                                            if (strArrSplit2.length > 1) {
                                                j21 = Long.parseLong(strArrSplit2[1]);
                                            }
                                        } else if (strB.startsWith("#EXT-X-DISCONTINUITY-SEQUENCE")) {
                                            i13 = Integer.parseInt(strB.substring(strB.indexOf(58) + 1));
                                            dVar = dVar;
                                            drmInitData3 = drmInitData3;
                                            arrayList3 = arrayList3;
                                            c0277e = c0277e;
                                            strL2 = strL2;
                                            str3 = str6;
                                            c10 = 0;
                                            z13 = true;
                                        } else if (strB.equals("#EXT-X-DISCONTINUITY")) {
                                            i11++;
                                        } else if (strB.startsWith("#EXT-X-PROGRAM-DATE-TIME")) {
                                            if (jB == 0) {
                                                jB = c5.f.b(j0.H(strB.substring(strB.indexOf(58) + 1))) - j22;
                                            }
                                        } else if (strB.equals("#EXT-X-GAP")) {
                                            dVar = dVar;
                                            drmInitData3 = drmInitData3;
                                            arrayList3 = arrayList3;
                                            c0277e = c0277e;
                                            strL2 = strL2;
                                            str3 = str6;
                                            c10 = 0;
                                            z15 = true;
                                        } else if (strB.equals("#EXT-X-INDEPENDENT-SEGMENTS")) {
                                            dVar = dVar;
                                            drmInitData3 = drmInitData3;
                                            arrayList3 = arrayList3;
                                            c0277e = c0277e;
                                            strL2 = strL2;
                                            str3 = str6;
                                            c10 = 0;
                                            z11 = true;
                                        } else if (strB.equals("#EXT-X-ENDLIST")) {
                                            drmInitData3 = drmInitData3;
                                            strL2 = strL2;
                                            str3 = str6;
                                            z12 = true;
                                        } else if (strB.startsWith("#EXT-X-RENDITION-REPORT")) {
                                            map3.put(Uri.parse(h0.c(str, m(strB, pattern2, map))), new e.b(j(strB, C, j17 != -9223372036854775807L ? (arrayList2.isEmpty() ? ((e.c) w.b(arrayList)).f28201m : arrayList2).size() - 1 : -1), k(strB, B, (j18 + ((long) arrayList.size())) - (arrayList2.isEmpty() ? 1L : 0L))));
                                        } else if (strB.startsWith("#EXT-X-PRELOAD-HINT")) {
                                            if (aVar == null && "PART".equals(m(strB, O, map))) {
                                                DrmInitData drmInitData6 = drmInitData3;
                                                String strM6 = m(strB, pattern2, map);
                                                long j36 = j26;
                                                long jK = k(strB, G, j36);
                                                long jK2 = k(strB, H, j36);
                                                String hexString = strM == null ? null : strL2 != null ? strL2 : Long.toHexString(j20);
                                                if (drmInitData6 != null || treeMap2.isEmpty()) {
                                                    str2 = str6;
                                                } else {
                                                    DrmInitData.SchemeData[] schemeDataArr = (DrmInitData.SchemeData[]) treeMap2.values().toArray(new DrmInitData.SchemeData[0]);
                                                    str2 = str6;
                                                    drmInitData6 = new DrmInitData(str2, true, schemeDataArr);
                                                    if (drmInitData4 == null) {
                                                        drmInitDataD = d(str2, schemeDataArr);
                                                        drmInitData = drmInitData6;
                                                    }
                                                    if (jK != -1 || jK2 != -1) {
                                                        e.c cVar8 = cVar4;
                                                        if (jK != -1) {
                                                            j11 = jK;
                                                        } else {
                                                            j11 = 0;
                                                        }
                                                        long j37 = j19;
                                                        cVar4 = cVar8;
                                                        j19 = j37;
                                                        aVar = new e.a(strM6, cVar8, 0L, i11, j37, drmInitData, strM, hexString, j11, jK2, false, false, true);
                                                    }
                                                    drmInitData4 = drmInitDataD;
                                                    str3 = str2;
                                                    drmInitData3 = drmInitData;
                                                    c10 = 0;
                                                    j26 = -1;
                                                }
                                                drmInitData = drmInitData6;
                                                drmInitDataD = drmInitData4;
                                                if (jK != -1) {
                                                    e.c cVar9 = cVar4;
                                                    if (jK != -1) {
                                                        j11 = jK;
                                                    } else {
                                                        j11 = 0;
                                                    }
                                                    long j38 = j19;
                                                    cVar4 = cVar9;
                                                    j19 = j38;
                                                    aVar = new e.a(strM6, cVar9, 0L, i11, j38, drmInitData, strM, hexString, j11, jK2, false, false, true);
                                                } else {
                                                    e.c cVar10 = cVar4;
                                                    if (jK != -1) {
                                                        j11 = jK;
                                                    } else {
                                                        j11 = 0;
                                                    }
                                                    long j39 = j19;
                                                    cVar4 = cVar10;
                                                    j19 = j39;
                                                    aVar = new e.a(strM6, cVar10, 0L, i11, j39, drmInitData, strM, hexString, j11, jK2, false, false, true);
                                                }
                                                drmInitData4 = drmInitDataD;
                                                str3 = str2;
                                                drmInitData3 = drmInitData;
                                                c10 = 0;
                                                j26 = -1;
                                            }
                                            dVar = dVar;
                                        } else {
                                            drmInitData3 = drmInitData3;
                                            str3 = str6;
                                            if (strB.startsWith("#EXT-X-PART")) {
                                                String hexString2 = strM == null ? null : strL2 != null ? strL2 : Long.toHexString(j20);
                                                String strM7 = m(strB, pattern2, map);
                                                TreeMap treeMap3 = treeMap2;
                                                long j40 = (long) (Double.parseDouble(m(strB, f28233n, Collections.EMPTY_MAP)) * 1000000.0d);
                                                boolean zH3 = h(strB, X) | (z11 && arrayList2.isEmpty());
                                                boolean zH4 = h(strB, Y);
                                                String strL6 = l(strB, pattern, null, map);
                                                if (strL6 != null) {
                                                    int i24 = j0.f21513a;
                                                    String[] strArrSplit3 = strL6.split("@", -1);
                                                    long j41 = Long.parseLong(strArrSplit3[0]);
                                                    if (strArrSplit3.length > 1) {
                                                        j24 = Long.parseLong(strArrSplit3[1]);
                                                    }
                                                    j12 = j41;
                                                } else {
                                                    j12 = -1;
                                                }
                                                long j42 = j12 == -1 ? 0L : j24;
                                                if (drmInitData3 != null || treeMap3.isEmpty()) {
                                                    drmInitData2 = drmInitData3;
                                                    drmInitDataD2 = drmInitData4;
                                                } else {
                                                    DrmInitData.SchemeData[] schemeDataArr2 = (DrmInitData.SchemeData[]) treeMap3.values().toArray(new DrmInitData.SchemeData[0]);
                                                    drmInitData3 = new DrmInitData(str3, true, schemeDataArr2);
                                                    if (drmInitData4 == null) {
                                                        drmInitDataD2 = d(str3, schemeDataArr2);
                                                        drmInitData2 = drmInitData3;
                                                    } else {
                                                        drmInitData2 = drmInitData3;
                                                        drmInitDataD2 = drmInitData4;
                                                    }
                                                }
                                                e.c cVar11 = cVar4;
                                                long j43 = j19;
                                                arrayList2.add(new e.a(strM7, cVar11, j40, i11, j43, drmInitData2, strM, hexString2, j42, j12, zH4, zH3, false));
                                                j19 = j43 + j40;
                                                if (j12 != -1) {
                                                    j42 += j12;
                                                }
                                                j24 = j42;
                                                drmInitData4 = drmInitDataD2;
                                                cVar4 = cVar11;
                                                drmInitData3 = drmInitData2;
                                                treeMap2 = treeMap3;
                                                c10 = 0;
                                                j26 = -1;
                                            } else {
                                                treeMap = treeMap2;
                                                cVar = cVar4;
                                                if (strB.startsWith("#")) {
                                                    j26 = -1;
                                                    eVar2 = eVar;
                                                    str3 = str3;
                                                    cVar4 = cVar;
                                                    strL = strL;
                                                    j19 = j19;
                                                    strM = strM;
                                                    j25 = j25;
                                                    z15 = z15;
                                                    treeMap2 = treeMap;
                                                    c10 = 0;
                                                    dVar = dVar;
                                                } else {
                                                    String hexString3 = strM == null ? null : strL2 != null ? strL2 : Long.toHexString(j20);
                                                    long j44 = j20 + 1;
                                                    String strN = n(strB, map);
                                                    e.c cVar12 = (e.c) map2.get(strN);
                                                    j26 = -1;
                                                    if (j25 == -1) {
                                                        cVar2 = cVar12;
                                                        j21 = 0;
                                                    } else {
                                                        if (z14 && cVar == null && cVar12 == null) {
                                                            cVar12 = new e.c(strN, 0L, j21, null, null);
                                                            map2.put(strN, cVar12);
                                                        }
                                                        cVar2 = cVar12;
                                                    }
                                                    if (drmInitData3 == null && !treeMap.isEmpty()) {
                                                        DrmInitData.SchemeData[] schemeDataArr3 = (DrmInitData.SchemeData[]) treeMap.values().toArray(new DrmInitData.SchemeData[0]);
                                                        drmInitData3 = new DrmInitData(str3, true, schemeDataArr3);
                                                        if (drmInitData4 == null) {
                                                            drmInitDataD3 = d(str3, schemeDataArr3);
                                                        }
                                                        if (cVar != null) {
                                                            cVar3 = cVar;
                                                        } else {
                                                            cVar3 = cVar2;
                                                        }
                                                        int i25 = i11;
                                                        String str11 = strM;
                                                        j13 = j25;
                                                        j14 = j21;
                                                        long j45 = j22;
                                                        long j46 = j23;
                                                        DrmInitData drmInitData7 = drmInitData3;
                                                        i11 = i25;
                                                        arrayList.add(new e.c(strN, cVar3, strL, j46, i25, j45, drmInitData7, str11, hexString3, j14, j13, z15, arrayList2));
                                                        j19 = j45 + j46;
                                                        arrayList2 = new ArrayList();
                                                        if (j25 != -1) {
                                                            j21 = j14 + j13;
                                                        } else {
                                                            j21 = j14;
                                                        }
                                                        drmInitData4 = drmInitDataD3;
                                                        cVar4 = cVar;
                                                        j20 = j44;
                                                        strL = "";
                                                        j22 = j19;
                                                        drmInitData3 = drmInitData7;
                                                        strM = str11;
                                                        j25 = -1;
                                                        j23 = 0;
                                                        treeMap2 = treeMap;
                                                        c10 = 0;
                                                        z15 = false;
                                                    }
                                                    drmInitDataD3 = drmInitData4;
                                                    if (cVar != null) {
                                                        cVar3 = cVar;
                                                    } else {
                                                        cVar3 = cVar2;
                                                    }
                                                    int i26 = i11;
                                                    String str12 = strM;
                                                    j13 = j25;
                                                    j14 = j21;
                                                    long j47 = j22;
                                                    long j48 = j23;
                                                    DrmInitData drmInitData8 = drmInitData3;
                                                    i11 = i26;
                                                    arrayList.add(new e.c(strN, cVar3, strL, j48, i26, j47, drmInitData8, str12, hexString3, j14, j13, z15, arrayList2));
                                                    j19 = j47 + j48;
                                                    arrayList2 = new ArrayList();
                                                    if (j25 != -1) {
                                                        j21 = j14 + j13;
                                                    } else {
                                                        j21 = j14;
                                                    }
                                                    drmInitData4 = drmInitDataD3;
                                                    cVar4 = cVar;
                                                    j20 = j44;
                                                    strL = "";
                                                    j22 = j19;
                                                    drmInitData3 = drmInitData8;
                                                    strM = str12;
                                                    j25 = -1;
                                                    j23 = 0;
                                                    treeMap2 = treeMap;
                                                    c10 = 0;
                                                    z15 = false;
                                                }
                                            }
                                            dVar = dVar;
                                            eVar2 = eVar;
                                        }
                                        drmInitData3 = drmInitData3;
                                        strL2 = strL2;
                                        str3 = str6;
                                    }
                                    c10 = 0;
                                }
                                cVar = cVar4;
                                drmInitData3 = drmInitData3;
                                str3 = str6;
                                treeMap = treeMap2;
                                eVar2 = eVar;
                                str3 = str3;
                                cVar4 = cVar;
                                strL = strL;
                                j19 = j19;
                                strM = strM;
                                j25 = j25;
                                z15 = z15;
                                treeMap2 = treeMap;
                                c10 = 0;
                                dVar = dVar;
                            }
                            arrayList3 = arrayList3;
                            c0277e = c0277e;
                            strL2 = strL2;
                            str3 = str6;
                        }
                    }
                }
                arrayList3 = arrayList3;
                c0277e = c0277e;
            }
        }
        ArrayList arrayList5 = arrayList3;
        e.C0277e c0277e2 = c0277e;
        if (aVar != null) {
            arrayList2.add(aVar);
        }
        return new e(i12, str, arrayList5, j15, zH, jB, z13, i13, j18, i10, j16, j17, z11, z12, jB != 0, drmInitData4, arrayList, arrayList2, c0277e2, map3);
    }

    public static boolean h(String str, Pattern pattern) {
        Matcher matcher = pattern.matcher(str);
        if (matcher.find()) {
            return "YES".equals(matcher.group(1));
        }
        return false;
    }

    public static double i(String str, Pattern pattern) {
        Matcher matcher = pattern.matcher(str);
        if (!matcher.find()) {
            return -9.223372036854776E18d;
        }
        String strGroup = matcher.group(1);
        strGroup.getClass();
        return Double.parseDouble(strGroup);
    }

    public static int j(String str, Pattern pattern, int i10) {
        Matcher matcher = pattern.matcher(str);
        if (!matcher.find()) {
            return i10;
        }
        String strGroup = matcher.group(1);
        strGroup.getClass();
        return Integer.parseInt(strGroup);
    }

    public static long k(String str, Pattern pattern, long j10) {
        Matcher matcher = pattern.matcher(str);
        if (!matcher.find()) {
            return j10;
        }
        String strGroup = matcher.group(1);
        strGroup.getClass();
        return Long.parseLong(strGroup);
    }

    public static String l(String str, Pattern pattern, String str2, Map<String, String> map) {
        Matcher matcher = pattern.matcher(str);
        if (matcher.find()) {
            str2 = matcher.group(1);
            str2.getClass();
        }
        return (map.isEmpty() || str2 == null) ? str2 : n(str2, map);
    }

    public static String m(String str, Pattern pattern, Map<String, String> map) throws c1 {
        String strL = l(str, pattern, null, map);
        if (strL != null) {
            return strL;
        }
        throw c1.b(null, "Couldn't match " + pattern.pattern() + " in " + str);
    }

    public static String n(String str, Map<String, String> map) {
        Matcher matcher = f28223c0.matcher(str);
        StringBuffer stringBuffer = new StringBuffer();
        while (matcher.find()) {
            String strGroup = matcher.group(1);
            if (map.containsKey(strGroup)) {
                matcher.appendReplacement(stringBuffer, Matcher.quoteReplacement(map.get(strGroup)));
            }
        }
        matcher.appendTail(stringBuffer);
        return stringBuffer.toString();
    }

    /* JADX WARN: Code duplicated, block: B:18:0x003f A[Catch: all -> 0x0082, TryCatch #0 {all -> 0x0082, blocks: (B:3:0x000f, B:5:0x0019, B:7:0x0021, B:10:0x002a, B:35:0x006e, B:37:0x007b, B:38:0x0081, B:41:0x0085, B:42:0x008b, B:12:0x0030, B:14:0x0036, B:18:0x003f, B:21:0x0048, B:24:0x0055, B:26:0x005b, B:30:0x0062, B:31:0x0067, B:43:0x008c, B:45:0x0092, B:48:0x009d, B:50:0x00a5, B:53:0x00b9, B:55:0x00c1, B:57:0x00c9, B:59:0x00d1, B:61:0x00d9, B:63:0x00e1, B:65:0x00e9, B:67:0x00f1, B:70:0x00fa, B:71:0x00fe), top: B:78:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0048 A[Catch: all -> 0x0082, LOOP:1: B:16:0x003c->B:21:0x0048, LOOP_END, TryCatch #0 {all -> 0x0082, blocks: (B:3:0x000f, B:5:0x0019, B:7:0x0021, B:10:0x002a, B:35:0x006e, B:37:0x007b, B:38:0x0081, B:41:0x0085, B:42:0x008b, B:12:0x0030, B:14:0x0036, B:18:0x003f, B:21:0x0048, B:24:0x0055, B:26:0x005b, B:30:0x0062, B:31:0x0067, B:43:0x008c, B:45:0x0092, B:48:0x009d, B:50:0x00a5, B:53:0x00b9, B:55:0x00c1, B:57:0x00c9, B:59:0x00d1, B:61:0x00d9, B:63:0x00e1, B:65:0x00e9, B:67:0x00f1, B:70:0x00fa, B:71:0x00fe), top: B:78:0x000f }] */
    /* JADX WARN: Code duplicated, block: B:82:0x004f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x0047 A[SYNTHETIC] */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:23:0x0053
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeEndlessLoop(LoopRegionMaker.java:605)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:82)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:111)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    @Override // c7.z.a
    public final java.lang.Object a(android.net.Uri r8, c7.k r9) throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 310
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: m6.g.a(android.net.Uri, c7.k):java.lang.Object");
    }
}
