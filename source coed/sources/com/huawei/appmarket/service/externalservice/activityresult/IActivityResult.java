package com.huawei.appmarket.service.externalservice.activityresult;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface IActivityResult extends IInterface {

    public static abstract class a extends Binder implements IActivityResult {
        static final int Code = 1;
        private static final String V = "com.huawei.appmarket.service.externalservice.activityresult.IActivityResult";

        /* JADX INFO: renamed from: com.huawei.appmarket.service.externalservice.activityresult.IActivityResult$a$a, reason: collision with other inner class name */
        public static class C0099a implements IActivityResult {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public static IActivityResult f12633b;

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f12634a;

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f12634a;
            }

            @Override // com.huawei.appmarket.service.externalservice.activityresult.IActivityResult
            public final void onActivityCancel(int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(a.V);
                    parcelObtain.writeInt(i10);
                    if (this.f12634a.transact(1, parcelObtain, parcelObtain2, 0) || a.Code() == null) {
                        parcelObtain2.readException();
                    } else {
                        a.Code().onActivityCancel(i10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public a() {
            attachInterface(this, V);
        }

        public static IActivityResult Code() {
            return C0099a.f12633b;
        }

        public static IActivityResult Code(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(V);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IActivityResult)) {
                return (IActivityResult) iInterfaceQueryLocalInterface;
            }
            C0099a c0099a = new C0099a();
            c0099a.f12634a = iBinder;
            return c0099a;
        }

        public static boolean Code(IActivityResult iActivityResult) {
            if (C0099a.f12633b != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (iActivityResult == null) {
                return false;
            }
            C0099a.f12633b = iActivityResult;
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
                parcel2.writeString(V);
                return true;
            }
            parcel.enforceInterface(V);
            onActivityCancel(parcel.readInt());
            parcel2.writeNoException();
            return true;
        }
    }

    void onActivityCancel(int i10);
}
