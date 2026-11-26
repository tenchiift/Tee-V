package androidx.appcompat.view.menu;

import android.view.Display;
import com.huawei.openalliance.ad.ppskit.lw;
import com.unity3d.services.core.webview.bridge.IInvocationCallbackInvoker;
import com.unity3d.services.core.webview.bridge.Invocation;
import com.unity3d.services.core.webview.bridge.SharedInstances;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements IInvocationCallbackInvoker, d7.o.a, x5.i.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1681a;

    public /* synthetic */ r(int i10) {
        this.f1681a = i10;
    }

    public static /* synthetic */ boolean b(int i10) {
        if (i10 == 1 || i10 == 2) {
            return true;
        }
        if (i10 == 3 || i10 == 4) {
            return false;
        }
        throw null;
    }

    public static /* synthetic */ boolean c(int i10) {
        if (i10 == 1) {
            return true;
        }
        if (i10 == 2) {
            return false;
        }
        if (i10 == 3) {
            return true;
        }
        if (i10 == 4) {
            return false;
        }
        throw null;
    }

    public static float d(float f10, float f11, float f12, float f13) {
        return ((f10 - f11) * f12) + f13;
    }

    public static /* bridge */ /* synthetic */ Display.Mode e(Object obj) {
        return (Display.Mode) obj;
    }

    public static String f(int i10, String str) {
        return str + i10;
    }

    public static String g(long j, String str) {
        return str + j;
    }

    public static void h(RuntimeException runtimeException, String str, String str2) {
        lw.c(str2, str.concat(runtimeException.getClass().getSimpleName()));
    }

    public static void i(String str, String str2, ArrayList arrayList) {
        arrayList.add(new cc.j(str, str2));
    }

    @Override // x5.i.f
    public int a(Object obj) {
        return ((x5.e) obj).f36719a.startsWith("OMX.google") ? 1 : 0;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1681a) {
            case 6:
                bVar.b0();
                bVar.g0();
                bVar.m0();
                break;
            case 7:
                bVar.H();
                break;
            default:
                bVar.B();
                break;
        }
    }

    @Override // com.unity3d.services.core.webview.bridge.IInvocationCallbackInvoker
    public void invokeCallback(Invocation invocation) {
        SharedInstances.webViewAppInvocationCallbackInvoker$lambda$0(invocation);
    }
}
