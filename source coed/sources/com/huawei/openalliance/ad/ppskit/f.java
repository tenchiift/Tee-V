package com.huawei.openalliance.ad.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.huawei.hms.ads.dynamic.IObjectWrapper;

/* JADX INFO: loaded from: classes3.dex */
public interface f extends IInterface {

    public static class a implements f {
        @Override // com.huawei.openalliance.ad.ppskit.f
        public IObjectWrapper a() {
            return null;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.huawei.openalliance.ad.ppskit.f
        public boolean b() {
            return false;
        }

        @Override // com.huawei.openalliance.ad.ppskit.f
        public void c() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.f
        public void d() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.f
        public void e() {
        }
    }

    public static abstract class b extends Binder implements f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f15672a = 1;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final int f15673b = 2;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        static final int f15674c = 3;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        static final int f15675d = 4;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        static final int f15676e = 5;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private static final String f15677f = "com.huawei.hms.ads.uiengine.IVmallWebViewClientDelegate";

        public static class a implements f {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public static f f15678a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private IBinder f15679b;

            public a(IBinder iBinder) {
                this.f15679b = iBinder;
            }

            @Override // com.huawei.openalliance.ad.ppskit.f
            public IObjectWrapper a() {
                IObjectWrapper iObjectWrapperAsInterface;
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15677f);
                    if (this.f15679b.transact(1, parcelObtain, parcelObtain2, 0) || b.f() == null) {
                        parcelObtain2.readException();
                        iObjectWrapperAsInterface = IObjectWrapper.Stub.asInterface(parcelObtain2.readStrongBinder());
                    } else {
                        iObjectWrapperAsInterface = b.f().a();
                    }
                    return iObjectWrapperAsInterface;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.f15679b;
            }

            @Override // com.huawei.openalliance.ad.ppskit.f
            public boolean b() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15677f);
                    if (!this.f15679b.transact(2, parcelObtain, parcelObtain2, 0) && b.f() != null) {
                        return b.f().b();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.f
            public void c() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15677f);
                    if (this.f15679b.transact(3, parcelObtain, parcelObtain2, 0) || b.f() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.f().c();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.f
            public void d() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15677f);
                    if (this.f15679b.transact(4, parcelObtain, parcelObtain2, 0) || b.f() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.f().d();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.f
            public void e() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.f15677f);
                    if (this.f15679b.transact(5, parcelObtain, parcelObtain2, 0) || b.f() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.f().e();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String f() {
                return b.f15677f;
            }
        }

        public b() {
            attachInterface(this, f15677f);
        }

        public static f a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(f15677f);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof f)) ? new a(iBinder) : (f) iInterfaceQueryLocalInterface;
        }

        public static boolean a(f fVar) {
            if (a.f15678a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (fVar == null) {
                return false;
            }
            a.f15678a = fVar;
            return true;
        }

        public static f f() {
            return a.f15678a;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) {
            if (i10 == 1) {
                parcel.enforceInterface(f15677f);
                IObjectWrapper iObjectWrapperA = a();
                parcel2.writeNoException();
                parcel2.writeStrongBinder(iObjectWrapperA != null ? iObjectWrapperA.asBinder() : null);
                return true;
            }
            if (i10 == 2) {
                parcel.enforceInterface(f15677f);
                boolean zB = b();
                parcel2.writeNoException();
                parcel2.writeInt(zB ? 1 : 0);
                return true;
            }
            if (i10 == 3) {
                parcel.enforceInterface(f15677f);
                c();
                parcel2.writeNoException();
                return true;
            }
            if (i10 == 4) {
                parcel.enforceInterface(f15677f);
                d();
                parcel2.writeNoException();
                return true;
            }
            if (i10 != 5) {
                if (i10 != 1598968902) {
                    return super.onTransact(i10, parcel, parcel2, i11);
                }
                parcel2.writeString(f15677f);
                return true;
            }
            parcel.enforceInterface(f15677f);
            e();
            parcel2.writeNoException();
            return true;
        }
    }

    IObjectWrapper a();

    boolean b();

    void c();

    void d();

    void e();
}
