package n;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.AssetManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.view.LayoutInflater;

/* JADX INFO: loaded from: classes.dex */
public final class c extends ContextWrapper {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static Configuration f28509f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f28510a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Resources.Theme f28511b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public LayoutInflater f28512c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Configuration f28513d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Resources f28514e;

    public c() {
        super(null);
    }

    public c(Context context, int i10) {
        super(context);
        this.f28510a = i10;
    }

    public final void a(Configuration configuration) {
        if (this.f28514e != null) {
            throw new IllegalStateException("getResources() or getAssets() has already been called");
        }
        if (this.f28513d != null) {
            throw new IllegalStateException("Override configuration has already been set");
        }
        this.f28513d = new Configuration(configuration);
    }

    @Override // android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        super.attachBaseContext(context);
    }

    public final void b() {
        if (this.f28511b == null) {
            this.f28511b = getResources().newTheme();
            Resources.Theme theme = getBaseContext().getTheme();
            if (theme != null) {
                this.f28511b.setTo(theme);
            }
        }
        this.f28511b.applyStyle(this.f28510a, true);
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final AssetManager getAssets() {
        return getResources().getAssets();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0032  */
    @Override // android.content.ContextWrapper, android.content.Context
    public final Resources getResources() {
        if (this.f28514e == null) {
            Configuration configuration = this.f28513d;
            if (configuration == null) {
                this.f28514e = super.getResources();
            } else {
                if (Build.VERSION.SDK_INT >= 26) {
                    if (f28509f == null) {
                        Configuration configuration2 = new Configuration();
                        configuration2.fontScale = 0.0f;
                        f28509f = configuration2;
                    }
                    if (configuration.equals(f28509f)) {
                        this.f28514e = super.getResources();
                    }
                }
                this.f28514e = createConfigurationContext(this.f28513d).getResources();
            }
        }
        return this.f28514e;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final Object getSystemService(String str) {
        if (!"layout_inflater".equals(str)) {
            return getBaseContext().getSystemService(str);
        }
        if (this.f28512c == null) {
            this.f28512c = LayoutInflater.from(getBaseContext()).cloneInContext(this);
        }
        return this.f28512c;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final Resources.Theme getTheme() {
        Resources.Theme theme = this.f28511b;
        if (theme != null) {
            return theme;
        }
        if (this.f28510a == 0) {
            this.f28510a = 2132018198;
        }
        b();
        return this.f28511b;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public final void setTheme(int i10) {
        if (this.f28510a != i10) {
            this.f28510a = i10;
            b();
        }
    }
}
