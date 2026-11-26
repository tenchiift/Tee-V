package z7;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.IBinder;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.concurrent.atomic.AtomicBoolean;
import q7.h;
import t7.g;
import t7.s;

/* JADX INFO: loaded from: classes.dex */
public abstract class c<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public s f37382a;

    public static class a extends Exception {
    }

    public abstract s a(IBinder iBinder);

    public final T b(Context context) throws a {
        Context contextCreatePackageContext;
        if (this.f37382a == null) {
            g.f(context);
            AtomicBoolean atomicBoolean = h.f31443a;
            try {
                contextCreatePackageContext = context.createPackageContext(aw.gJ, 3);
            } catch (PackageManager.NameNotFoundException unused) {
                contextCreatePackageContext = null;
            }
            if (contextCreatePackageContext == null) {
                throw new a("Could not get remote context.");
            }
            try {
                this.f37382a = a((IBinder) contextCreatePackageContext.getClassLoader().loadClass("com.google.android.gms.common.ui.SignInButtonCreatorImpl").newInstance());
            } catch (ClassNotFoundException e10) {
                throw new a("Could not load creator class.", e10);
            } catch (IllegalAccessException e11) {
                throw new a("Could not access creator.", e11);
            } catch (InstantiationException e12) {
                throw new a("Could not instantiate creator.", e12);
            }
        }
        return (T) this.f37382a;
    }
}
