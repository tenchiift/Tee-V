package c;

import android.app.Notification;
import android.app.NotificationManager;
import android.graphics.BitmapFactory;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import androidx.browser.trusted.TrustedWebActivityService;
import androidx.lifecycle.s;
import h0.q;

/* JADX INFO: loaded from: classes.dex */
public interface b extends IInterface {

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final String f4702z = "android$support$customtabs$trusted$ITrustedWebActivityService".replace('$', '.');

    public static abstract class a extends Binder implements b {
        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this;
        }

        /* JADX WARN: Code duplicated, block: B:84:0x01bd A[PHI: r11
          0x01bd: PHI (r11v4 android.app.Notification) = (r11v3 android.app.Notification), (r11v5 android.app.Notification) binds: [B:80:0x01a8, B:82:0x01ba] A[DONT_GENERATE, DONT_INLINE]] */
        @Override // android.os.Binder
        public final boolean onTransact(int i10, Parcel parcel, Parcel parcel2, int i11) throws RemoteException {
            IInterface iInterfaceQueryLocalInterface;
            String str = b.f4702z;
            if (i10 >= 1 && i10 <= 16777215) {
                parcel.enforceInterface(str);
            }
            if (i10 == 1598968902) {
                parcel2.writeString(str);
                return true;
            }
            boolean zB = false;
            switch (i10) {
                case 2:
                    Bundle bundle = (Bundle) (parcel.readInt() != 0 ? Bundle.CREATOR.createFromParcel(parcel) : null);
                    TrustedWebActivityService.a aVar = (TrustedWebActivityService.a) this;
                    aVar.U0();
                    s.i(bundle, "android.support.customtabs.trusted.PLATFORM_TAG");
                    s.i(bundle, "android.support.customtabs.trusted.PLATFORM_ID");
                    s.i(bundle, "android.support.customtabs.trusted.NOTIFICATION");
                    s.i(bundle, "android.support.customtabs.trusted.CHANNEL_NAME");
                    String string = bundle.getString("android.support.customtabs.trusted.PLATFORM_TAG");
                    int i12 = bundle.getInt("android.support.customtabs.trusted.PLATFORM_ID");
                    Notification notificationA = (Notification) bundle.getParcelable("android.support.customtabs.trusted.NOTIFICATION");
                    String string2 = bundle.getString("android.support.customtabs.trusted.CHANNEL_NAME");
                    TrustedWebActivityService trustedWebActivityService = TrustedWebActivityService.this;
                    if (trustedWebActivityService.f2197a == null) {
                        throw new IllegalStateException("TrustedWebActivityService has not been properly initialized. Did onCreate() call super.onCreate()?");
                    }
                    if (new q(trustedWebActivityService).a()) {
                        if (Build.VERSION.SDK_INT >= 26) {
                            String strA = TrustedWebActivityService.a(string2);
                            notificationA = t.b.a(trustedWebActivityService, trustedWebActivityService.f2197a, notificationA, strA, string2);
                            if (t.b.b(trustedWebActivityService.f2197a, strA)) {
                                trustedWebActivityService.f2197a.notify(string, i12, notificationA);
                                zB = true;
                            }
                        } else {
                            trustedWebActivityService.f2197a.notify(string, i12, notificationA);
                            zB = true;
                        }
                    }
                    Bundle bundle2 = new Bundle();
                    bundle2.putBoolean("android.support.customtabs.trusted.NOTIFICATION_SUCCESS", zB);
                    parcel2.writeNoException();
                    parcel2.writeInt(1);
                    bundle2.writeToParcel(parcel2, 1);
                    return true;
                case 3:
                    Bundle bundle3 = (Bundle) (parcel.readInt() != 0 ? Bundle.CREATOR.createFromParcel(parcel) : null);
                    TrustedWebActivityService.a aVar2 = (TrustedWebActivityService.a) this;
                    aVar2.U0();
                    s.i(bundle3, "android.support.customtabs.trusted.PLATFORM_TAG");
                    s.i(bundle3, "android.support.customtabs.trusted.PLATFORM_ID");
                    String string3 = bundle3.getString("android.support.customtabs.trusted.PLATFORM_TAG");
                    int i13 = bundle3.getInt("android.support.customtabs.trusted.PLATFORM_ID");
                    NotificationManager notificationManager = TrustedWebActivityService.this.f2197a;
                    if (notificationManager == null) {
                        throw new IllegalStateException("TrustedWebActivityService has not been properly initialized. Did onCreate() call super.onCreate()?");
                    }
                    notificationManager.cancel(string3, i13);
                    parcel2.writeNoException();
                    return true;
                case 4:
                    TrustedWebActivityService.a aVar3 = (TrustedWebActivityService.a) this;
                    aVar3.U0();
                    int iC = TrustedWebActivityService.this.c();
                    parcel2.writeNoException();
                    parcel2.writeInt(iC);
                    return true;
                case 5:
                    TrustedWebActivityService.a aVar4 = (TrustedWebActivityService.a) this;
                    aVar4.U0();
                    NotificationManager notificationManager2 = TrustedWebActivityService.this.f2197a;
                    if (notificationManager2 == null) {
                        throw new IllegalStateException("TrustedWebActivityService has not been properly initialized. Did onCreate() call super.onCreate()?");
                    }
                    if (Build.VERSION.SDK_INT < 23) {
                        throw new IllegalStateException("onGetActiveNotifications cannot be called pre-M.");
                    }
                    Parcelable[] parcelableArrA = t.a.a(notificationManager2);
                    Bundle bundle4 = new Bundle();
                    bundle4.putParcelableArray("android.support.customtabs.trusted.ACTIVE_NOTIFICATIONS", parcelableArrA);
                    parcel2.writeNoException();
                    parcel2.writeInt(1);
                    bundle4.writeToParcel(parcel2, 1);
                    return true;
                case 6:
                    Bundle bundle5 = (Bundle) (parcel.readInt() != 0 ? Bundle.CREATOR.createFromParcel(parcel) : null);
                    TrustedWebActivityService.a aVar5 = (TrustedWebActivityService.a) this;
                    aVar5.U0();
                    s.i(bundle5, "android.support.customtabs.trusted.CHANNEL_NAME");
                    String string4 = bundle5.getString("android.support.customtabs.trusted.CHANNEL_NAME");
                    TrustedWebActivityService trustedWebActivityService2 = TrustedWebActivityService.this;
                    if (trustedWebActivityService2.f2197a == null) {
                        throw new IllegalStateException("TrustedWebActivityService has not been properly initialized. Did onCreate() call super.onCreate()?");
                    }
                    if (new q(trustedWebActivityService2).a()) {
                        zB = Build.VERSION.SDK_INT < 26 ? true : t.b.b(trustedWebActivityService2.f2197a, TrustedWebActivityService.a(string4));
                    }
                    Bundle bundle6 = new Bundle();
                    bundle6.putBoolean("android.support.customtabs.trusted.NOTIFICATION_SUCCESS", zB);
                    parcel2.writeNoException();
                    parcel2.writeInt(1);
                    bundle6.writeToParcel(parcel2, 1);
                    return true;
                case 7:
                    TrustedWebActivityService.a aVar6 = (TrustedWebActivityService.a) this;
                    aVar6.U0();
                    TrustedWebActivityService trustedWebActivityService3 = TrustedWebActivityService.this;
                    int iC2 = trustedWebActivityService3.c();
                    Bundle bundle7 = new Bundle();
                    if (iC2 != -1) {
                        bundle7.putParcelable("android.support.customtabs.trusted.SMALL_ICON_BITMAP", BitmapFactory.decodeResource(trustedWebActivityService3.getResources(), iC2));
                    }
                    parcel2.writeNoException();
                    parcel2.writeInt(1);
                    bundle7.writeToParcel(parcel2, 1);
                    return true;
                case 8:
                default:
                    return super.onTransact(i10, parcel, parcel2, i11);
                case 9:
                    parcel.readString();
                    IBinder strongBinder = parcel.readStrongBinder();
                    ((TrustedWebActivityService.a) this).U0();
                    if (strongBinder != null && (iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface(c.a.f4701y)) != null && (iInterfaceQueryLocalInterface instanceof c.a)) {
                    }
                    parcel2.writeNoException();
                    parcel2.writeInt(0);
                    return true;
            }
        }
    }
}
