package o7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.internal.zza;
import com.google.android.gms.cast.internal.zzy;

/* JADX INFO: loaded from: classes.dex */
public abstract class f extends com.google.android.gms.internal.cast.o implements g {
    public f() {
        super("com.google.android.gms.cast.internal.ICastDeviceControllerListener");
    }

    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        switch (i10) {
            case 1:
                o(parcel.readInt());
                return true;
            case 2:
                L0((ApplicationMetadata) com.google.android.gms.internal.cast.c0.a(parcel, ApplicationMetadata.CREATOR), parcel.readString(), parcel.readString(), parcel.readInt() != 0);
                return true;
            case 3:
                K(parcel.readInt());
                return true;
            case 4:
                parcel.readString();
                parcel.readDouble();
                int i11 = com.google.android.gms.internal.cast.c0.f10932a;
                parcel.readInt();
                F0();
                return true;
            case 5:
                E0(parcel.readString(), parcel.readString());
                return true;
            case 6:
                n1(parcel.readString(), parcel.createByteArray());
                return true;
            case 7:
                r(parcel.readInt());
                return true;
            case 8:
                c(parcel.readInt());
                return true;
            case 9:
                a(parcel.readInt());
                return true;
            case 10:
                parcel.readString();
                k1(parcel.readInt(), parcel.readLong());
                return true;
            case 11:
                parcel.readString();
                I0(parcel.readLong());
                return true;
            case 12:
                R0((zza) com.google.android.gms.internal.cast.c0.a(parcel, zza.CREATOR));
                return true;
            case 13:
                e0((zzy) com.google.android.gms.internal.cast.c0.a(parcel, zzy.CREATOR));
                return true;
            case 14:
                S(parcel.readInt());
                return true;
            case 15:
                d1(parcel.readInt());
                return true;
            default:
                return false;
        }
    }
}
