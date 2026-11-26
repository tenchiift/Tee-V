package d;

import android.app.Notification;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface a extends IInterface {
    public static final String A = "android$support$v4$app$INotificationSideChannel".replace('$', '.');

    /* JADX INFO: renamed from: d.a$a, reason: collision with other inner class name */
    public static abstract class AbstractBinderC0204a extends Binder implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int f21219a = 0;

        /* JADX INFO: renamed from: d.a$a$a, reason: collision with other inner class name */
        public static class C0205a implements a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f21220a;

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f21220a;
            }

            @Override // d.a
            public final void f1(String str, int i10, Notification notification) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(a.A);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeString(null);
                    parcelObtain.writeInt(1);
                    notification.writeToParcel(parcelObtain, 0);
                    this.f21220a.transact(1, parcelObtain, null, 1);
                } finally {
                    parcelObtain.recycle();
                }
            }
        }
    }

    void f1(String str, int i10, Notification notification) throws RemoteException;
}
