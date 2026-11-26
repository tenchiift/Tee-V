package l7;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.internal.cast.o;

/* JADX INFO: loaded from: classes.dex */
public final class c extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f27505a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar) {
        super("com.google.android.gms.cast.framework.media.internal.IFetchBitmapTaskProgressPublisher");
        this.f27505a = dVar;
    }

    @Override // com.google.android.gms.internal.cast.o
    public final boolean U0(int i10, Parcel parcel, Parcel parcel2) throws RemoteException {
        if (i10 != 1) {
            if (i10 != 2) {
                return false;
            }
            parcel2.writeNoException();
            parcel2.writeInt(12451000);
            return true;
        }
        this.f27505a.publishProgress(Long.valueOf(parcel.readLong()), Long.valueOf(parcel.readLong()));
        parcel2.writeNoException();
        return true;
    }
}
