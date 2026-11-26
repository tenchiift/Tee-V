package com.huawei.hms.ads.uiengine;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import com.huawei.hms.ads.dynamic.IObjectWrapper;

/* JADX INFO: loaded from: classes3.dex */
public interface c extends IInterface {

    public static class a implements c {
        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(int i10) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(long j, long j10) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IObjectWrapper iObjectWrapper) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IObjectWrapper iObjectWrapper, int i10) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IObjectWrapper iObjectWrapper, Bundle bundle) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IObjectWrapper iObjectWrapper, String str) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IObjectWrapper iObjectWrapper, String str, Bundle bundle) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(IPPSUiEngineCallback iPPSUiEngineCallback) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(String str, int i10) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(String str, long j, long j10, int i10, int i11) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void Code(boolean z10) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public boolean Code() {
            return false;
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public void V(String str, long j, long j10, int i10, int i11) {
        }

        @Override // com.huawei.hms.ads.uiengine.c
        public boolean V() {
            return false;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }
    }

    public static abstract class b extends Binder implements c {
        private static final String Code = "com.huawei.hms.ads.uiengine.INativeApi";
        static final int D = 2;
        static final int F = 1;
        static final int L = 3;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final int f12926a = 4;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final int f12927b = 5;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        static final int f12928c = 6;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        static final int f12929d = 7;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        static final int f12930e = 8;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        static final int f12931f = 9;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        static final int f12932g = 10;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        static final int f12933h = 11;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        static final int f12934i = 12;
        static final int j = 13;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        static final int f12935k = 14;

        public static class a implements c {
            public static c Code;
            private IBinder V;

            public a(IBinder iBinder) {
                this.V = iBinder;
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeInt(i10);
                    if (this.V.transact(13, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(i10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(long j, long j10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeLong(j);
                    parcelObtain.writeLong(j10);
                    if (this.V.transact(5, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(j, j10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IObjectWrapper iObjectWrapper) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    if (this.V.transact(6, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iObjectWrapper);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IObjectWrapper iObjectWrapper, int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    parcelObtain.writeInt(i10);
                    if (this.V.transact(7, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iObjectWrapper, i10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IObjectWrapper iObjectWrapper, Bundle bundle) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.V.transact(12, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iObjectWrapper, bundle);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IObjectWrapper iObjectWrapper, String str) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    parcelObtain.writeString(str);
                    if (this.V.transact(9, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iObjectWrapper, str);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IObjectWrapper iObjectWrapper, String str, Bundle bundle) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iObjectWrapper != null ? iObjectWrapper.asBinder() : null);
                    parcelObtain.writeString(str);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.V.transact(11, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iObjectWrapper, str, bundle);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(IPPSUiEngineCallback iPPSUiEngineCallback) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeStrongBinder(iPPSUiEngineCallback != null ? iPPSUiEngineCallback.asBinder() : null);
                    if (this.V.transact(14, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(iPPSUiEngineCallback);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(String str, int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i10);
                    if (this.V.transact(1, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(str, i10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(String str, long j, long j10, int i10, int i11) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeString(str);
                    parcelObtain.writeLong(j);
                    parcelObtain.writeLong(j10);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeInt(i11);
                    if (this.V.transact(2, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(str, j, j10, i10, i11);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void Code(boolean z10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeInt(z10 ? 1 : 0);
                    if (this.V.transact(4, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().Code(z10);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public boolean Code() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    if (!this.V.transact(8, parcelObtain, parcelObtain2, 0) && b.I() != null) {
                        return b.I().Code();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            public String I() {
                return b.Code;
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public void V(String str, long j, long j10, int i10, int i11) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    parcelObtain.writeString(str);
                    parcelObtain.writeLong(j);
                    parcelObtain.writeLong(j10);
                    parcelObtain.writeInt(i10);
                    parcelObtain.writeInt(i11);
                    if (this.V.transact(3, parcelObtain, parcelObtain2, 0) || b.I() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.I().V(str, j, j10, i10, i11);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.huawei.hms.ads.uiengine.c
            public boolean V() {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.Code);
                    if (!this.V.transact(10, parcelObtain, parcelObtain2, 0) && b.I() != null) {
                        return b.I().V();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.V;
            }
        }

        public b() {
            attachInterface(this, Code);
        }

        public static c Code(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(Code);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof c)) ? new a(iBinder) : (c) iInterfaceQueryLocalInterface;
        }

        public static boolean Code(c cVar) {
            if (a.Code != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (cVar == null) {
                return false;
            }
            a.Code = cVar;
            return true;
        }

        public static c I() {
            return a.Code;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) {
            if (i10 == 1598968902) {
                parcel2.writeString(Code);
                return true;
            }
            switch (i10) {
                case 1:
                    parcel.enforceInterface(Code);
                    Code(parcel.readString(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 2:
                    parcel.enforceInterface(Code);
                    Code(parcel.readString(), parcel.readLong(), parcel.readLong(), parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 3:
                    parcel.enforceInterface(Code);
                    V(parcel.readString(), parcel.readLong(), parcel.readLong(), parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 4:
                    parcel.enforceInterface(Code);
                    Code(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 5:
                    parcel.enforceInterface(Code);
                    Code(parcel.readLong(), parcel.readLong());
                    parcel2.writeNoException();
                    return true;
                case 6:
                    parcel.enforceInterface(Code);
                    Code(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 7:
                    parcel.enforceInterface(Code);
                    Code(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 8:
                    parcel.enforceInterface(Code);
                    boolean zCode = Code();
                    parcel2.writeNoException();
                    parcel2.writeInt(zCode ? 1 : 0);
                    return true;
                case 9:
                    parcel.enforceInterface(Code);
                    Code(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()), parcel.readString());
                    parcel2.writeNoException();
                    return true;
                case 10:
                    parcel.enforceInterface(Code);
                    boolean zV = V();
                    parcel2.writeNoException();
                    parcel2.writeInt(zV ? 1 : 0);
                    return true;
                case 11:
                    parcel.enforceInterface(Code);
                    Code(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()), parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    return true;
                case 12:
                    parcel.enforceInterface(Code);
                    Code(IObjectWrapper.Stub.asInterface(parcel.readStrongBinder()), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                    parcel2.writeNoException();
                    return true;
                case 13:
                    parcel.enforceInterface(Code);
                    Code(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 14:
                    parcel.enforceInterface(Code);
                    Code(IPPSUiEngineCallback.b.Code(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i10, parcel, parcel2, i11);
            }
        }
    }

    void Code(int i10);

    void Code(long j, long j10);

    void Code(IObjectWrapper iObjectWrapper);

    void Code(IObjectWrapper iObjectWrapper, int i10);

    void Code(IObjectWrapper iObjectWrapper, Bundle bundle);

    void Code(IObjectWrapper iObjectWrapper, String str);

    void Code(IObjectWrapper iObjectWrapper, String str, Bundle bundle);

    void Code(IPPSUiEngineCallback iPPSUiEngineCallback);

    void Code(String str, int i10);

    void Code(String str, long j, long j10, int i10, int i11);

    void Code(boolean z10);

    boolean Code();

    void V(String str, long j, long j10, int i10, int i11);

    boolean V();
}
