package androidx.appcompat.app;

import android.app.LocaleManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.view.View;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.util.ArrayDeque;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c f1423a = new c(new d());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f1424b = -100;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static p0.f f1425c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static p0.f f1426d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static Boolean f1427e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f1428f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final v.b<WeakReference<k>> f1429g = new v.b<>(0);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Object f1430h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object f1431i = new Object();

    public static class a {
        public static LocaleList a(String str) {
            return LocaleList.forLanguageTags(str);
        }
    }

    public static class b {
        public static LocaleList a(Object obj) {
            return ((LocaleManager) obj).getApplicationLocales();
        }

        public static void b(Object obj, LocaleList localeList) {
            ((LocaleManager) obj).setApplicationLocales(localeList);
        }
    }

    public static class c implements Executor {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f1432a = new Object();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayDeque f1433b = new ArrayDeque();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final d f1434c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Runnable f1435d;

        public c(d dVar) {
            this.f1434c = dVar;
        }

        public final void a() {
            synchronized (this.f1432a) {
                try {
                    Runnable runnable = (Runnable) this.f1433b.poll();
                    this.f1435d = runnable;
                    if (runnable != null) {
                        this.f1434c.execute(runnable);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            synchronized (this.f1432a) {
                try {
                    this.f1433b.add(new l(0, this, runnable));
                    if (this.f1435d == null) {
                        a();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public static class d implements Executor {
        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            new Thread(runnable).start();
        }
    }

    public static boolean h(Context context) {
        if (f1427e == null) {
            try {
                int i10 = AppLocalesMetadataHolderService.f1361a;
                Bundle bundle = context.getPackageManager().getServiceInfo(new ComponentName(context, (Class<?>) AppLocalesMetadataHolderService.class), Build.VERSION.SDK_INT >= 24 ? AppLocalesMetadataHolderService.a.a() | 128 : 640).metaData;
                if (bundle != null) {
                    f1427e = Boolean.valueOf(bundle.getBoolean("autoStoreLocales"));
                }
            } catch (PackageManager.NameNotFoundException unused) {
                f1427e = Boolean.FALSE;
            }
        }
        return f1427e.booleanValue();
    }

    public static void l(k kVar) {
        synchronized (f1430h) {
            try {
                v.b<WeakReference<k>> bVar = f1429g;
                bVar.getClass();
                v.b.a aVar = new v.b.a();
                while (aVar.hasNext()) {
                    k kVar2 = (k) ((WeakReference) aVar.next()).get();
                    if (kVar2 == kVar || kVar2 == null) {
                        aVar.remove();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public abstract void c(View view, ViewGroup.LayoutParams layoutParams);

    public abstract <T extends View> T d(int i10);

    public Context e() {
        return null;
    }

    public abstract void f();

    public abstract void g();

    public abstract void i();

    public abstract void j();

    public abstract void k();

    public abstract boolean m(int i10);

    public abstract void n(int i10);

    public abstract void o(View view);

    public abstract void p(View view, ViewGroup.LayoutParams layoutParams);

    public abstract void q(CharSequence charSequence);
}
