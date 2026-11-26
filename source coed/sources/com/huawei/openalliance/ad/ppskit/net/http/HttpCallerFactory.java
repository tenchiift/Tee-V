package com.huawei.openalliance.ad.ppskit.net.http;

import android.content.Context;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;

/* JADX INFO: loaded from: classes3.dex */
abstract class HttpCallerFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17052a = "HttpCallerFactory";

    private static g a(Context context) {
        try {
            if (!ay.g()) {
                return null;
            }
            lw.b(f17052a, "create OkHttpCaller");
            return new OkHttpCaller(context);
        } catch (RuntimeException e10) {
            r.h(e10, "createOkHttpCaller RuntimeException:", f17052a);
            return null;
        } catch (Throwable th2) {
            q.e("createOkHttpCaller Exception:", f17052a, th2);
            return null;
        }
    }

    public static g a(Context context, int i10) {
        g iVar = i10 == 2 ? new i(context) : null;
        if (i10 == 1) {
            iVar = a(context);
        }
        if (iVar != null) {
            return iVar;
        }
        lw.b(f17052a, "create HttpUrlConnectionCaller");
        return new f(context);
    }
}
