package vh;

import java.nio.charset.Charset;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes4.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f35924a = new cc.n(new ah.w(21));

    public static byte[] a(String str, byte[] bArr) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(5338644348928L, strArr);
        ah.a.f(5360119185408L, strArr);
        try {
            String strB = b(str);
            Charset charset = xc.a.f36811b;
            byte[] bytes = strB.getBytes(charset);
            ah.a.f(5519032975360L, strArr);
            SecretKeySpec secretKeySpec = new SecretKeySpec(bytes, ah.a.f(5579162517504L, strArr));
            byte[] bytes2 = strB.getBytes(charset);
            ah.a.f(5596342386688L, strArr);
            IvParameterSpec ivParameterSpec = new IvParameterSpec(bytes2);
            Cipher cipher = Cipher.getInstance((String) f35924a.getValue());
            cipher.init(2, secretKeySpec, ivParameterSpec);
            return cipher.doFinal(bArr);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return null;
        }
    }

    public static String b(String str) {
        if (str.length() == 16) {
            return str;
        }
        return str.length() > 16 ? xc.o.r0(16, str) : xc.o.r0(16, xc.l.s(16, str));
    }
}
