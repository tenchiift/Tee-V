package com.huawei.android.hms.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {

    public static abstract class a extends Binder implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f12627a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f12628b = "com.huawei.android.hms.ppskit.IPPSResultCallback";

        /* JADX INFO: renamed from: com.huawei.android.hms.ppskit.d$a$a, reason: collision with other inner class name */
        public static class C0097a implements d {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static d f12629b;

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f12630a;

            @Override // com.huawei.android.hms.ppskit.d
            public final void a(String str, int i10, String str2) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(a.f12628b);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeString(str2);
                    if (this.f12630a.transact(1, parcelObtain, parcelObtain2, 0) || a.a() == null) {
                        parcelObtain2.readException();
                    } else {
                        a.a().a(str, i10, str2);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f12630a;
            }
        }

        public a() {
            attachInterface(this, f12628b);
        }

        public static d a() {
            return C0097a.f12629b;
        }

        public static d a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(f12628b);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof d)) {
                return (d) iInterfaceQueryLocalInterface;
            }
            C0097a c0097a = new C0097a();
            c0097a.f12630a = iBinder;
            return c0097a;
        }

        public static boolean a(d dVar) {
            if (C0097a.f12629b != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (dVar == null) {
                return false;
            }
            C0097a.f12629b = dVar;
            return true;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) {
            if (i10 != 1) {
                if (i10 != 1598968902) {
                    return super.onTransact(i10, parcel, parcel2, i11);
                }
                parcel2.writeString(f12628b);
                return true;
            }
            parcel.enforceInterface(f12628b);
            a(parcel.readString(), parcel.readInt(), parcel.readString());
            parcel2.writeNoException();
            return true;
        }
    }

    void a(String str, int i10, String str2);
}
