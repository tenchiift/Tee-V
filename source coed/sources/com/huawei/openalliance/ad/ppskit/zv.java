package com.huawei.openalliance.ad.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes3.dex */
public interface zv extends IInterface {

    public static class a implements zv {
        @Override // com.huawei.openalliance.ad.ppskit.zv
        public String a() {
            return null;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.huawei.openalliance.ad.ppskit.zv
        public boolean b() {
            return false;
        }
    }

    public static abstract class b extends Binder implements zv {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f20335a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final int f20336b = 2;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f20337c = "com.uodis.opendevice.aidl.OpenDeviceIdentifierService";

        public static class a implements zv {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static zv f20338a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private IBinder f20339b;

            public a(IBinder iBinder) {
                this.f20339b = iBinder;
            }

            @Override // com.huawei.openalliance.ad.ppskit.zv
            public String a() {
                String string;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f20337c);
                    if (this.f20339b.transact(1, parcelObtain, parcelObtain2, 0) || b.c() == null) {
                        parcelObtain2.readException();
                        string = parcelObtain2.readString();
                    } else {
                        string = b.c().a();
                    }
                    return string;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.f20339b;
            }

            @Override // com.huawei.openalliance.ad.ppskit.zv
            public boolean b() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f20337c);
                    if (!this.f20339b.transact(2, parcelObtain, parcelObtain2, 0) && b.c() != null) {
                        return b.c().b();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String c() {
                return b.f20337c;
            }
        }

        public b() {
            attachInterface(this, f20337c);
        }

        public static zv a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(f20337c);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof zv)) ? new a(iBinder) : (zv) iInterfaceQueryLocalInterface;
        }

        public static boolean a(zv zvVar) {
            if (a.f20338a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (zvVar == null) {
                return false;
            }
            a.f20338a = zvVar;
            return true;
        }

        public static zv c() {
            return a.f20338a;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) {
            if (i10 == 1) {
                parcel.enforceInterface(f20337c);
                String strA = a();
                parcel2.writeNoException();
                parcel2.writeString(strA);
                return true;
            }
            if (i10 != 2) {
                if (i10 != 1598968902) {
                    return super.onTransact(i10, parcel, parcel2, i11);
                }
                parcel2.writeString(f20337c);
                return true;
            }
            parcel.enforceInterface(f20337c);
            boolean zB = b();
            parcel2.writeNoException();
            parcel2.writeInt(zB ? 1 : 0);
            return true;
        }
    }

    String a();

    boolean b();
}
