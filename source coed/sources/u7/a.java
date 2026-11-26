package u7;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.app.q;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: u7.a$a, reason: collision with other inner class name */
    public static class C0371a extends RuntimeException {
        public C0371a(String str, Parcel parcel) {
            int iDataPosition = parcel.dataPosition();
            int iDataSize = parcel.dataSize();
            StringBuilder sb2 = new StringBuilder(String.valueOf(str).length() + 41);
            sb2.append(str);
            sb2.append(" Parcel: pos=");
            sb2.append(iDataPosition);
            sb2.append(" size=");
            sb2.append(iDataSize);
            super(sb2.toString());
        }
    }

    public static Bundle a(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        Bundle bundle = parcel.readBundle();
        parcel.setDataPosition(iDataPosition + iO);
        return bundle;
    }

    public static int[] b(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        int[] iArrCreateIntArray = parcel.createIntArray();
        parcel.setDataPosition(iDataPosition + iO);
        return iArrCreateIntArray;
    }

    public static long[] c(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        long[] jArrCreateLongArray = parcel.createLongArray();
        parcel.setDataPosition(iDataPosition + iO);
        return jArrCreateLongArray;
    }

    public static <T extends Parcelable> T d(Parcel parcel, int i10, Parcelable.Creator<T> creator) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        T tCreateFromParcel = creator.createFromParcel(parcel);
        parcel.setDataPosition(iDataPosition + iO);
        return tCreateFromParcel;
    }

    public static String e(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        String string = parcel.readString();
        parcel.setDataPosition(iDataPosition + iO);
        return string;
    }

    public static ArrayList<String> f(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        ArrayList<String> arrayListCreateStringArrayList = parcel.createStringArrayList();
        parcel.setDataPosition(iDataPosition + iO);
        return arrayListCreateStringArrayList;
    }

    public static <T> T[] g(Parcel parcel, int i10, Parcelable.Creator<T> creator) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        T[] tArr = (T[]) parcel.createTypedArray(creator);
        parcel.setDataPosition(iDataPosition + iO);
        return tArr;
    }

    public static <T> ArrayList<T> h(Parcel parcel, int i10, Parcelable.Creator<T> creator) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        ArrayList<T> arrayListCreateTypedArrayList = parcel.createTypedArrayList(creator);
        parcel.setDataPosition(iDataPosition + iO);
        return arrayListCreateTypedArrayList;
    }

    public static void i(Parcel parcel, int i10) {
        if (parcel.dataPosition() == i10) {
            return;
        }
        StringBuilder sb2 = new StringBuilder(37);
        sb2.append("Overread allowed size end=");
        sb2.append(i10);
        throw new C0371a(sb2.toString(), parcel);
    }

    public static boolean j(Parcel parcel, int i10) {
        s(parcel, i10, 4);
        return parcel.readInt() != 0;
    }

    public static double k(Parcel parcel, int i10) {
        s(parcel, i10, 8);
        return parcel.readDouble();
    }

    public static IBinder l(Parcel parcel, int i10) {
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (iO == 0) {
            return null;
        }
        IBinder strongBinder = parcel.readStrongBinder();
        parcel.setDataPosition(iDataPosition + iO);
        return strongBinder;
    }

    public static int m(Parcel parcel, int i10) {
        s(parcel, i10, 4);
        return parcel.readInt();
    }

    public static long n(Parcel parcel, int i10) {
        s(parcel, i10, 8);
        return parcel.readLong();
    }

    public static int o(Parcel parcel, int i10) {
        return (i10 & (-65536)) != -65536 ? (char) (i10 >> 16) : parcel.readInt();
    }

    public static void p(Parcel parcel, int i10) {
        parcel.setDataPosition(parcel.dataPosition() + o(parcel, i10));
    }

    public static int q(Parcel parcel) {
        int i10 = parcel.readInt();
        int iO = o(parcel, i10);
        int iDataPosition = parcel.dataPosition();
        if (((char) i10) != 20293) {
            String strValueOf = String.valueOf(Integer.toHexString(i10));
            throw new C0371a(strValueOf.length() != 0 ? "Expected object header. Got 0x".concat(strValueOf) : new String("Expected object header. Got 0x"), parcel);
        }
        int i11 = iO + iDataPosition;
        if (i11 >= iDataPosition && i11 <= parcel.dataSize()) {
            return i11;
        }
        StringBuilder sb2 = new StringBuilder(54);
        sb2.append("Size read is invalid start=");
        sb2.append(iDataPosition);
        sb2.append(" end=");
        sb2.append(i11);
        throw new C0371a(sb2.toString(), parcel);
    }

    public static void r(Parcel parcel, int i10) {
        if (i10 == 4) {
            return;
        }
        String hexString = Integer.toHexString(i10);
        StringBuilder sb2 = new StringBuilder(String.valueOf(hexString).length() + 46);
        sb2.append("Expected size 4 got ");
        sb2.append(i10);
        sb2.append(" (0x");
        sb2.append(hexString);
        sb2.append(")");
        throw new C0371a(sb2.toString(), parcel);
    }

    public static void s(Parcel parcel, int i10, int i11) {
        int iO = o(parcel, i10);
        if (iO == i11) {
            return;
        }
        String hexString = Integer.toHexString(iO);
        StringBuilder sb2 = new StringBuilder(String.valueOf(hexString).length() + 46);
        sb2.append("Expected size ");
        sb2.append(i11);
        sb2.append(" got ");
        sb2.append(iO);
        throw new C0371a(q.c(sb2, " (0x", hexString, ")"), parcel);
    }
}
