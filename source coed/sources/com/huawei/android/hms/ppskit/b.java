package com.huawei.android.hms.ppskit;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;

/* JADX INFO: loaded from: classes.dex */
public interface b extends IInterface {

    public static abstract class a extends Binder implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int f12625a = 0;

        /* JADX INFO: renamed from: com.huawei.android.hms.ppskit.b$a$a, reason: collision with other inner class name */
        public static class C0096a implements b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public IBinder f12626a;

            @Override // com.huawei.android.hms.ppskit.b
            public final void a(String str, String str2, int i10) {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.huawei.android.hms.ppskit.IPPSChannelInfoService");
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeInt(i10);
                    if (!this.f12626a.transact(2, parcelObtain, parcelObtain2, 0)) {
                        int i11 = a.f12625a;
                    }
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.f12626a;
            }
        }
    }

    void a(String str, String str2, int i10);
}
