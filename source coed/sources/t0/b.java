package t0;

import android.content.Context;
import android.util.Log;
import android.view.View;
import androidx.mediarouter.app.MediaRouteActionProvider;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f33868a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public androidx.appcompat.view.menu.j.a f33869b;

    public b(Context context) {
        this.f33868a = context;
    }

    public boolean a() {
        return false;
    }

    public boolean b() {
        return true;
    }

    public abstract View c();

    public View d(androidx.appcompat.view.menu.j jVar) {
        return c();
    }

    public boolean e() {
        return false;
    }

    public void f(androidx.appcompat.view.menu.s sVar) {
    }

    public boolean g() {
        return this instanceof MediaRouteActionProvider;
    }

    public void h(androidx.appcompat.view.menu.j.a aVar) {
        if (this.f33869b != null) {
            Log.w("ActionProvider(support)", "setVisibilityListener: Setting a new ActionProvider.VisibilityListener when one is already set. Are you reusing this " + getClass().getSimpleName() + " instance while it is still in use somewhere else?");
        }
        this.f33869b = aVar;
    }
}
