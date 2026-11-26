package com.huawei.hms.ads;

import android.content.Context;
import android.os.IBinder;
import android.util.Log;
import com.huawei.hms.ads.dynamic.DynamicModule;
import com.huawei.hms.ads.uiengine.IRemoteCreator;
import com.huawei.hms.ads.uiengine.d;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class g {
    private static String B = null;
    private static d C = null;
    private static final String Code = "RemoteSdkInitializer";
    private static volatile Context I = null;
    private static final List<String> S;
    private static final String V = "adsuiengine";
    private static IRemoteCreator Z;

    static {
        ArrayList arrayList = new ArrayList();
        S = arrayList;
        arrayList.add("com.huawei.intelligent");
    }

    public static synchronized IRemoteCreator Code(Context context) {
        ex.V(Code, "newCreator: ");
        if (Z != null) {
            ex.V(Code, "newCreator: mRemoteCreator != null return");
            return Z;
        }
        try {
            Context contextV = V(context);
            if (contextV == null) {
                Log.i(Code, "newCreator: remoteContext= null");
                return null;
            }
            IRemoteCreator iRemoteCreatorCode = IRemoteCreator.b.Code((IBinder) contextV.getClassLoader().loadClass("com.huawei.hms.ads.uiengine.remote.RemoteCreator").newInstance());
            Z = iRemoteCreatorCode;
            B = iRemoteCreatorCode.getVersion();
            Z.setGlobalUtil(com.huawei.openalliance.ad.inter.e.Code(context));
            Z.setSdkInfo(com.huawei.openalliance.ad.utils.d.d(context).intValue(), com.huawei.hms.ads.base.a.B, null);
            C = Z.getUiEngineUtil();
            Log.i(Code, "newRemoteContext: mRemoteCreator :" + Z);
            return Z;
        } catch (Throwable th2) {
            ex.Z(Code, "newCreator failed " + th2.getLocalizedMessage());
        }
    }

    public static synchronized String Code() {
        return B;
    }

    private static Integer I(Context context) {
        return Integer.valueOf(S.contains(context.getPackageName()) ? 2 : 1);
    }

    private static Context V(Context context) {
        ex.V(Code, "newRemoteContext: ");
        if (I != null) {
            return I;
        }
        try {
            I = DynamicModule.load(context, I(context), V).getModuleContext();
        } catch (Throwable th2) {
            ex.Z(Code, "newRemoteContext failed: " + th2.getLocalizedMessage());
        }
        return I;
    }

    public static d V() {
        return C;
    }
}
