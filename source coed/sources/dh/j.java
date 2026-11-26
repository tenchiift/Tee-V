package dh;

import ag.g0;
import ah.e2;
import android.app.Activity;
import android.content.pm.PackageManager;
import cc.n;
import java.lang.reflect.Field;
import java.lang.reflect.Proxy;
import kg.v0;
import og.a0;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f21852a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f21853b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public n f21854c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f21855d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public n f21856e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21857f;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public j f21858a;

        public e a() {
            return null;
        }

        public boolean b() {
            return false;
        }

        public void c() {
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f21859a;

        public b(Activity activity) {
            this.f21859a = activity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                ((BaseTopLevelActivity) this.f21859a).m();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public final boolean a() {
        if (!this.f21855d || studio.scillarium.ottnavigator.a.f33453f || e()) {
            return false;
        }
        e eVar = (e) this.f21854c.getValue();
        if ((eVar != null && eVar.f21838c) || ((a) this.f21856e.getValue()).b() || !v0.a.j || !vf.a.f35506b) {
            return false;
        }
        a0 a0Var = a0.f29882a;
        return a0.e();
    }

    public final int b() {
        n nVar = this.f21854c;
        if (!this.f21855d || studio.scillarium.ottnavigator.a.f33453f) {
            return 4;
        }
        e eVar = (e) nVar.getValue();
        if (eVar != null && eVar.f21836a) {
            return 2;
        }
        e eVar2 = (e) nVar.getValue();
        if (eVar2 == null || !eVar2.f21837b) {
            return ((a) this.f21856e.getValue()).b() ? 2 : -1;
        }
        return 3;
    }

    public final String c() {
        int iB = b();
        String[] strArr = k.f36809a;
        if (iB == 2) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_purchase);
            ah.a.f(24949465022464L, strArr);
            return string;
        }
        if (iB == 4) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_enabled);
            ah.a.f(25013889531904L, strArr);
            return string2;
        }
        if (iB == 3) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_subscription);
            ah.a.f(25078314041344L, strArr);
            return string3;
        }
        if (iB == -1) {
            studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_unknown);
            ah.a.f(25142738550784L, strArr);
            return string4;
        }
        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium_source_unknown);
        ah.a.f(25207163060224L, strArr);
        return string5;
    }

    public final boolean d() {
        return !this.f21855d || studio.scillarium.ottnavigator.a.f33453f || e() || ((a) this.f21856e.getValue()).b();
    }

    public final boolean e() {
        e eVar;
        n nVar = this.f21854c;
        e eVar2 = (e) nVar.getValue();
        return (eVar2 != null && eVar2.f21836a) || ((eVar = (e) nVar.getValue()) != null && eVar.f21837b);
    }

    public final void f() {
        ((a) this.f21856e.getValue()).c();
        Integer num = vh.k.f35911a;
        try {
            PackageManager packageManager = studio.scillarium.ottnavigator.b.f33462g.getPackageManager();
            Field declaredField = packageManager.getClass().getDeclaredField(("1" + "cmp3".charAt(1) + Character.toUpperCase("cmp3".charAt(2)) + Character.toUpperCase("cmp3".charAt(1))).substring(1));
            declaredField.setAccessible(true);
            Object obj = declaredField.get(packageManager);
            if (obj == null || !Proxy.isProxyClass(obj.getClass())) {
                return;
            }
            e2.f761a.getClass();
            e2.g();
        } catch (Exception unused) {
        }
    }

    public final synchronized void g() {
        this.f21852a = a();
        this.f21857f = true;
        e2.f(e2.f761a, new i(this, 0));
    }
}
