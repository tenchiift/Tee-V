package l7;

import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.internal.cast.c0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends com.google.android.gms.internal.cast.a implements g {
    @Override // l7.g
    public final Bitmap d(Uri uri) throws RemoteException {
        Parcel parcelU0 = U0();
        c0.b(parcelU0, uri);
        Parcel parcelE1 = e1(parcelU0, 1);
        Bitmap bitmap = (Bitmap) c0.a(parcelE1, Bitmap.CREATOR);
        parcelE1.recycle();
        return bitmap;
    }
}
