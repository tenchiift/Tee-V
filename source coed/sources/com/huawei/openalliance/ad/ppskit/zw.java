package com.huawei.openalliance.ad.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes3.dex */
public interface zw extends IInterface {

    public static abstract class a extends Binder implements zw {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f20340a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f20341b = "IOpenID";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f20342c = "com.heytap.openid.IOpenID";

        /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.zw$a$a, reason: collision with other inner class name */
        public static class C0180a implements zw {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static zw f20343a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private IBinder f20344b;

            public C0180a(IBinder iBinder) {
                this.f20344b = iBinder;
            }

            public String a() {
                return a.f20342c;
            }

            @Override // com.huawei.openalliance.ad.ppskit.zw
            public String a(String str, String str2, String str3) {
                String string;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(a.f20342c);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
                    if (this.f20344b.transact(1, parcelObtain, parcelObtain2, 0) || a.a() == null) {
                        parcelObtain2.readException();
                        string = parcelObtain2.readString();
                    } else {
                        string = a.a().a(str, str2, str3);
                    }
                    return string;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.f20344b;
            }
        }

        public a() {
            attachInterface(this, f20342c);
        }

        public static zw a() {
            return C0180a.f20343a;
        }

        public static zw a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            try {
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(f20342c);
                return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof zw)) ? new C0180a(iBinder) : (zw) iInterfaceQueryLocalInterface;
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("IOpenID err: ", f20341b, th2);
                return null;
            }
        }

        public static boolean a(zw zwVar) {
            if (C0180a.f20343a != null || zwVar == null) {
                return false;
            }
            C0180a.f20343a = zwVar;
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
                parcel2.writeString(f20342c);
                return true;
            }
            parcel.enforceInterface(f20342c);
            String strA = a(parcel.readString(), parcel.readString(), parcel.readString());
            parcel2.writeNoException();
            parcel2.writeString(strA);
            return true;
        }
    }

    String a(String str, String str2, String str3);
}
