package pg;

import android.net.Uri;
import android.util.Base64;
import androidx.mediarouter.media.x;
import c7.c0;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class i implements c7.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.i f31027a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31028b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f31029c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f31030d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c7.l f31031e;

    public i(c7.i iVar, String str) {
        this.f31027a = iVar;
        this.f31028b = str;
    }

    @Override // c7.i
    public final Map<String, List<String>> c() {
        return this.f31029c != null ? dc.v.f21756a : this.f31027a.c();
    }

    @Override // c7.i
    public final void close() throws IOException {
        this.f31029c = null;
        this.f31030d = 0;
        this.f31031e = null;
        this.f31027a.close();
    }

    public final String g(String str) {
        if (xc.n.y(str, "KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\"", false) || xc.n.y(str, "METHOD=AES-128", false) || !xc.n.y(str, "#EXTM3U", false)) {
            return str;
        }
        try {
            String strT = xc.l.t(this.f31028b, aw.ky, "", false);
            b5.i.a(2, 2);
            int length = strT.length();
            boolean z10 = true;
            ArrayList arrayList = new ArrayList((length / 2) + (length % 2 == 0 ? 0 : 1));
            int i10 = 0;
            while (i10 >= 0 && i10 < length) {
                int i11 = i10 + 2;
                arrayList.add(strT.subSequence(i10, (i11 < 0 || i11 > length) ? length : i11).toString());
                i10 = i11;
            }
            ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
            int size = arrayList.size();
            int i12 = 0;
            while (i12 < size) {
                Object obj = arrayList.get(i12);
                i12++;
                a4.c.e(16);
                arrayList2.add(Byte.valueOf((byte) Integer.parseInt((String) obj, 16)));
            }
            byte[] bArrU0 = dc.s.u0(arrayList2);
            if (bArrU0.length != 16) {
                return str;
            }
            String strEncodeToString = Base64.encodeToString(bArrU0, 10);
            if (!xc.n.y(str, "#EXT-X-STREAM-INF", false) && (!xc.n.y(str, "#EXT-X-MEDIA", false) || xc.n.y(str, "#EXTINF", false))) {
                z10 = false;
            }
            String strU = xc.l.u(str, "#EXTM3U", "#EXTM3U" + x.d("\n#", z10 ? "EXT-X-SESSION-KEY" : "EXT-X-KEY", ":METHOD=SAMPLE-AES,KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\",URI=\"data:text/plain;base64,", strEncodeToString, "\"\n"), false);
            if (z10 || !xc.n.y(strU, "#EXT-X-DISCONTINUITY", false)) {
                return strU;
            }
            return new xc.g("#EXT-X-DISCONTINUITY(\r?\n)").b(strU, new ch.g(a0.a.b("#EXT-X-KEY:METHOD=SAMPLE-AES,KEYFORMAT=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\",URI=\"data:text/plain;base64,", strEncodeToString, "\""), 6));
        } catch (Exception unused) {
            return str;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        if (this.f31029c != null) {
            c7.l lVar = this.f31031e;
            Uri uri = lVar != null ? lVar.f5414a : null;
            if (uri != null) {
                return uri;
            }
        }
        return this.f31027a.getUri();
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        this.f31027a.h(c0Var);
    }

    @Override // c7.i
    public final long m(c7.l lVar) throws IOException {
        this.f31031e = lVar;
        String path = lVar.f5414a.getPath();
        if (path == null) {
            path = "";
        }
        boolean z10 = true;
        boolean zQ = xc.l.q(path, ".m3u8", true);
        boolean z11 = lVar.f5418e == 0 && lVar.f5419f == -1;
        c7.i iVar = this.f31027a;
        if (!zQ || !z11) {
            this.f31029c = null;
            return iVar.m(lVar);
        }
        long jM = iVar.m(lVar);
        if (jM != -1 && jM > 15728640) {
            return jM;
        }
        try {
            byte[] bArr = new byte[8192];
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            int i10 = 0;
            while (true) {
                int i11 = iVar.read(bArr, 0, 8192);
                if (i11 == -1) {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    if (z10) {
                        Charset charset = xc.a.f36811b;
                        byteArray = g(new String(byteArray, charset)).getBytes(charset);
                    }
                    this.f31029c = byteArray;
                    this.f31030d = 0;
                    long length = byteArray.length;
                    iVar.close();
                    return length;
                }
                i10 += i11;
                if (i10 > 15728640) {
                    throw new IOException("Manifest exceeds maximum size: 15728640 bytes");
                }
                byteArrayOutputStream.write(bArr, 0, i11);
                if (i10 > 8388608) {
                    z10 = false;
                }
            }
        } catch (Throwable th2) {
            iVar.close();
            throw th2;
        }
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        byte[] bArr2 = this.f31029c;
        if (bArr2 == null) {
            return this.f31027a.read(bArr, i10, i11);
        }
        int i12 = this.f31030d;
        if (i12 >= bArr2.length) {
            return -1;
        }
        int iMin = Math.min(i11, bArr2.length - i12);
        System.arraycopy(bArr2, this.f31030d, bArr, i10, iMin);
        this.f31030d += iMin;
        return iMin;
    }
}
