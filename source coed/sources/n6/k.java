package n6;

import android.net.Uri;
import c5.c1;
import com.huawei.hms.framework.common.ContainerUtils;
import com.huawei.openalliance.ad.constant.w;
import d7.h0;
import d7.j0;
import q9.l0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28879a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28880b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Uri f28881c;

    public k(long j, int i10, Uri uri) {
        this.f28879a = j;
        this.f28880b = i10;
        this.f28881c = uri;
    }

    public static l0 a(Uri uri, String str) throws c1 {
        r.a aVar = new r.a();
        int i10 = j0.f21513a;
        int i11 = -1;
        String[] strArrSplit = str.split(",", -1);
        int length = strArrSplit.length;
        int i12 = 0;
        while (i12 < length) {
            String str2 = strArrSplit[i12];
            String[] strArrSplit2 = str2.split(w.aG, i11);
            int length2 = strArrSplit2.length;
            int i13 = i12;
            long j = -9223372036854775807L;
            int i14 = 0;
            Uri uriB = null;
            int i15 = -1;
            while (true) {
                if (i14 >= length2) {
                    String[] strArr = strArrSplit;
                    if (uriB != null && uriB.getScheme() != null) {
                        i11 = -1;
                        if (i15 != -1 || j != -9223372036854775807L) {
                            aVar.b(new k(j, i15, uriB));
                            i12 = i13 + 1;
                            strArrSplit = strArr;
                        }
                    }
                    throw c1.b(null, str2);
                }
                String str3 = strArrSplit2[i14];
                try {
                    String[] strArrSplit3 = str3.split(ContainerUtils.KEY_VALUE_DELIMITER, 2);
                    String str4 = strArrSplit3[0];
                    String str5 = strArrSplit3[1];
                    int iHashCode = str4.hashCode();
                    String[] strArr2 = strArrSplit;
                    if (iHashCode != 113759) {
                        if (iHashCode != 116079) {
                            if (iHashCode != 1524180539 || !str4.equals("rtptime")) {
                                throw c1.b(null, str4);
                            }
                            j = Long.parseLong(str5);
                            i14++;
                            strArrSplit = strArr2;
                        } else {
                            if (!str4.equals("url")) {
                                throw c1.b(null, str4);
                            }
                            uriB = b(uri, str5);
                            i14++;
                            strArrSplit = strArr2;
                        }
                    } else {
                        if (!str4.equals("seq")) {
                            throw c1.b(null, str4);
                        }
                        i15 = Integer.parseInt(str5);
                        i14++;
                        strArrSplit = strArr2;
                    }
                } catch (Exception e10) {
                    throw c1.b(e10, str3);
                }
            }
        }
        return aVar.c();
    }

    public static Uri b(Uri uri, String str) {
        String scheme = uri.getScheme();
        scheme.getClass();
        d7.a.b(scheme.equals("rtsp"));
        Uri uri2 = Uri.parse(str);
        if (uri2.isAbsolute()) {
            return uri2;
        }
        Uri uri3 = Uri.parse("rtsp://" + str);
        String string = uri.toString();
        String host = uri3.getHost();
        host.getClass();
        if (host.equals(uri.getHost())) {
            return uri3;
        }
        return string.endsWith("/") ? h0.d(string, str) : h0.d(string.concat("/"), str);
    }
}
