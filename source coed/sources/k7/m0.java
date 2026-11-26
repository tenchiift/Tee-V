package k7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.framework.media.ImageHints;
import com.google.android.gms.common.images.WebImage;

/* JADX INFO: loaded from: classes.dex */
public abstract class m0 extends com.google.android.gms.internal.cast.o implements n0 {
    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 == 1) {
            MediaMetadata mediaMetadata = (MediaMetadata) com.google.android.gms.internal.cast.c0.a(parcel, MediaMetadata.CREATOR);
            parcel.readInt();
            WebImage webImageA = a.a(mediaMetadata);
            parcel2.writeNoException();
            if (webImageA == null) {
                parcel2.writeInt(0);
                return true;
            }
            parcel2.writeInt(1);
            webImageA.writeToParcel(parcel2, 1);
            return true;
        }
        if (i10 == 2) {
            z7.a aVarG = ((r0) this).g();
            parcel2.writeNoException();
            com.google.android.gms.internal.cast.c0.c(parcel2, aVarG);
            return true;
        }
        if (i10 == 3) {
            parcel2.writeNoException();
            parcel2.writeInt(12451000);
            return true;
        }
        if (i10 != 4) {
            return false;
        }
        MediaMetadata mediaMetadata2 = (MediaMetadata) com.google.android.gms.internal.cast.c0.a(parcel, MediaMetadata.CREATOR);
        int i11 = ((ImageHints) com.google.android.gms.internal.cast.c0.a(parcel, ImageHints.CREATOR)).f10546a;
        WebImage webImageA2 = a.a(mediaMetadata2);
        parcel2.writeNoException();
        if (webImageA2 == null) {
            parcel2.writeInt(0);
            return true;
        }
        parcel2.writeInt(1);
        webImageA2.writeToParcel(parcel2, 1);
        return true;
    }
}
