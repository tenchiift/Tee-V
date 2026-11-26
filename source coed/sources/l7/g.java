package l7;

import android.graphics.Bitmap;
import android.net.Uri;
import android.os.IInterface;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface g extends IInterface {
    Bitmap d(Uri uri) throws RemoteException;
}
