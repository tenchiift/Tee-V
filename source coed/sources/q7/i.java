package q7;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.Signature;
import android.util.Log;
import javax.annotation.Nullable;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Nullable
    public static i f31445a;

    public static void a(Context context) {
        t7.g.f(context);
        synchronized (i.class) {
            try {
                if (f31445a == null) {
                    v.a(context);
                    i iVar = new i();
                    context.getApplicationContext();
                    f31445a = iVar;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public static final boolean b(PackageInfo packageInfo) {
        if (packageInfo == null || packageInfo.signatures == null) {
            return false;
        }
        r[] rVarArr = u.f31455a;
        Signature[] signatureArr = packageInfo.signatures;
        r rVar = null;
        if (signatureArr != null) {
            if (signatureArr.length != 1) {
                Log.w("GoogleSignatureVerifier", "Package has more than one signature.");
            } else {
                s sVar = new s(packageInfo.signatures[0].toByteArray());
                for (int i10 = 0; i10 < rVarArr.length; i10++) {
                    if (rVarArr[i10].equals(sVar)) {
                        rVar = rVarArr[i10];
                        break;
                    }
                }
            }
        }
        return rVar != null;
    }
}
