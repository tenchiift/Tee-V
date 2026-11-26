package ag;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.PowerManager;
import android.os.StatFs;
import android.os.storage.StorageManager;
import java.io.IOException;
import java.util.ArrayList;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class p {
    public static boolean a(Context context) {
        Context applicationContext = context.getApplicationContext();
        try {
            if (Build.VERSION.SDK_INT < 30) {
                return new StatFs(context.getFilesDir().getAbsolutePath()).getAvailableBytes() / ((long) 1048576) > ((long) 100);
            }
            StorageManager storageManager = (StorageManager) context.getSystemService(StorageManager.class);
            if (storageManager != null) {
                UUID uuidForPath = storageManager.getUuidForPath(applicationContext.getFilesDir());
                long j = 1048576;
                long allocatableBytes = storageManager.getAllocatableBytes(uuidForPath) / j;
                if (allocatableBytes <= 500) {
                    if (allocatableBytes < 100) {
                        cc.n nVar = g0.f588c;
                        Integer num = 1;
                        long jDoubleValue = (long) (num.doubleValue() * 1000);
                        o oVar = new o(context);
                        if (jDoubleValue <= 0) {
                            ((Handler) g0.f588c.getValue()).post(oVar);
                            return false;
                        }
                        ((Handler) g0.f588c.getValue()).postDelayed(oVar, jDoubleValue);
                        return false;
                    }
                    try {
                        storageManager.allocateBytes(uuidForPath, allocatableBytes * j);
                        return true;
                    } catch (IOException unused) {
                        cc.n nVar2 = g0.f588c;
                    }
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
            return true;
        }
    }

    public static boolean b(studio.scillarium.ottnavigator.b bVar) {
        PowerManager powerManager = (PowerManager) bVar.getSystemService("power");
        if (powerManager == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            return powerManager.isDeviceIdleMode();
        }
        return !powerManager.isInteractive();
    }

    public static void c(Activity activity, String str, boolean z10, boolean z11, int i10) {
        if ((i10 & 2) != 0) {
            str = activity.getApplicationInfo().packageName;
        }
        int i11 = 0;
        if ((i10 & 4) != 0) {
            z10 = false;
        }
        if ((i10 & 8) != 0) {
            z11 = false;
        }
        boolean z12 = (i10 & 32) == 0;
        ArrayList arrayListV = dc.k.v(new String[]{(z12 || z10) ? androidx.appcompat.widget.y.e("market://details?id=", str) : null, (z12 || z11) ? androidx.appcompat.widget.y.e("appmarket://details?id=", str) : null, !z12 ? null : androidx.appcompat.widget.y.e("https://apps.rustore.ru/app/", str), (z12 || z10) ? androidx.appcompat.widget.y.e("https://play.google.com/store/apps/details?id=", str) : null});
        ArrayList arrayList = new ArrayList(dc.m.O(arrayListV));
        int size = arrayListV.size();
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayListV.get(i12);
            i12++;
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse((String) obj));
            intent.addFlags(1074266112);
            arrayList.add(intent);
        }
        int size2 = arrayList.size();
        while (i11 < size2) {
            Object obj2 = arrayList.get(i11);
            i11++;
            try {
                activity.startActivity((Intent) obj2);
                return;
            } catch (ActivityNotFoundException unused) {
            }
        }
    }
}
