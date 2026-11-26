package hh;

import android.util.Base64;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.io.File;
import java.io.FileOutputStream;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class g {
    public static String a(String str) {
        if (str == null || xc.n.J(str) || !xc.l.w(str, "data:image/", false)) {
            return str;
        }
        try {
            List listX = xc.n.X(str, new String[]{","}, 2, 2);
            if (listX.size() == 2) {
                String str2 = (String) listX.get(0);
                String str3 = (String) listX.get(1);
                String lowerCase = xc.n.i0(xc.n.d0(str2, "data:image/"), com.huawei.openalliance.ad.constant.w.aG).toLowerCase(Locale.ROOT);
                if (lowerCase.equals("jpeg")) {
                    lowerCase = "jpg";
                } else if (lowerCase.equals("svg+xml")) {
                    lowerCase = "svg";
                }
                byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str3.getBytes(xc.a.f36811b));
                StringBuilder sb2 = new StringBuilder();
                sb2.append((CharSequence) "");
                int i10 = 0;
                for (byte b10 : bArrDigest) {
                    i10++;
                    if (i10 > 1) {
                        sb2.append((CharSequence) "");
                    }
                    sb2.append((CharSequence) String.format("%02x", Arrays.copyOf(new Object[]{Byte.valueOf(b10)}, 1)));
                }
                sb2.append((CharSequence) "");
                String str4 = sb2.toString() + "." + lowerCase;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), "imgepg");
                if (!file.exists()) {
                    file.mkdirs();
                }
                File file2 = new File(file, str4);
                if (file2.exists() && file2.length() > 0) {
                    cc.n nVar = ag.g0.f588c;
                    return et.f14873c + file2.getAbsolutePath();
                }
                try {
                    byte[] bArrDecode = Base64.decode(str3, 0);
                    if (bArrDecode.length == 0) {
                        cc.n nVar2 = ag.g0.f588c;
                        return null;
                    }
                    FileOutputStream fileOutputStream = new FileOutputStream(file2);
                    try {
                        fileOutputStream.write(bArrDecode);
                        cc.r rVar = cc.r.f5602a;
                        fileOutputStream.close();
                        cc.n nVar3 = ag.g0.f588c;
                        return et.f14873c + file2.getAbsolutePath();
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(fileOutputStream, th2);
                            throw th3;
                        }
                    }
                } catch (Exception unused) {
                    cc.n nVar4 = ag.g0.f588c;
                }
            }
            return null;
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return null;
        }
    }
}
