package com.huawei.openalliance.ad.ppskit;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.huawei.hms.ads.dynamic.IObjectWrapper;

/* JADX INFO: loaded from: classes3.dex */
public interface e extends IInterface {

    public static class a implements e {
        @Override // com.huawei.openalliance.ad.ppskit.e
        public f a(IObjectWrapper iObjectWrapper, Bundle bundle) {
            return null;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }
    }

    public static abstract class b extends Binder implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f15551a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f15552b = "com.huawei.hms.ads.uiengine.IVmallWebViewClientCreator";

        public static class a implements e {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static e f15553a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private IBinder f15554b;

            public a(IBinder iBinder) {
                this.f15554b = iBinder;
            }

            @Override // com.huawei.openalliance.ad.ppskit.e
            public f a(IObjectWrapper iObjectWrapper, Bundle bundle) {
                f fVarA;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15552b);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.f15554b.transact(1, parcelObtain, parcelObtain2, 0) || b.a() == null) {
                        parcelObtain2.readException();
                        fVarA = f.b.a(parcelObtain2.readStrongBinder());
                    } else {
                        fVarA = b.a().a(iObjectWrapper, bundle);
                    }
                    return fVarA;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String a() {
                return b.f15552b;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.f15554b;
            }
        }

        public b() {
            attachInterface(this, f15552b);
        }

        public static e a() {
            return a.f15553a;
        }

        public static e a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(f15552b);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof e)) ? new a(iBinder) : (e) iInterfaceQueryLocalInterface;
        }

        public static boolean a(e eVar) {
            if (a.f15553a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (eVar == null) {
                return false;
            }
            a.f15553a = eVar;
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
                parcel2.writeString(f15552b);
                return true;
            }
            parcel.enforceInterface(f15552b);
            f fVarA = a(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
            parcel2.writeNoException();
            parcel2.writeStrongBinder(fVarA != null ? fVarA.asBinder() : null);
            return true;
        }
    }

    f a(IObjectWrapper iObjectWrapper, Bundle bundle);
}
