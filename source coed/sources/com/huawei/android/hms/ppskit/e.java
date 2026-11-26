package com.huawei.android.hms.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface e extends IInterface {

    public static abstract class a extends Binder implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int f12631a = 0;

        /* JADX INFO: renamed from: com.huawei.android.hms.ppskit.e$a$a, reason: collision with other inner class name */
        public static class C0098a implements e {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f12632a;

            @Override // com.huawei.android.hms.ppskit.e
            public final void a() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.huawei.android.hms.ppskit.IPPSServiceApi");
                    if (!this.f12632a.transact(1, parcelObtain, parcelObtain2, 0)) {
                        int i10 = a.f12631a;
                    }
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f12632a;
            }

            @Override // com.huawei.android.hms.ppskit.e
            public final void d0(String str, String str2, d dVar) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.huawei.android.hms.ppskit.IPPSServiceApi");
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeStrongBinder(dVar.asBinder());
                    if (!this.f12632a.transact(2, parcelObtain, parcelObtain2, 0)) {
                        int i10 = a.f12631a;
                    }
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public final boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) {
            if (i10 == 1) {
                parcel.enforceInterface("com.huawei.android.hms.ppskit.IPPSServiceApi");
                ((PpsCoreService.a) this).a();
            } else {
                if (i10 != 2) {
                    if (i10 != 1598968902) {
                        return super.onTransact(i10, parcel, parcel2, i11);
                    }
                    parcel2.writeString("com.huawei.android.hms.ppskit.IPPSServiceApi");
                    return true;
                }
                parcel.enforceInterface("com.huawei.android.hms.ppskit.IPPSServiceApi");
                ((PpsCoreService.a) this).d0(parcel.readString(), parcel.readString(), d.a.a(parcel.readStrongBinder()));
            }
            parcel2.writeNoException();
            return true;
        }
    }

    void a();

    void d0(String str, String str2, d dVar);
}
