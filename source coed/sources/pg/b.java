package pg;

import ah.k4;
import android.net.Uri;
import hh.e0;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;

/* JADX INFO: loaded from: classes4.dex */
public final class b extends k6.d {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final xc.g f30995g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final xc.g f30996h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final xc.g f30997i;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f30998f;

    static {
        xa.k.a(107700599914496L);
        xa.k.a(107898168410112L);
        xa.k.a(108095736905728L);
        String[] strArr = xa.k.f36809a;
        f30995g = new xc.g(ah.a.f(108293305401344L, strArr));
        f30996h = new xc.g(ah.a.f(108606838013952L, strArr), 0);
        f30997i = new xc.g(ah.a.f(109418586832896L, strArr), 0);
    }

    public b(String str) {
        this.f30998f = str;
    }

    @Override // k6.d, c7.z.a
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final k6.c a(Uri uri, InputStream inputStream) throws IOException {
        String[] strArr = xa.k.f36809a;
        ah.a.f(106386339921920L, strArr);
        ah.a.f(106403519791104L, strArr);
        String str = this.f30998f;
        if (str == null) {
            k6.c cVarA = super.a(uri, inputStream);
            ah.a.f(106455059398656L, strArr);
            return cVarA;
        }
        InputStreamReader inputStreamReader = new InputStreamReader(inputStream);
        try {
            BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
            try {
                char[] cArr = new char[8192];
                StringBuilder sb2 = new StringBuilder();
                int i10 = 0;
                while (true) {
                    int i11 = bufferedReader.read(cArr);
                    if (i11 == -1) {
                        String string = sb2.toString();
                        ah.a.f(107511621353472L, strArr);
                        if (!xc.n.y(string, ah.a.f(106502304038912L, strArr), false) || !xc.n.y(string, ah.a.f(106553843646464L, strArr), false)) {
                            string = f30995g.b(string, new k4(this, 8));
                        }
                        if (!xc.n.y(string, ah.a.f(106613973188608L, strArr), true)) {
                            String str2 = "<ContentProtection schemeIdUri=\"urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e\" cenc:default_KID=\"" + str + "\"/>";
                            string = (xc.n.y(string, ah.a.f(106811541684224L, strArr), true) || xc.n.y(string, ah.a.f(107009110179840L, strArr), true)) ? f30996h.b(string, new jh.e(str2, 3)) : f30997i.b(string, new e0(str2, 2));
                        }
                        byte[] bytes = string.getBytes(xc.a.f36811b);
                        ah.a.f(107206678675456L, strArr);
                        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bytes);
                        try {
                            k6.c cVarA2 = super.a(uri, byteArrayInputStream);
                            ah.a.f(107266808217600L, strArr);
                            byteArrayInputStream.close();
                            bufferedReader.close();
                            inputStreamReader.close();
                            return cVarA2;
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(byteArrayInputStream, th2);
                                throw th3;
                            }
                        }
                    }
                    i10 += i11;
                    if (i10 > 10485760) {
                        throw new IOException(ah.a.f(107314052857856L, strArr));
                    }
                    sb2.append(cArr, 0, i11);
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        jd.a.c(inputStreamReader, th);
                        throw th4;
                    }
                }
            } catch (Throwable th5) {
                try {
                    throw th5;
                } catch (Throwable th6) {
                    jd.a.c(bufferedReader, th5);
                    throw th6;
                }
            }
        } catch (Throwable th7) {
            throw th7;
        }
    }
}
