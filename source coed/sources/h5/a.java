package h5;

import android.util.Base64;
import androidx.appcompat.app.q;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.concurrent.atomic.AtomicReference;
import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final AtomicReference<byte[]> f23831b = new AtomicReference<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f23832a;

    /* JADX INFO: renamed from: h5.a$a, reason: collision with other inner class name */
    public static final class C0239a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte[] f23833a;

        public C0239a(byte[] bArr) {
            this.f23833a = bArr;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof C0239a)) {
                return false;
            }
            return Arrays.equals(this.f23833a, ((C0239a) obj).f23833a);
        }

        public final int hashCode() {
            return Arrays.hashCode(this.f23833a);
        }
    }

    public a(byte[] bArr) {
        HashMap map = new HashMap();
        try {
            JSONArray jSONArray = new JSONObject(new String(bArr, StandardCharsets.UTF_8)).getJSONArray("keys");
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i10);
                map.put(new C0239a(Base64.decode(d(jSONObject.getString("kid")), 2)), Base64.decode(d(jSONObject.getString("k")), 2));
            }
            this.f23832a = map;
        } catch (JSONException e10) {
            throw new IllegalArgumentException("Failed to parse ClearKey JWK response", e10);
        }
    }

    public static String a(byte[] bArr) {
        if (bArr == null) {
            return "null";
        }
        StringBuilder sb2 = new StringBuilder(bArr.length * 2);
        for (byte b10 : bArr) {
            sb2.append(String.format("%02x", Integer.valueOf(b10 & 255)));
        }
        return sb2.toString();
    }

    public static void c(ByteBuffer byteBuffer, int i10, int i11, SecretKeySpec secretKeySpec, IvParameterSpec ivParameterSpec, int i12, int i13, boolean z10) throws GeneralSecurityException {
        int i14 = i11 / 16;
        if (i14 == 0) {
            return;
        }
        int i15 = z10 ? i12 + i13 : 0;
        Cipher cipher = Cipher.getInstance("AES/CBC/NoPadding");
        int i16 = 2;
        if (!z10) {
            int i17 = i14 * 16;
            byte[] bArr = new byte[i17];
            byteBuffer.position(i10);
            byteBuffer.get(bArr, 0, i17);
            cipher.init(2, secretKeySpec, ivParameterSpec);
            cipher.doFinal(bArr, 0, i17, bArr, 0);
            byteBuffer.position(i10);
            byteBuffer.put(bArr, 0, i17);
            return;
        }
        byte[] bArr2 = new byte[i12 * 16];
        int iMin = 0;
        while (iMin < i14) {
            int i18 = iMin % i15;
            if (i18 < i12) {
                int iMin2 = Math.min(i12 - i18, i14 - iMin);
                int i19 = iMin2 * 16;
                int i20 = (iMin * 16) + i10;
                byteBuffer.position(i20);
                byteBuffer.get(bArr2, 0, i19);
                cipher.init(i16, secretKeySpec, ivParameterSpec);
                cipher.doFinal(bArr2, 0, i19, bArr2, 0);
                byteBuffer.position(i20);
                byteBuffer.put(bArr2, 0, i19);
                iMin += iMin2;
            } else {
                iMin = Math.min(i15 - i18, i14 - iMin) + iMin;
            }
            i16 = 2;
        }
    }

    public static String d(String str) {
        String strReplace = str.replace('-', '+').replace('_', '/');
        int length = (4 - (strReplace.length() % 4)) % 4;
        if (length <= 0 || length > 2) {
            return strReplace;
        }
        StringBuilder sbD = q.d(strReplace);
        sbD.append("==".substring(0, length));
        return sbD.toString();
    }

    public final void b(ByteBuffer byteBuffer, f5.c cVar) throws b {
        byte[] bArr = cVar.f22701b;
        byte[] bArr2 = null;
        HashMap map = this.f23832a;
        if (bArr != null) {
            byte[] bArr3 = (byte[]) map.get(new C0239a(bArr));
            if (bArr3 != null) {
                bArr2 = bArr3;
            } else if (map.size() == 1) {
                bArr2 = (byte[]) map.values().iterator().next();
            }
        }
        if (bArr2 == null) {
            StringBuilder sb2 = new StringBuilder("ClearKey cbcs: no key found for KID ");
            sb2.append(a(cVar.f22701b));
            sb2.append(" (have ");
            sb2.append(map.size());
            sb2.append(" key(s): ");
            StringBuilder sb3 = new StringBuilder();
            for (C0239a c0239a : map.keySet()) {
                if (sb3.length() > 0) {
                    sb3.append(", ");
                }
                sb3.append(a(c0239a.f23833a));
            }
            sb2.append(sb3.toString());
            sb2.append(")");
            throw new b(sb2.toString());
        }
        byte[] bArr4 = cVar.f22700a;
        if (bArr4 == null) {
            throw new b("ClearKey cbcs: missing IV");
        }
        if (bArr4.length < 16) {
            byte[] bArr5 = new byte[16];
            System.arraycopy(bArr4, 0, bArr5, 0, bArr4.length);
            bArr4 = bArr5;
        }
        int i10 = cVar.f22705f;
        int i11 = cVar.f22706g;
        boolean z10 = i10 > 0 || i11 > 0;
        int iPosition = byteBuffer.position();
        try {
            SecretKeySpec secretKeySpec = new SecretKeySpec(bArr2, "AES");
            IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr4);
            for (int i12 = 0; i12 < cVar.f22704e; i12++) {
                int[] iArr = cVar.f22702c;
                int i13 = iArr != null ? iArr[i12] : 0;
                int[] iArr2 = cVar.f22703d;
                int i14 = iArr2 != null ? iArr2[i12] : 0;
                int i15 = iPosition + i13;
                if (i14 > 0) {
                    c(byteBuffer, i15, i14, secretKeySpec, ivParameterSpec, i10, i11, z10);
                    i15 += i14;
                }
                iPosition = i15;
            }
        } catch (GeneralSecurityException e10) {
            throw new b("ClearKey cbcs decryption failed: " + e10.getMessage());
        }
    }
}
