package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.SuppressLint;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.zw;
import java.security.MessageDigest;

/* JADX INFO: loaded from: classes3.dex */
public class cg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18498a = "OIdentifierManager";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static String f18499b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static String f18500c = "";

    public static String a(final Context context) {
        Intent intent = new Intent("action.com.heytap.openid.OPEN_ID_SERVICE");
        intent.setComponent(new ComponentName("com.heytap.openid", "com.heytap.openid.IdentifyService"));
        try {
            if (!context.bindService(intent, new ServiceConnection() { // from class: com.huawei.openalliance.ad.ppskit.utils.cg.1
                @Override // android.content.ServiceConnection
                public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                    lw.b(cg.f18498a, "HeyTap IdentifyService connected");
                    try {
                        String strB = cg.b(context, iBinder);
                        if (strB == null || strB.length() == 0) {
                            lw.c(cg.f18498a, "HeyTap OUID get failed");
                        } else {
                            String unused = cg.f18500c = strB;
                        }
                        try {
                            context.unbindService(this);
                        } catch (Throwable th2) {
                            lw.c(cg.f18498a, "HeyTap IdentifyService, unbind service error: %s", th2.getClass().getSimpleName());
                        }
                    } catch (Throwable th3) {
                        try {
                            lw.c(cg.f18498a, "HeyTap IdentifyService, bind service error: %s", th3.getClass().getSimpleName());
                            try {
                                context.unbindService(this);
                            } catch (Throwable th4) {
                                lw.c(cg.f18498a, "HeyTap IdentifyService, unbind service error: %s", th4.getClass().getSimpleName());
                            }
                        } catch (Throwable th5) {
                            try {
                                context.unbindService(this);
                            } catch (Throwable th6) {
                                lw.c(cg.f18498a, "HeyTap IdentifyService, unbind service error: %s", th6.getClass().getSimpleName());
                            }
                            throw th5;
                        }
                    }
                }

                @Override // android.content.ServiceConnection
                public void onServiceDisconnected(ComponentName componentName) {
                    lw.b(cg.f18498a, "HeyTap IdentifyService disconnected");
                }
            }, 1)) {
                lw.c(f18498a, "HeyTap IdentifyService bind failed");
            }
        } catch (Throwable th2) {
            lw.c(f18498a, "get oaid error: %s", th2.getClass().getSimpleName());
        }
        return f18500c;
    }

    private static String a(IBinder iBinder, String str, String str2) {
        try {
            zw zwVar = (zw) zw.a.class.getDeclaredMethod("a", IBinder.class).invoke(null, iBinder);
            if (zwVar == null) {
                lw.c(f18498a, "IOpenID is null");
            }
            return zwVar.a(str, str2, "OUID");
        } catch (Throwable th2) {
            lw.c(f18498a, "getSerId error: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    @SuppressLint({"PackageManagerGetSignatures"})
    public static String b(Context context, IBinder iBinder) {
        String packageName = context.getPackageName();
        if (f18499b == null) {
            try {
                byte[] bArrDigest = MessageDigest.getInstance("SHA1").digest(context.getPackageManager().getPackageInfo(packageName, 64).signatures[0].toByteArray());
                StringBuilder sb2 = new StringBuilder();
                for (byte b10 : bArrDigest) {
                    sb2.append(Integer.toHexString((b10 & 255) | 256).substring(1, 3));
                }
                String string = sb2.toString();
                f18499b = string;
                return a(iBinder, packageName, string);
            } catch (Throwable unused) {
                lw.c(f18498a, "realGetOUID ex.");
            }
        }
        return a(iBinder, packageName, f18499b);
    }
}
