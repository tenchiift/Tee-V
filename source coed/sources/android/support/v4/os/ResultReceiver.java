package android.support.v4.os;

import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public class ResultReceiver implements Parcelable {
    public static final Parcelable.Creator<ResultReceiver> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public android.support.v4.os.a f1233a;

    public class a implements Parcelable.Creator<ResultReceiver> {
        @Override // android.os.Parcelable.Creator
        public final ResultReceiver createFromParcel(Parcel parcel) {
            android.support.v4.os.a aVar;
            ResultReceiver resultReceiver = new ResultReceiver();
            IBinder strongBinder = parcel.readStrongBinder();
            int i10 = android.support.v4.os.a.AbstractBinderC0011a.f1236a;
            if (strongBinder == null) {
                aVar = null;
            } else {
                IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface(android.support.v4.os.a.f1235s);
                if (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof android.support.v4.os.a)) {
                    android.support.v4.os.a.AbstractBinderC0011a.C0012a c0012a = new android.support.v4.os.a.AbstractBinderC0011a.C0012a();
                    c0012a.f1237a = strongBinder;
                    aVar = c0012a;
                } else {
                    aVar = (android.support.v4.os.a) iInterfaceQueryLocalInterface;
                }
            }
            resultReceiver.f1233a = aVar;
            return resultReceiver;
        }

        @Override // android.os.Parcelable.Creator
        public final ResultReceiver[] newArray(int i10) {
            return new ResultReceiver[i10];
        }
    }

    public class b extends android.support.v4.os.a.AbstractBinderC0011a {
        public b() {
            attachInterface(this, android.support.v4.os.a.f1235s);
        }

        @Override // android.support.v4.os.a
        public final void l0(int i10, Bundle bundle) {
            ResultReceiver.this.a(i10, bundle);
        }
    }

    public void a(int i10, Bundle bundle) {
    }

    public final void c(int i10, Bundle bundle) {
        android.support.v4.os.a aVar = this.f1233a;
        if (aVar != null) {
            try {
                aVar.l0(i10, bundle);
            } catch (RemoteException unused) {
            }
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        synchronized (this) {
            try {
                if (this.f1233a == null) {
                    this.f1233a = new b();
                }
                parcel.writeStrongBinder(this.f1233a.asBinder());
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
