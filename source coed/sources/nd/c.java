package nd;

import androidx.lifecycle.s;
import cc.r;
import com.huawei.openalliance.ad.constant.w;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import kd.j;
import kotlin.jvm.internal.l;
import xc.k;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final nd.b f28984a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f28985b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f28986c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f28987d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f28983f = new a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final byte[] f28982e = "\r\n".getBytes(xc.a.f36811b);

    public static final class a {
        public static void a(InputStream inputStream, ByteArrayOutputStream byteArrayOutputStream, int i10) throws IOException {
            byte[] bArr = new byte[1500];
            int i11 = i10;
            while (i11 > 0) {
                int i12 = inputStream.read(bArr, 0, i11 > 1500 ? 1500 : i11);
                if (i12 < 0) {
                    throw new IOException("can't read from InputStream: " + (i10 - i11) + " / " + i10);
                }
                byteArrayOutputStream.write(bArr, 0, i12);
                i11 -= i12;
            }
        }

        public static String b(InputStream inputStream) throws IOException {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.max(inputStream.available(), 1500));
            while (true) {
                int i10 = inputStream.read();
                if (i10 < 0) {
                    if (byteArrayOutputStream.size() != 0) {
                        break;
                    }
                    throw new IOException("can't read from InputStream");
                }
                if (i10 == 10) {
                    break;
                }
                if (i10 != 13) {
                    byteArrayOutputStream.write(i10);
                }
            }
            return byteArrayOutputStream.toString(xc.a.f36811b.name());
        }
    }

    public interface b {
        boolean a();

        String b();

        void c(String str);

        String getVersion();
    }

    public c(b bVar, c cVar) {
        this.f28987d = bVar;
        if (cVar == null) {
            this.f28984a = new nd.b();
            return;
        }
        this.f28984a = new nd.b(cVar.f28984a);
        this.f28985b = cVar.f28985b;
        byte[] bArr = cVar.f28986c;
        this.f28986c = bArr != null ? Arrays.copyOf(bArr, bArr.length) : null;
    }

    @Override // kd.j
    public final void a(OutputStream outputStream) throws IOException {
        byte[] bytes;
        byte[] bArr;
        try {
            bytes = d().toString().getBytes(xc.a.f36811b);
        } catch (UnsupportedEncodingException unused) {
            s.x();
            bytes = new byte[0];
        }
        outputStream.write(bytes);
        byte[] bArr2 = this.f28986c;
        if (bArr2 != null) {
            String strA = this.f28984a.a("Transfer-Encoding");
            if (strA != null ? n.y(strA, "chunked", true) : false) {
                int i10 = 0;
                while (true) {
                    int length = bArr2.length;
                    bArr = f28982e;
                    if (i10 >= length) {
                        break;
                    }
                    int iMin = Math.min(1024, bArr2.length - i10);
                    outputStream.write(Integer.toHexString(iMin).getBytes(xc.a.f36811b));
                    outputStream.write(bArr);
                    outputStream.write(bArr2, i10, iMin);
                    outputStream.write(bArr);
                    i10 += iMin;
                }
                outputStream.write(Integer.toHexString(0).getBytes(xc.a.f36811b));
                outputStream.write(bArr);
                outputStream.write(bArr);
            } else {
                outputStream.write(bArr2);
            }
        }
        outputStream.flush();
    }

    @Override // kd.j
    public final String b(String str) {
        return this.f28984a.a(str);
    }

    public final String c() {
        String str;
        String str2 = this.f28985b;
        if (str2 != null) {
            return str2;
        }
        byte[] bArr = this.f28986c;
        if (bArr == null) {
            return null;
        }
        if (bArr.length == 0) {
            str = "";
        } else {
            try {
                str = new String(bArr, xc.a.f36811b);
            } catch (Exception unused) {
                s.x();
                str = null;
            }
        }
        if (str == null) {
            return null;
        }
        this.f28985b = str;
        return str;
    }

    public final StringBuilder d() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f28987d.b());
        sb2.append("\r\n");
        for (nd.b.C0289b c0289b : this.f28984a.f28979a.values()) {
            sb2.append(c0289b.f28980a);
            sb2.append(": ");
            sb2.append(c0289b.f28981b);
            sb2.append("\r\n");
        }
        sb2.append("\r\n");
        return sb2;
    }

    public final boolean e() {
        boolean zA = l.a(this.f28987d.getVersion(), "HTTP/1.0");
        nd.b bVar = this.f28984a;
        if (!zA) {
            String strA = bVar.a("Connection");
            return !(strA != null ? n.y(strA, "close", true) : false);
        }
        String strA2 = bVar.a("Connection");
        if (strA2 != null) {
            return n.y(strA2, "keep-alive", true);
        }
        return false;
    }

    public final void f(InputStream inputStream) throws IOException {
        byte[] byteArray;
        Integer numN;
        b bVar = this.f28987d;
        f28983f.getClass();
        String strB = a.b(inputStream);
        if (strB.length() == 0) {
            throw new IOException("Illegal start line:".concat(strB));
        }
        try {
            bVar.c(strB);
            while (true) {
                String strB2 = a.b(inputStream);
                if (strB2.length() == 0) {
                    nd.b bVar2 = this.f28984a;
                    String strA = bVar2.a("Transfer-Encoding");
                    if (!(strA != null ? n.y(strA, "chunked", true) : false)) {
                        String strA2 = bVar2.a(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h);
                        int iIntValue = (strA2 == null || (numN = k.n(10, strA2)) == null) ? -1 : numN.intValue();
                        if (iIntValue < 0 && !e() && bVar.a()) {
                            byteArray = s.n(inputStream);
                        } else if (iIntValue <= 0) {
                            byteArray = new byte[0];
                        } else {
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.max(inputStream.available(), 1500));
                            a.a(inputStream, byteArrayOutputStream, iIntValue);
                            byteArray = byteArrayOutputStream.toByteArray();
                        }
                        this.f28986c = byteArray;
                        return;
                    }
                    ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream(Math.max(inputStream.available(), 1500));
                    while (true) {
                        String strB3 = a.b(inputStream);
                        if (strB3.length() == 0) {
                            throw new IOException("Can not read chunk size!");
                        }
                        String str = (String) n.X(strB3, new String[]{w.aG}, 2, 2).get(0);
                        Integer numN2 = k.n(16, str);
                        if (numN2 == null) {
                            throw new IOException("Chunk format error! ".concat(str));
                        }
                        int iIntValue2 = numN2.intValue();
                        if (iIntValue2 == 0) {
                            a.b(inputStream);
                            r rVar = r.f5602a;
                            this.f28986c = byteArrayOutputStream2.toByteArray();
                            return;
                        }
                        a.a(inputStream, byteArrayOutputStream2, iIntValue2);
                        a.b(inputStream);
                    }
                } else {
                    List listX = n.X(strB2, new String[]{":"}, 2, 2);
                    if (listX.size() >= 2) {
                        String str2 = (String) listX.get(0);
                        if (str2 == null) {
                            throw new NullPointerException("null cannot be cast to non-null type kotlin.CharSequence");
                        }
                        String string = n.l0(str2).toString();
                        String str3 = (String) listX.get(1);
                        if (str3 == null) {
                            throw new NullPointerException("null cannot be cast to non-null type kotlin.CharSequence");
                        }
                        setHeader(string, n.l0(str3).toString());
                    }
                }
            }
        } catch (IllegalArgumentException unused) {
            throw new IOException("Illegal start line:".concat(strB));
        }
    }

    @Override // kd.j
    public final void setHeader(String str, String str2) {
        nd.b bVar = this.f28984a;
        bVar.getClass();
        String strA = nd.b.a.a(str);
        LinkedHashMap linkedHashMap = bVar.f28979a;
        nd.b.C0289b c0289b = (nd.b.C0289b) linkedHashMap.get(strA);
        if (c0289b == null) {
            linkedHashMap.put(strA, new nd.b.C0289b(str, str2));
        } else {
            if (!nd.b.a.a(c0289b.f28980a).equals(nd.b.a.a(str))) {
                throw new IllegalArgumentException("Failed requirement.");
            }
            c0289b.f28980a = str;
            c0289b.f28981b = str2;
        }
    }

    public final String toString() {
        String str = this.f28985b;
        StringBuilder sbD = d();
        if (str != null && str.length() != 0) {
            sbD.append(str);
        }
        return sbD.toString();
    }
}
