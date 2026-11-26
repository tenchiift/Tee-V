package androidx.appcompat.widget;

import android.content.Context;
import android.view.View;
import android.view.Window;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final androidx.appcompat.view.menu.a f2154a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ v0 f2155b;

    public u0(v0 v0Var) {
        this.f2155b = v0Var;
        Context context = v0Var.f2156a.getContext();
        CharSequence charSequence = v0Var.f2163h;
        androidx.appcompat.view.menu.a aVar = new androidx.appcompat.view.menu.a();
        aVar.f1528e = 4096;
        aVar.f1530g = 4096;
        aVar.f1534l = null;
        aVar.f1535m = null;
        aVar.f1536n = false;
        aVar.f1537o = false;
        aVar.f1538p = 16;
        aVar.f1532i = context;
        aVar.f1524a = charSequence;
        this.f2154a = aVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        v0 v0Var = this.f2155b;
        Window.Callback callback = v0Var.f2165k;
        if (callback == null || !v0Var.f2166l) {
            return;
        }
        callback.onMenuItemSelected(0, this.f2154a);
    }
}
