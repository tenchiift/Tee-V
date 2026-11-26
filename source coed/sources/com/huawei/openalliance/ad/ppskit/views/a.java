package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f19564f = 18;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f19565g = 28;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Drawable f19569d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Context f19571h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected C0174a f19566a = new C0174a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected C0174a f19567b = new C0174a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected C0174a f19568c = new C0174a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected C0174a f19570e = new C0174a();

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.a$1, reason: invalid class name */
    public static /* synthetic */ class AnonymousClass1 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f19572a;

        static {
            int[] iArr = new int[AppStatus.values().length];
            f19572a = iArr;
            try {
                iArr[AppStatus.PAUSE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f19572a[AppStatus.DOWNLOADING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f19572a[AppStatus.INSTALLING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f19572a[AppStatus.INSTALLED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f19572a[AppStatus.DOWNLOAD.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f19572a[AppStatus.INSTALL.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
        }
    }

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.views.a$a, reason: collision with other inner class name */
    public static class C0174a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        protected Drawable f19573a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        protected int f19574b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        protected int f19575c = 12;

        public Drawable a() {
            return this.f19573a;
        }

        public void a(int i10) {
            this.f19574b = i10;
        }

        public void a(Drawable drawable) {
            this.f19573a = drawable;
        }

        public int b() {
            return this.f19574b;
        }

        public void b(int i10) {
            this.f19575c = i10;
        }

        public int c() {
            return this.f19575c;
        }
    }

    public a(Context context) {
        this.f19571h = context;
        this.f19566a.f19573a = context.getResources().getDrawable(R.drawable.hiad_app_down_btn_normal);
        this.f19566a.f19574b = context.getResources().getColor(R.color.hiad_down_normal_text);
        this.f19567b.a(a(context, R.drawable.hiad_app_down_btn_processing));
        this.f19567b.a(context.getResources().getColor(R.color.hiad_app_down_processing_text));
        this.f19570e.a(context.getResources().getDrawable(R.drawable.hiad_app_down_btn_installing));
        this.f19570e.a(context.getResources().getColor(R.color.hiad_app_down_installing_text));
        this.f19568c.a(context.getResources().getDrawable(R.drawable.hiad_linked_app_down_btn_installing));
        this.f19568c.a(context.getResources().getColor(R.color.hiad_emui_white));
        this.f19569d = context.getResources().getDrawable(R.drawable.hiad_app_down_cancel_btn);
    }

    public Drawable a(Context context, int i10) {
        Drawable drawable = context.getResources().getDrawable(i10);
        if (Build.VERSION.SDK_INT >= 23 && TextUtils.getLayoutDirectionFromLocale(Locale.getDefault()) == 1) {
            drawable.setLayoutDirection(1);
        }
        return drawable;
    }

    public C0174a a() {
        return this.f19566a;
    }

    public C0174a a(Context context, AppStatus appStatus) {
        if (appStatus == null) {
            return a();
        }
        int i10 = AnonymousClass1.f19572a[appStatus.ordinal()];
        if (i10 == 1 || i10 == 2) {
            return this.f19567b;
        }
        return i10 != 3 ? a() : this.f19570e;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0027  */
    public C0174a a(Context context, AppStatus appStatus, int i10) {
        C0174a c0174aA;
        if (appStatus == null) {
            return a();
        }
        if (i10 != 11) {
            c0174aA = null;
        } else {
            int i11 = AnonymousClass1.f19572a[appStatus.ordinal()];
            if (i11 == 1 || i11 == 2) {
                c0174aA = a();
            } else if (i11 != 3) {
                c0174aA = null;
            } else {
                c0174aA = d();
            }
        }
        return c0174aA == null ? a(context, appStatus) : c0174aA;
    }

    public void a(Drawable drawable) {
        this.f19569d = drawable;
    }

    public void a(C0174a c0174a) {
        this.f19566a = c0174a;
    }

    public C0174a b() {
        return this.f19567b;
    }

    public void b(C0174a c0174a) {
        this.f19567b = c0174a;
    }

    public C0174a c() {
        return this.f19570e;
    }

    public void c(C0174a c0174a) {
        this.f19570e = c0174a;
    }

    public C0174a d() {
        return this.f19568c;
    }

    public Drawable e() {
        return this.f19569d;
    }

    public int f() {
        return ay.h(this.f19571h) ? 28 : 18;
    }
}
