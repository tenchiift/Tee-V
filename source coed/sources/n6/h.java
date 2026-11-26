package n6;

import android.net.Uri;
import android.util.Base64;
import com.google.android.exoplayer2.Format;
import com.huawei.hms.framework.common.ContainerUtils;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import java.util.Arrays;
import q9.l0;
import q9.m0;
import q9.p;
import q9.r;
import q9.t;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f28870a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f28871b;

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:7:0x0034  */
    public h(a aVar, Uri uri) {
        String str;
        int i10;
        char c10;
        t<String, String> tVar;
        m0 m0VarR;
        t<String, String> tVar2 = aVar.f28821i;
        d7.a.b(tVar2.containsKey("control"));
        Format.b bVar = new Format.b();
        int i11 = aVar.f28817e;
        a.b bVar2 = aVar.j;
        if (i11 > 0) {
            bVar.f9444f = i11;
        }
        int i12 = bVar2.f28831a;
        String str2 = bVar2.f28832b;
        String strV = cd.f.v(str2);
        strV.getClass();
        int i13 = 2;
        int i14 = 0;
        switch (strV) {
            case "MPEG4-GENERIC":
                str = "audio/mp4a-latm";
                break;
            case "AC3":
                str = "audio/ac3";
                break;
            case "H264":
                str = MimeTypes.VIDEO_H264;
                break;
            default:
                throw new IllegalArgumentException(str2);
        }
        bVar.f9448k = str;
        int i15 = bVar2.f28833c;
        if (MimeTypes.BASE_TYPE_AUDIO.equals(aVar.f28813a)) {
            i10 = bVar2.f28834d;
            i10 = i10 == -1 ? str.equals("audio/ac3") ? 6 : 1 : i10;
            bVar.f9461y = i15;
            bVar.f9460x = i10;
        } else {
            i10 = -1;
        }
        String str3 = tVar2.get("fmtp");
        if (str3 == null) {
            m0VarR = m0.f31547g;
            tVar = tVar2;
            c10 = 0;
        } else {
            int i16 = j0.f21513a;
            String[] strArrSplit = str3.split(" ", 2);
            d7.a.a(str3, strArrSplit.length == 2);
            String[] strArrSplit2 = strArrSplit[1].split(";\\s?", 0);
            Object[] objArrCopyOf = new Object[8];
            int length = strArrSplit2.length;
            c10 = 0;
            int i17 = 0;
            while (i14 < length) {
                String[] strArr = strArrSplit2;
                int i18 = i14;
                String[] strArrSplit3 = strArr[i14].split(ContainerUtils.KEY_VALUE_DELIMITER, i13);
                String str4 = strArrSplit3[0];
                String str5 = strArrSplit3[1];
                int i19 = i17;
                i17 = i19 + 1;
                int i20 = length;
                int i21 = i17 * 2;
                t<String, String> tVar3 = tVar2;
                if (i21 > objArrCopyOf.length) {
                    objArrCopyOf = Arrays.copyOf(objArrCopyOf, p.b.a(objArrCopyOf.length, i21));
                }
                a4.b.f(str4, str5);
                int i22 = i19 * 2;
                objArrCopyOf[i22] = str4;
                objArrCopyOf[i22 + 1] = str5;
                i14 = i18 + 1;
                strArrSplit2 = strArr;
                length = i20;
                tVar2 = tVar3;
                i13 = 2;
            }
            tVar = tVar2;
            m0VarR = m0.r(i17, objArrCopyOf);
        }
        int iHashCode = str.hashCode();
        if (iHashCode != -53558318) {
            if (iHashCode == 187078296) {
                str.equals("audio/ac3");
            } else if (iHashCode == 1331836730 && str.equals(MimeTypes.VIDEO_H264)) {
                d7.a.b(!m0VarR.isEmpty());
                d7.a.b(m0VarR.containsKey("sprop-parameter-sets"));
                String str6 = (String) m0VarR.get("sprop-parameter-sets");
                str6.getClass();
                int i23 = j0.f21513a;
                String[] strArrSplit4 = str6.split(",", -1);
                d7.a.b(strArrSplit4.length == 2);
                byte[] bArrDecode = Base64.decode(strArrSplit4[c10], 0);
                byte[] bArr = new byte[bArrDecode.length + 4];
                byte[] bArr2 = d7.t.f21552a;
                System.arraycopy(bArr2, 0, bArr, 0, 4);
                System.arraycopy(bArrDecode, 0, bArr, 4, bArrDecode.length);
                byte[] bArrDecode2 = Base64.decode(strArrSplit4[1], 0);
                byte[] bArr3 = new byte[bArrDecode2.length + 4];
                System.arraycopy(bArr2, 0, bArr3, 0, 4);
                System.arraycopy(bArrDecode2, 0, bArr3, 4, bArrDecode2.length);
                r.b bVar3 = r.f31581b;
                Object[] objArr = {bArr, bArr3};
                a1.h.e(objArr);
                l0 l0VarG = r.G(2, objArr);
                bVar.f9450m = l0VarG;
                byte[] bArr4 = (byte[]) l0VarG.get(0);
                d7.t.b bVarC = d7.t.c(4, bArr4, bArr4.length);
                bVar.f9457t = bVarC.f21564g;
                bVar.f9454q = bVarC.f21563f;
                bVar.f9453p = bVarC.f21562e;
                String str7 = (String) m0VarR.get("profile-level-id");
                if (str7 != null) {
                    bVar.f9446h = "avc1.".concat(str7);
                } else {
                    bVar.f9446h = d7.c.a(bVarC.f21558a, bVarC.f21559b, bVarC.f21560c);
                }
            }
        } else if (str.equals("audio/mp4a-latm")) {
            d7.a.b(i10 != -1);
            d7.a.b(!m0VarR.isEmpty());
            d7.a.b(m0VarR.containsKey("profile-level-id"));
            String str8 = (String) m0VarR.get("profile-level-id");
            str8.getClass();
            bVar.f9446h = "mp4a.40.".concat(str8);
            bVar.f9450m = r.K(e5.a.a(i15, i10));
        }
        d7.a.b(i15 > 0);
        d7.a.b(i12 >= 96);
        this.f28870a = new f(new Format(bVar), i12, i15, m0VarR);
        String str9 = tVar.get("control");
        Uri uri2 = Uri.parse(str9);
        this.f28871b = uri2.isAbsolute() ? uri2 : str9.equals("*") ? uri : uri.buildUpon().appendEncodedPath(str9).build();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && h.class == obj.getClass()) {
            h hVar = (h) obj;
            if (this.f28870a.equals(hVar.f28870a) && this.f28871b.equals(hVar.f28871b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f28871b.hashCode() + ((this.f28870a.hashCode() + 217) * 31);
    }
}
