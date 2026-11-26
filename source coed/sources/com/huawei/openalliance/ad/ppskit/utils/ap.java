package com.huawei.openalliance.ad.ppskit.utils;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public class ap {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18300a = "GaidUtil";

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f18303a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final boolean f18304b;

        public a(String str, boolean z10) {
            this.f18303a = str;
            this.f18304b = z10;
        }

        public String a() {
            return this.f18303a;
        }

        public boolean b() {
            return this.f18304b;
        }
    }

    public static final class b implements ServiceConnection {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f18305a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final LinkedBlockingQueue<IBinder> f18306b;

        private b() {
            this.f18305a = false;
            this.f18306b = new LinkedBlockingQueue<>(1);
        }

        public IBinder a() {
            if (this.f18305a) {
                throw new IllegalStateException();
            }
            this.f18305a = true;
            return this.f18306b.poll(500L, TimeUnit.MILLISECONDS);
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                lw.a(ap.f18300a, "onServiceConnected %s", Long.valueOf(System.currentTimeMillis()));
                this.f18306b.put(iBinder);
            } catch (InterruptedException unused) {
                lw.c(ap.f18300a, "onServiceConnected InterruptedException " + System.currentTimeMillis());
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            lw.a(ap.f18300a, "onServiceDisconnected %s", Long.valueOf(System.currentTimeMillis()));
        }
    }

    public static final class c implements IInterface {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final int f18307b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final int f18308c = 2;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private IBinder f18309a;

        public c(IBinder iBinder) {
            this.f18309a = iBinder;
        }

        public String a() {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                this.f18309a.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readString();
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this.f18309a;
        }

        public boolean b() {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                parcelObtain.writeInt(1);
                this.f18309a.transact(2, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readInt() != 0;
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }
    }

    public static a a(final Context context) {
        final cp cpVarA = cp.a(context);
        if (cpVarA == null) {
            return null;
        }
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ap.1
            @Override // java.lang.Runnable
            public void run() {
                a aVarD = ap.d(context);
                if (aVarD != null) {
                    cpVarA.I(aVarD.a());
                    cpVarA.a(Boolean.valueOf(aVarD.b()));
                }
            }
        });
        String strS = cpVarA.S();
        Boolean boolT = cpVarA.T();
        if (de.a(strS) || boolT == null) {
            return null;
        }
        return new a(strS, boolT.booleanValue());
    }

    public static boolean a(Context context, String str) {
        if (b(context)) {
            return TextUtils.isEmpty(str) || com.huawei.openalliance.ad.ppskit.constant.aw.ex.equals(str);
        }
        return false;
    }

    public static boolean b(Context context) {
        return !com.huawei.openalliance.ad.ppskit.s.a(context).c();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static a d(Context context) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        b bVar = new b();
        Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
        intent.setPackage(com.huawei.openalliance.ad.ppskit.constant.aw.gJ);
        if (context.bindService(intent, bVar, 1)) {
            lw.a(f18300a, "bind ok");
            try {
                try {
                    IBinder iBinderA = bVar.a();
                    if (iBinderA == null) {
                        lw.a(f18300a, "binder is null, gaid is null, consume time:%d", Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
                        context.unbindService(bVar);
                        return null;
                    }
                    c cVar = new c(iBinderA);
                    a aVar = new a(cVar.a(), cVar.b());
                    lw.a(f18300a, "gaid: %s, consume time:%d", de.l(aVar.f18303a), Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis));
                    context.unbindService(bVar);
                    return aVar;
                } catch (Throwable unused) {
                    lw.d(f18300a, "bind gms service RemoteException");
                    return null;
                }
            } finally {
                context.unbindService(bVar);
            }
        }
        lw.a(f18300a, "bind failed");
        return null;
    }
}
