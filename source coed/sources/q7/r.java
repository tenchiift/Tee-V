package q7;

import android.os.Parcel;
import android.os.RemoteException;
import android.util.Log;
import com.ctc.wstx.io.CharsetNames;
import java.io.UnsupportedEncodingException;
import java.util.Arrays;
import t7.t0;

/* JADX INFO: loaded from: classes.dex */
public abstract class r extends g8.b implements t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f31451a;

    public r(byte[] bArr) {
        super("com.google.android.gms.common.internal.ICertData");
        if (bArr.length != 25) {
            throw new IllegalArgumentException();
        }
        this.f31451a = Arrays.hashCode(bArr);
    }

    public static byte[] e1(String str) {
        try {
            return str.getBytes(CharsetNames.CS_ISO_LATIN1);
        } catch (UnsupportedEncodingException e10) {
            throw new AssertionError(e10);
        }
    }

    @Override // g8.b
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 == 1) {
            z7.b bVarP = p();
            parcel2.writeNoException();
            g8.c.b(parcel2, bVarP);
            return true;
        }
        if (i10 != 2) {
            return false;
        }
        parcel2.writeNoException();
        parcel2.writeInt(this.f31451a);
        return true;
    }

    public final boolean equals(Object obj) {
        if (obj != null && (obj instanceof t0)) {
            try {
                t0 t0Var = (t0) obj;
                if (t0Var.zzc() == this.f31451a) {
                    return Arrays.equals(t1(), (byte[]) z7.b.t1(t0Var.p()));
                }
            } catch (RemoteException e10) {
                Log.e("GoogleCertificates", "Failed to get Google certificates from remote", e10);
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f31451a;
    }

    @Override // t7.t0
    public final z7.b p() {
        return new z7.b(t1());
    }

    public abstract byte[] t1();

    @Override // t7.t0
    public final int zzc() {
        return this.f31451a;
    }
}
