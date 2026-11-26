package com.google.android.gms.internal.cast;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import com.google.android.gms.dynamite.DynamiteModule;

/* JADX INFO: loaded from: classes.dex */
public final class a4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final o7.b f10897a = new o7.b("CastDynamiteModule");

    public static e7 a(Context context) throws j7.x {
        try {
            try {
                IBinder iBinder = (IBinder) DynamiteModule.a(context, DynamiteModule.f10863b, "com.google.android.gms.cast.framework.dynamite").f10873a.getClassLoader().loadClass("com.google.android.gms.cast.framework.internal.CastDynamiteModuleImpl").newInstance();
                if (iBinder == null) {
                    return null;
                }
                IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.framework.internal.ICastDynamiteModule");
                return iInterfaceQueryLocalInterface instanceof e7 ? (e7) iInterfaceQueryLocalInterface : new k6(iBinder, "com.google.android.gms.cast.framework.internal.ICastDynamiteModule");
            } catch (ClassNotFoundException e10) {
                e = e10;
                throw new DynamiteModule.a("Failed to instantiate module class: ".concat("com.google.android.gms.cast.framework.internal.CastDynamiteModuleImpl"), e);
            } catch (IllegalAccessException e11) {
                e = e11;
                throw new DynamiteModule.a("Failed to instantiate module class: ".concat("com.google.android.gms.cast.framework.internal.CastDynamiteModuleImpl"), e);
            } catch (InstantiationException e12) {
                e = e12;
                throw new DynamiteModule.a("Failed to instantiate module class: ".concat("com.google.android.gms.cast.framework.internal.CastDynamiteModuleImpl"), e);
            }
        } catch (DynamiteModule.a e13) {
            throw new j7.x(e13);
        }
    }
}
