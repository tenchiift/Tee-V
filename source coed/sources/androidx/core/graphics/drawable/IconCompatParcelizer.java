package androidx.core.graphics.drawable;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.os.Parcelable;
import com.ctc.wstx.io.CharsetNames;
import f2.b;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public class IconCompatParcelizer {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static IconCompat read(b bVar) {
        IconCompat iconCompat = new IconCompat();
        iconCompat.f2573a = bVar.j(iconCompat.f2573a, 1);
        byte[] bArrF = iconCompat.f2575c;
        if (bVar.h(2)) {
            bArrF = bVar.f();
        }
        iconCompat.f2575c = bArrF;
        Parcelable parcelableK = iconCompat.f2576d;
        if (bVar.h(3)) {
            parcelableK = bVar.k();
        }
        iconCompat.f2576d = parcelableK;
        iconCompat.f2577e = bVar.j(iconCompat.f2577e, 4);
        iconCompat.f2578f = bVar.j(iconCompat.f2578f, 5);
        Parcelable parcelableK2 = iconCompat.f2579g;
        if (bVar.h(6)) {
            parcelableK2 = bVar.k();
        }
        iconCompat.f2579g = (ColorStateList) parcelableK2;
        String strL = iconCompat.f2581i;
        if (bVar.h(7)) {
            strL = bVar.l();
        }
        iconCompat.f2581i = strL;
        String strL2 = iconCompat.j;
        if (bVar.h(8)) {
            strL2 = bVar.l();
        }
        iconCompat.j = strL2;
        iconCompat.f2580h = PorterDuff.Mode.valueOf(iconCompat.f2581i);
        switch (iconCompat.f2573a) {
            case -1:
                Parcelable parcelable = iconCompat.f2576d;
                if (parcelable == null) {
                    throw new IllegalArgumentException("Invalid icon");
                }
                iconCompat.f2574b = parcelable;
                return iconCompat;
            case 0:
            default:
                return iconCompat;
            case 1:
            case 5:
                Parcelable parcelable2 = iconCompat.f2576d;
                if (parcelable2 != null) {
                    iconCompat.f2574b = parcelable2;
                    return iconCompat;
                }
                byte[] bArr = iconCompat.f2575c;
                iconCompat.f2574b = bArr;
                iconCompat.f2573a = 3;
                iconCompat.f2577e = 0;
                iconCompat.f2578f = bArr.length;
                return iconCompat;
            case 2:
            case 4:
            case 6:
                String str = new String(iconCompat.f2575c, Charset.forName(CharsetNames.CS_UTF16));
                iconCompat.f2574b = str;
                if (iconCompat.f2573a == 2 && iconCompat.j == null) {
                    iconCompat.j = str.split(":", -1)[0];
                }
                return iconCompat;
            case 3:
                iconCompat.f2574b = iconCompat.f2575c;
                return iconCompat;
        }
    }

    public static void write(IconCompat iconCompat, b bVar) {
        bVar.getClass();
        iconCompat.f2581i = iconCompat.f2580h.name();
        switch (iconCompat.f2573a) {
            case -1:
                iconCompat.f2576d = (Parcelable) iconCompat.f2574b;
                break;
            case 1:
            case 5:
                iconCompat.f2576d = (Parcelable) iconCompat.f2574b;
                break;
            case 2:
                iconCompat.f2575c = ((String) iconCompat.f2574b).getBytes(Charset.forName(CharsetNames.CS_UTF16));
                break;
            case 3:
                iconCompat.f2575c = (byte[]) iconCompat.f2574b;
                break;
            case 4:
            case 6:
                iconCompat.f2575c = iconCompat.f2574b.toString().getBytes(Charset.forName(CharsetNames.CS_UTF16));
                break;
        }
        int i10 = iconCompat.f2573a;
        if (-1 != i10) {
            bVar.s(i10, 1);
        }
        byte[] bArr = iconCompat.f2575c;
        if (bArr != null) {
            bVar.n(2);
            bVar.p(bArr);
        }
        Parcelable parcelable = iconCompat.f2576d;
        if (parcelable != null) {
            bVar.n(3);
            bVar.t(parcelable);
        }
        int i11 = iconCompat.f2577e;
        if (i11 != 0) {
            bVar.s(i11, 4);
        }
        int i12 = iconCompat.f2578f;
        if (i12 != 0) {
            bVar.s(i12, 5);
        }
        ColorStateList colorStateList = iconCompat.f2579g;
        if (colorStateList != null) {
            bVar.n(6);
            bVar.t(colorStateList);
        }
        String str = iconCompat.f2581i;
        if (str != null) {
            bVar.n(7);
            bVar.u(str);
        }
        String str2 = iconCompat.j;
        if (str2 != null) {
            bVar.n(8);
            bVar.u(str2);
        }
    }
}
