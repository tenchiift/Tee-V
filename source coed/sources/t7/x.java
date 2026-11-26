package t7;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.view.View;
import com.google.android.gms.common.internal.zax;

/* JADX INFO: loaded from: classes.dex */
public final class x extends z7.c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final x f34385b = new x();

    public static View c(Context context, int i10, int i11) throws z7.c.a {
        x xVar = f34385b;
        try {
            zax zaxVar = new zax(1, i10, i11, null);
            return (View) z7.b.t1(((s) xVar.b(context)).U0(new z7.b(context), zaxVar));
        } catch (Exception e10) {
            StringBuilder sb2 = new StringBuilder(64);
            sb2.append("Could not get button with size ");
            sb2.append(i10);
            sb2.append(" and color ");
            sb2.append(i11);
            throw new z7.c.a(sb2.toString(), e10);
        }
    }

    @Override // z7.c
    public final s a(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.common.internal.ISignInButtonCreator");
        return iInterfaceQueryLocalInterface instanceof s ? (s) iInterfaceQueryLocalInterface : new s(iBinder, "com.google.android.gms.common.internal.ISignInButtonCreator");
    }
}
