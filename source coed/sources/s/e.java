package s;

import android.app.ActivityOptions;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.text.TextUtils;
import android.util.SparseArray;
import com.google.android.gms.common.api.internal.n;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Intent f32310a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Bundle f32311b;

    public static class a {
        public static ActivityOptions a() {
            return ActivityOptions.makeBasic();
        }
    }

    public static class b {
        public static String a() {
            LocaleList adjustedDefault = LocaleList.getAdjustedDefault();
            if (adjustedDefault.size() > 0) {
                return adjustedDefault.get(0).toLanguageTag();
            }
            return null;
        }
    }

    public static class c {
        public static void a(ActivityOptions activityOptions) {
            activityOptions.setShareIdentityEnabled(false);
        }
    }

    public static class d {
        public static void a(ActivityOptions activityOptions, boolean z10) {
            activityOptions.setAllowPassThroughOnTouchOutside(z10);
        }
    }

    /* JADX INFO: renamed from: s.e$e, reason: collision with other inner class name */
    public static final class C0334e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Intent f32312a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final n f32313b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ActivityOptions f32314c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public SparseArray<Bundle> f32315d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Bundle f32316e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f32317f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f32318g;

        public C0334e() {
            this.f32312a = new Intent("android.intent.action.VIEW");
            this.f32313b = new n();
            this.f32317f = 0;
            this.f32318g = true;
        }

        public C0334e(i iVar) {
            Intent intent = new Intent("android.intent.action.VIEW");
            this.f32312a = intent;
            this.f32313b = new n();
            this.f32317f = 0;
            this.f32318g = true;
            if (iVar != null) {
                intent.setPackage(iVar.f32325c.getPackageName());
                s.c cVar = iVar.f32324b;
                Bundle bundle = new Bundle();
                bundle.putBinder("android.support.customtabs.extra.SESSION", cVar);
                intent.putExtras(bundle);
            }
        }

        public final e a() {
            Intent intent = this.f32312a;
            if (!intent.hasExtra("android.support.customtabs.extra.SESSION")) {
                Bundle bundle = new Bundle();
                bundle.putBinder("android.support.customtabs.extra.SESSION", null);
                intent.putExtras(bundle);
            }
            intent.putExtra("android.support.customtabs.extra.EXTRA_ENABLE_INSTANT_APPS", this.f32318g);
            this.f32313b.getClass();
            intent.putExtras(new Bundle());
            Bundle bundle2 = this.f32316e;
            if (bundle2 != null) {
                intent.putExtras(bundle2);
            }
            if (this.f32315d != null) {
                Bundle bundle3 = new Bundle();
                bundle3.putSparseParcelableArray("androidx.browser.customtabs.extra.COLOR_SCHEME_PARAMS", this.f32315d);
                intent.putExtras(bundle3);
            }
            intent.putExtra("androidx.browser.customtabs.extra.SHARE_STATE", this.f32317f);
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 24) {
                String strA = b.a();
                if (!TextUtils.isEmpty(strA)) {
                    Bundle bundleExtra = intent.hasExtra("com.android.browser.headers") ? intent.getBundleExtra("com.android.browser.headers") : new Bundle();
                    if (!bundleExtra.containsKey("Accept-Language")) {
                        bundleExtra.putString("Accept-Language", strA);
                        intent.putExtra("com.android.browser.headers", bundleExtra);
                    }
                }
            }
            if (i10 >= 34) {
                if (this.f32314c == null) {
                    this.f32314c = a.a();
                }
                c.a(this.f32314c);
            }
            if (i10 >= 36) {
                if (this.f32314c == null) {
                    this.f32314c = a.a();
                }
                d.a(this.f32314c, !intent.getBooleanExtra("androidx.browser.customtabs.extra.DISABLE_BACKGROUND_INTERACTION", false));
            }
            ActivityOptions activityOptions = this.f32314c;
            return new e(intent, activityOptions != null ? activityOptions.toBundle() : null);
        }

        public final void b(int i10) {
            if (i10 < 0 || i10 > 2) {
                throw new IllegalArgumentException("Invalid value for the shareState argument");
            }
            this.f32317f = i10;
            Intent intent = this.f32312a;
            if (i10 == 1) {
                intent.putExtra("android.support.customtabs.extra.SHARE_MENU_ITEM", true);
            } else if (i10 == 2) {
                intent.putExtra("android.support.customtabs.extra.SHARE_MENU_ITEM", false);
            } else {
                intent.removeExtra("android.support.customtabs.extra.SHARE_MENU_ITEM");
            }
        }
    }

    public e(Intent intent, Bundle bundle) {
        this.f32310a = intent;
        this.f32311b = bundle;
    }
}
