package androidx.appcompat.app;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.app.UiModeManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.location.Location;
import android.location.LocationManager;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.LocaleList;
import android.os.PowerManager;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.ActionMode;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.KeyboardShortcutGroup;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.PopupWindow;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.AppCompatCheckedTextView;
import androidx.appcompat.widget.AppCompatEditText;
import androidx.appcompat.widget.AppCompatImageButton;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.appcompat.widget.AppCompatMultiAutoCompleteTextView;
import androidx.appcompat.widget.AppCompatRatingBar;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.appcompat.widget.AppCompatSpinner;
import androidx.appcompat.widget.AppCompatToggleButton;
import androidx.appcompat.widget.ContentFrameLayout;
import androidx.appcompat.widget.ViewStubCompat;
import androidx.appcompat.widget.b1;
import androidx.appcompat.widget.c1;
import cd.q0;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.device.MimeTypes;
import j$.util.Objects;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Calendar;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import t0.e0;
import t0.h0;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class AppCompatDelegateImpl extends androidx.appcompat.app.k implements androidx.appcompat.view.menu.h.a, LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public static final v.g<String, Integer> f1301i0 = new v.g();

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final int[] f1302j0 = {R.attr.windowBackground};

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final boolean f1303k0 = !"robolectric".equals(Build.FINGERPRINT);
    public boolean A;
    public ViewGroup B;
    public TextView C;
    public View D;
    public boolean E;
    public boolean F;
    public boolean G;
    public boolean H;
    public boolean I;
    public boolean J;
    public boolean K;
    public boolean L;
    public m[] M;
    public m N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public boolean R;
    public Configuration S;
    public final int T;
    public int U;
    public int V;
    public boolean W;
    public l X;
    public j Y;
    public boolean Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f1304a0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f1306c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public Rect f1307d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Rect f1308e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public x f1309f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public OnBackInvokedDispatcher f1310g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public OnBackInvokedCallback f1311h0;
    public final Object j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Context f1312k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Window f1313l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i f1314m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Object f1315n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public androidx.appcompat.app.a f1316o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public n.f f1317p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f1318q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public androidx.appcompat.widget.v f1319r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public c f1320s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public n f1321t;
    public n.a u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ActionBarContextView f1322v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public PopupWindow f1323w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public o f1324x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public p0 f1325y = null;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final boolean f1326z = true;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final a f1305b0 = new a();

    public class ListMenuDecorView extends ContentFrameLayout {
        public ListMenuDecorView(n.c cVar) {
            super(cVar, null);
        }

        @Override // android.view.ViewGroup, android.view.View
        public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
            return AppCompatDelegateImpl.this.y(keyEvent) || super.dispatchKeyEvent(keyEvent);
        }

        @Override // android.view.ViewGroup
        public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                int x2 = (int) motionEvent.getX();
                int y8 = (int) motionEvent.getY();
                if (x2 < -5 || y8 < -5 || x2 > getWidth() + 5 || y8 > getHeight() + 5) {
                    AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
                    appCompatDelegateImpl.w(appCompatDelegateImpl.E(0), true);
                    return true;
                }
            }
            return super.onInterceptTouchEvent(motionEvent);
        }

        @Override // android.view.View
        public final void setBackgroundResource(int i10) {
            setBackgroundDrawable(cc.f.d(i10, getContext()));
        }
    }

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            if ((appCompatDelegateImpl.f1304a0 & 1) != 0) {
                appCompatDelegateImpl.z(0);
            }
            if ((appCompatDelegateImpl.f1304a0 & 4096) != 0) {
                appCompatDelegateImpl.z(108);
            }
            appCompatDelegateImpl.Z = false;
            appCompatDelegateImpl.f1304a0 = 0;
        }
    }

    public interface b {
    }

    public final class c implements androidx.appcompat.view.menu.m.a {
        public c() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
            AppCompatDelegateImpl.this.v(hVar);
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final boolean c(androidx.appcompat.view.menu.h hVar) {
            Window.Callback callback = AppCompatDelegateImpl.this.f1313l.getCallback();
            if (callback == null) {
                return true;
            }
            callback.onMenuOpened(108, hVar);
            return true;
        }
    }

    public class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final n.e.a f1330a;

        public class a extends ag.w {
            public a() {
            }

            @Override // t0.q0
            public final void b() {
                AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
                appCompatDelegateImpl.f1322v.setVisibility(8);
                PopupWindow popupWindow = appCompatDelegateImpl.f1323w;
                if (popupWindow != null) {
                    popupWindow.dismiss();
                } else if (appCompatDelegateImpl.f1322v.getParent() instanceof View) {
                    View view = (View) appCompatDelegateImpl.f1322v.getParent();
                    WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                    i0.c.c(view);
                }
                appCompatDelegateImpl.f1322v.g();
                appCompatDelegateImpl.f1325y.d(null);
                appCompatDelegateImpl.f1325y = null;
                ViewGroup viewGroup = appCompatDelegateImpl.B;
                WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                i0.c.c(viewGroup);
            }
        }

        public d(n.e.a aVar) {
            this.f1330a = aVar;
        }

        public final void a(n.a aVar) {
            n.e.a aVar2 = this.f1330a;
            aVar2.f28523a.onDestroyActionMode(aVar2.a(aVar));
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            if (appCompatDelegateImpl.f1323w != null) {
                appCompatDelegateImpl.f1313l.getDecorView().removeCallbacks(appCompatDelegateImpl.f1324x);
            }
            if (appCompatDelegateImpl.f1322v != null) {
                p0 p0Var = appCompatDelegateImpl.f1325y;
                if (p0Var != null) {
                    p0Var.b();
                }
                p0 p0VarA = i0.a(appCompatDelegateImpl.f1322v);
                p0VarA.a(0.0f);
                appCompatDelegateImpl.f1325y = p0VarA;
                p0VarA.d(new a());
            }
            appCompatDelegateImpl.u = null;
            ViewGroup viewGroup = appCompatDelegateImpl.B;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.c.c(viewGroup);
            appCompatDelegateImpl.N();
        }

        public final boolean b(n.a aVar, Menu menu) {
            ViewGroup viewGroup = AppCompatDelegateImpl.this.B;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.c.c(viewGroup);
            n.e.a aVar2 = this.f1330a;
            ActionMode.Callback callback = aVar2.f28523a;
            n.e eVarA = aVar2.a(aVar);
            v.g<Menu, Menu> gVar = aVar2.f28526d;
            Menu oVar = (Menu) gVar.get(menu);
            if (oVar == null) {
                oVar = new androidx.appcompat.view.menu.o(aVar2.f28524b, (n0.a) menu);
                gVar.put(menu, oVar);
            }
            return callback.onPrepareActionMode(eVarA, oVar);
        }
    }

    public static class e {
        public static boolean a(PowerManager powerManager) {
            return powerManager.isPowerSaveMode();
        }

        public static String b(Locale locale) {
            return locale.toLanguageTag();
        }
    }

    public static class f {
        public static void a(Configuration configuration, Configuration configuration2, Configuration configuration3) {
            LocaleList locales = configuration.getLocales();
            LocaleList locales2 = configuration2.getLocales();
            if (locales.equals(locales2)) {
                return;
            }
            configuration3.setLocales(locales2);
            configuration3.locale = configuration2.locale;
        }

        public static p0.f b(Configuration configuration) {
            return p0.f.b(configuration.getLocales().toLanguageTags());
        }

        public static void c(p0.f fVar) {
            LocaleList.setDefault(LocaleList.forLanguageTags(fVar.f30758a.a()));
        }

        public static void d(Configuration configuration, p0.f fVar) {
            configuration.setLocales(LocaleList.forLanguageTags(fVar.f30758a.a()));
        }
    }

    public static class g {
        public static void a(Configuration configuration, Configuration configuration2, Configuration configuration3) {
            int i10 = configuration.colorMode & 3;
            int i11 = configuration2.colorMode & 3;
            if (i10 != i11) {
                configuration3.colorMode |= i11;
            }
            int i12 = configuration.colorMode & 12;
            int i13 = configuration2.colorMode & 12;
            if (i12 != i13) {
                configuration3.colorMode |= i13;
            }
        }
    }

    public static class h {
        public static OnBackInvokedDispatcher a(Activity activity) {
            return activity.getOnBackInvokedDispatcher();
        }

        public static OnBackInvokedCallback b(Object obj, final AppCompatDelegateImpl appCompatDelegateImpl) {
            Objects.requireNonNull(appCompatDelegateImpl);
            OnBackInvokedCallback onBackInvokedCallback = new OnBackInvokedCallback() { // from class: androidx.appcompat.app.u
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    appCompatDelegateImpl.I();
                }
            };
            t.e(obj).registerOnBackInvokedCallback(aw.fU, onBackInvokedCallback);
            return onBackInvokedCallback;
        }

        public static void c(Object obj, Object obj2) {
            t.e(obj).unregisterOnBackInvokedCallback((OnBackInvokedCallback) obj2);
        }
    }

    public class i extends n.h {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public b f1333b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f1334c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f1335d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f1336e;

        public i(Window.Callback callback) {
            super(callback);
        }

        public final void a(Window.Callback callback) {
            try {
                this.f1334c = true;
                callback.onContentChanged();
            } finally {
                this.f1334c = false;
            }
        }

        public final n.e b(ActionMode.Callback callback) {
            ViewGroup viewGroup;
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            Context context = appCompatDelegateImpl.f1312k;
            n.e.a aVar = new n.e.a(context, callback);
            Object obj = appCompatDelegateImpl.f1315n;
            n.a aVar2 = appCompatDelegateImpl.u;
            if (aVar2 != null) {
                aVar2.c();
            }
            d dVar = appCompatDelegateImpl.new d(aVar);
            appCompatDelegateImpl.F();
            androidx.appcompat.app.a aVar3 = appCompatDelegateImpl.f1316o;
            if (aVar3 != null) {
                appCompatDelegateImpl.u = aVar3.s(dVar);
            }
            if (appCompatDelegateImpl.u == null) {
                p0 p0Var = appCompatDelegateImpl.f1325y;
                if (p0Var != null) {
                    p0Var.b();
                }
                n.a aVar4 = appCompatDelegateImpl.u;
                if (aVar4 != null) {
                    aVar4.c();
                }
                if (obj != null) {
                    boolean z10 = appCompatDelegateImpl.R;
                }
                if (appCompatDelegateImpl.f1322v == null) {
                    if (appCompatDelegateImpl.J) {
                        TypedValue typedValue = new TypedValue();
                        Resources.Theme theme = context.getTheme();
                        theme.resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarTheme, typedValue, true);
                        if (typedValue.resourceId != 0) {
                            Resources.Theme themeNewTheme = context.getResources().newTheme();
                            themeNewTheme.setTo(theme);
                            themeNewTheme.applyStyle(typedValue.resourceId, true);
                            n.c cVar = new n.c(context, 0);
                            cVar.getTheme().setTo(themeNewTheme);
                            context = cVar;
                        }
                        appCompatDelegateImpl.f1322v = new ActionBarContextView(context, null);
                        PopupWindow popupWindow = new PopupWindow(context, (AttributeSet) null, studio.scillarium.ottnavigator.R.attr.actionModePopupWindowStyle);
                        appCompatDelegateImpl.f1323w = popupWindow;
                        w0.e.b(popupWindow, 2);
                        appCompatDelegateImpl.f1323w.setContentView(appCompatDelegateImpl.f1322v);
                        appCompatDelegateImpl.f1323w.setWidth(-1);
                        context.getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarSize, typedValue, true);
                        appCompatDelegateImpl.f1322v.setContentHeight(TypedValue.complexToDimensionPixelSize(typedValue.data, context.getResources().getDisplayMetrics()));
                        appCompatDelegateImpl.f1323w.setHeight(-2);
                        appCompatDelegateImpl.f1324x = new o(appCompatDelegateImpl);
                    } else {
                        ViewStubCompat viewStubCompat = (ViewStubCompat) appCompatDelegateImpl.B.findViewById(studio.scillarium.ottnavigator.R.id.action_mode_bar_stub);
                        if (viewStubCompat != null) {
                            appCompatDelegateImpl.F();
                            androidx.appcompat.app.a aVar5 = appCompatDelegateImpl.f1316o;
                            Context contextE = aVar5 != null ? aVar5.e() : null;
                            if (contextE != null) {
                                context = contextE;
                            }
                            viewStubCompat.setLayoutInflater(LayoutInflater.from(context));
                            appCompatDelegateImpl.f1322v = (ActionBarContextView) viewStubCompat.a();
                        }
                    }
                }
                if (appCompatDelegateImpl.f1322v != null) {
                    p0 p0Var2 = appCompatDelegateImpl.f1325y;
                    if (p0Var2 != null) {
                        p0Var2.b();
                    }
                    appCompatDelegateImpl.f1322v.g();
                    Context context2 = appCompatDelegateImpl.f1322v.getContext();
                    ActionBarContextView actionBarContextView = appCompatDelegateImpl.f1322v;
                    n.d dVar2 = new n.d();
                    dVar2.f28515c = context2;
                    dVar2.f28516d = actionBarContextView;
                    dVar2.f28517e = dVar;
                    androidx.appcompat.view.menu.h hVar = new androidx.appcompat.view.menu.h(actionBarContextView.getContext());
                    hVar.f1608l = 1;
                    dVar2.f28520h = hVar;
                    hVar.f1602e = dVar2;
                    if (dVar.f1330a.c(dVar2, hVar)) {
                        dVar2.i();
                        appCompatDelegateImpl.f1322v.e(dVar2);
                        appCompatDelegateImpl.u = dVar2;
                        if (appCompatDelegateImpl.A && (viewGroup = appCompatDelegateImpl.B) != null && viewGroup.isLaidOut()) {
                            appCompatDelegateImpl.f1322v.setAlpha(0.0f);
                            p0 p0VarA = i0.a(appCompatDelegateImpl.f1322v);
                            p0VarA.a(1.0f);
                            appCompatDelegateImpl.f1325y = p0VarA;
                            p0VarA.d(new p(appCompatDelegateImpl));
                        } else {
                            appCompatDelegateImpl.f1322v.setAlpha(1.0f);
                            appCompatDelegateImpl.f1322v.setVisibility(0);
                            if (appCompatDelegateImpl.f1322v.getParent() instanceof View) {
                                View view = (View) appCompatDelegateImpl.f1322v.getParent();
                                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                                i0.c.c(view);
                            }
                        }
                        if (appCompatDelegateImpl.f1323w != null) {
                            appCompatDelegateImpl.f1313l.getDecorView().post(appCompatDelegateImpl.f1324x);
                        }
                    } else {
                        appCompatDelegateImpl.u = null;
                    }
                }
                appCompatDelegateImpl.N();
                appCompatDelegateImpl.u = appCompatDelegateImpl.u;
            }
            appCompatDelegateImpl.N();
            n.a aVar6 = appCompatDelegateImpl.u;
            if (aVar6 != null) {
                return aVar.a(aVar6);
            }
            return null;
        }

        @Override // android.view.Window.Callback
        public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
            boolean z10 = this.f1335d;
            Window.Callback callback = this.f28569a;
            if (z10) {
                return callback.dispatchKeyEvent(keyEvent);
            }
            return AppCompatDelegateImpl.this.y(keyEvent) || callback.dispatchKeyEvent(keyEvent);
        }

        @Override // android.view.Window.Callback
        public final boolean dispatchKeyShortcutEvent(KeyEvent keyEvent) {
            if (!this.f28569a.dispatchKeyShortcutEvent(keyEvent)) {
                int keyCode = keyEvent.getKeyCode();
                AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
                appCompatDelegateImpl.F();
                androidx.appcompat.app.a aVar = appCompatDelegateImpl.f1316o;
                if (aVar == null || !aVar.i(keyCode, keyEvent)) {
                    m mVar = appCompatDelegateImpl.N;
                    if (mVar == null || !appCompatDelegateImpl.K(mVar, keyEvent.getKeyCode(), keyEvent)) {
                        if (appCompatDelegateImpl.N == null) {
                            m mVarE = appCompatDelegateImpl.E(0);
                            appCompatDelegateImpl.L(mVarE, keyEvent);
                            boolean zK = appCompatDelegateImpl.K(mVarE, keyEvent.getKeyCode(), keyEvent);
                            mVarE.f1354k = false;
                            if (zK) {
                            }
                        }
                        return false;
                    }
                    m mVar2 = appCompatDelegateImpl.N;
                    if (mVar2 != null) {
                        mVar2.f1355l = true;
                        return true;
                    }
                }
            }
            return true;
        }

        @Override // android.view.Window.Callback
        public final void onContentChanged() {
            if (this.f1334c) {
                this.f28569a.onContentChanged();
            }
        }

        @Override // android.view.Window.Callback
        public final boolean onCreatePanelMenu(int i10, Menu menu) {
            if (i10 != 0 || (menu instanceof androidx.appcompat.view.menu.h)) {
                return this.f28569a.onCreatePanelMenu(i10, menu);
            }
            return false;
        }

        @Override // android.view.Window.Callback
        public final View onCreatePanelView(int i10) {
            b bVar = this.f1333b;
            if (bVar != null) {
                View view = i10 == 0 ? new View(z.this.f1472a.f2156a.getContext()) : null;
                if (view != null) {
                    return view;
                }
            }
            return this.f28569a.onCreatePanelView(i10);
        }

        @Override // n.h, android.view.Window.Callback
        public final boolean onMenuOpened(int i10, Menu menu) {
            super.onMenuOpened(i10, menu);
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            if (i10 == 108) {
                appCompatDelegateImpl.F();
                androidx.appcompat.app.a aVar = appCompatDelegateImpl.f1316o;
                if (aVar != null) {
                    aVar.c(true);
                }
            } else {
                appCompatDelegateImpl.getClass();
            }
            return true;
        }

        @Override // n.h, android.view.Window.Callback
        public final void onPanelClosed(int i10, Menu menu) {
            if (this.f1336e) {
                this.f28569a.onPanelClosed(i10, menu);
                return;
            }
            super.onPanelClosed(i10, menu);
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            if (i10 == 108) {
                appCompatDelegateImpl.F();
                androidx.appcompat.app.a aVar = appCompatDelegateImpl.f1316o;
                if (aVar != null) {
                    aVar.c(false);
                    return;
                }
                return;
            }
            if (i10 == 0) {
                m mVarE = appCompatDelegateImpl.E(i10);
                if (mVarE.f1356m) {
                    appCompatDelegateImpl.w(mVarE, false);
                }
            }
        }

        @Override // android.view.Window.Callback
        public final boolean onPreparePanel(int i10, View view, Menu menu) {
            androidx.appcompat.view.menu.h hVar = menu instanceof androidx.appcompat.view.menu.h ? (androidx.appcompat.view.menu.h) menu : null;
            if (i10 == 0 && hVar == null) {
                return false;
            }
            if (hVar != null) {
                hVar.f1619x = true;
            }
            b bVar = this.f1333b;
            if (bVar != null) {
                z.e eVar = (z.e) bVar;
                if (i10 == 0) {
                    z zVar = z.this;
                    if (!zVar.f1475d) {
                        zVar.f1472a.f2166l = true;
                        zVar.f1475d = true;
                    }
                }
            }
            boolean zOnPreparePanel = this.f28569a.onPreparePanel(i10, view, menu);
            if (hVar != null) {
                hVar.f1619x = false;
            }
            return zOnPreparePanel;
        }

        @Override // n.h, android.view.Window.Callback
        public final void onProvideKeyboardShortcuts(List<KeyboardShortcutGroup> list, Menu menu, int i10) {
            androidx.appcompat.view.menu.h hVar = AppCompatDelegateImpl.this.E(0).f1352h;
            if (hVar != null) {
                super.onProvideKeyboardShortcuts(list, hVar, i10);
            } else {
                super.onProvideKeyboardShortcuts(list, menu, i10);
            }
        }

        @Override // android.view.Window.Callback
        public final ActionMode onWindowStartingActionMode(ActionMode.Callback callback) {
            if (Build.VERSION.SDK_INT >= 23) {
                return null;
            }
            return AppCompatDelegateImpl.this.f1326z ? b(callback) : this.f28569a.onWindowStartingActionMode(callback);
        }

        @Override // android.view.Window.Callback
        public final ActionMode onWindowStartingActionMode(ActionMode.Callback callback, int i10) {
            return (AppCompatDelegateImpl.this.f1326z && i10 == 0) ? b(callback) : n.h.a.b(this.f28569a, callback, i10);
        }
    }

    public class j extends k {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final PowerManager f1338c;

        public j(Context context) {
            super();
            this.f1338c = (PowerManager) context.getApplicationContext().getSystemService("power");
        }

        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final IntentFilter b() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.os.action.POWER_SAVE_MODE_CHANGED");
            return intentFilter;
        }

        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final int c() {
            return e.a(this.f1338c) ? 2 : 1;
        }

        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final void d() throws IllegalAccessException {
            AppCompatDelegateImpl.this.r(true, true);
        }
    }

    public abstract class k {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public a f1340a;

        public class a extends BroadcastReceiver {
            public a() {
            }

            @Override // android.content.BroadcastReceiver
            public final void onReceive(Context context, Intent intent) {
                k.this.d();
            }
        }

        public k() {
        }

        public final void a() {
            a aVar = this.f1340a;
            if (aVar != null) {
                try {
                    AppCompatDelegateImpl.this.f1312k.unregisterReceiver(aVar);
                } catch (IllegalArgumentException unused) {
                }
                this.f1340a = null;
            }
        }

        public abstract IntentFilter b();

        public abstract int c();

        public abstract void d();

        public final void e() {
            a();
            IntentFilter intentFilterB = b();
            if (intentFilterB.countActions() == 0) {
                return;
            }
            if (this.f1340a == null) {
                this.f1340a = new a();
            }
            AppCompatDelegateImpl.this.f1312k.registerReceiver(this.f1340a, intentFilterB);
        }
    }

    public class l extends k {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final b0 f1343c;

        public l(b0 b0Var) {
            super();
            this.f1343c = b0Var;
        }

        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final IntentFilter b() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.intent.action.TIME_SET");
            intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
            intentFilter.addAction("android.intent.action.TIME_TICK");
            return intentFilter;
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0030  */
        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final int c() {
            Location lastKnownLocation;
            boolean z10;
            long j;
            b0 b0Var = this.f1343c;
            b0.a aVar = b0Var.f1372c;
            LocationManager locationManager = b0Var.f1371b;
            if (aVar.f1374b > System.currentTimeMillis()) {
                z10 = aVar.f1373a;
            } else {
                Context context = b0Var.f1370a;
                Location lastKnownLocation2 = null;
                if (q0.a(context, "android.permission.ACCESS_COARSE_LOCATION") == 0) {
                    try {
                        if (locationManager.isProviderEnabled("network")) {
                            lastKnownLocation = locationManager.getLastKnownLocation("network");
                        } else {
                            lastKnownLocation = null;
                        }
                    } catch (Exception unused) {
                    }
                } else {
                    lastKnownLocation = null;
                }
                if (q0.a(context, "android.permission.ACCESS_FINE_LOCATION") == 0) {
                    try {
                        if (locationManager.isProviderEnabled("gps")) {
                            lastKnownLocation2 = locationManager.getLastKnownLocation("gps");
                        }
                    } catch (Exception unused2) {
                    }
                }
                if (lastKnownLocation2 == null || lastKnownLocation == null ? lastKnownLocation2 != null : lastKnownLocation2.getTime() > lastKnownLocation.getTime()) {
                    lastKnownLocation = lastKnownLocation2;
                }
                z10 = false;
                if (lastKnownLocation != null) {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (a0.f1363d == null) {
                        a0.f1363d = new a0();
                    }
                    a0 a0Var = a0.f1363d;
                    a0Var.a(lastKnownLocation.getLatitude(), lastKnownLocation.getLongitude(), jCurrentTimeMillis - 86400000);
                    a0Var.a(lastKnownLocation.getLatitude(), lastKnownLocation.getLongitude(), jCurrentTimeMillis);
                    z10 = a0Var.f1366c == 1;
                    long j10 = a0Var.f1365b;
                    long j11 = a0Var.f1364a;
                    a0Var.a(lastKnownLocation.getLatitude(), lastKnownLocation.getLongitude(), jCurrentTimeMillis + 86400000);
                    long j12 = a0Var.f1365b;
                    if (j10 == -1 || j11 == -1) {
                        j = jCurrentTimeMillis + aw.bv;
                    } else {
                        if (jCurrentTimeMillis > j11) {
                            j10 = j12;
                        } else if (jCurrentTimeMillis > j10) {
                            j10 = j11;
                        }
                        j = j10 + 60000;
                    }
                    aVar.f1373a = z10;
                    aVar.f1374b = j;
                } else {
                    Log.i("TwilightManager", "Could not get last known location. This is probably because the app does not have any location permissions. Falling back to hardcoded sunrise/sunset values.");
                    int i10 = Calendar.getInstance().get(11);
                    if (i10 < 6 || i10 >= 22) {
                        z10 = true;
                    }
                }
            }
            return z10 ? 2 : 1;
        }

        @Override // androidx.appcompat.app.AppCompatDelegateImpl.k
        public final void d() throws IllegalAccessException {
            AppCompatDelegateImpl.this.r(true, true);
        }
    }

    public static final class m {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f1345a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f1346b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f1347c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f1348d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public ViewGroup f1349e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public View f1350f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public View f1351g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public androidx.appcompat.view.menu.h f1352h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public androidx.appcompat.view.menu.f f1353i;
        public n.c j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f1354k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public boolean f1355l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public boolean f1356m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public boolean f1357n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public boolean f1358o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public Bundle f1359p;
    }

    public final class n implements androidx.appcompat.view.menu.m.a {
        public n() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
            m mVar;
            androidx.appcompat.view.menu.h hVarK = hVar.k();
            int i10 = 0;
            boolean z11 = hVarK != hVar;
            if (z11) {
                hVar = hVarK;
            }
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            m[] mVarArr = appCompatDelegateImpl.M;
            int length = mVarArr != null ? mVarArr.length : 0;
            while (true) {
                if (i10 < length) {
                    mVar = mVarArr[i10];
                    if (mVar != null && mVar.f1352h == hVar) {
                        break;
                    } else {
                        i10++;
                    }
                } else {
                    mVar = null;
                    break;
                }
            }
            if (mVar != null) {
                if (!z11) {
                    appCompatDelegateImpl.w(mVar, z10);
                } else {
                    appCompatDelegateImpl.u(mVar.f1345a, mVar, hVarK);
                    appCompatDelegateImpl.w(mVar, true);
                }
            }
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final boolean c(androidx.appcompat.view.menu.h hVar) {
            Window.Callback callback;
            if (hVar != hVar.k()) {
                return true;
            }
            AppCompatDelegateImpl appCompatDelegateImpl = AppCompatDelegateImpl.this;
            if (!appCompatDelegateImpl.G || (callback = appCompatDelegateImpl.f1313l.getCallback()) == null || appCompatDelegateImpl.R) {
                return true;
            }
            callback.onMenuOpened(108, hVar);
            return true;
        }
    }

    public AppCompatDelegateImpl(Context context, Window window, androidx.appcompat.app.j jVar, Object obj) {
        AppCompatActivity appCompatActivity = null;
        this.T = -100;
        this.f1312k = context;
        this.f1315n = jVar;
        this.j = obj;
        if (obj instanceof Dialog) {
            while (context != null) {
                if (!(context instanceof AppCompatActivity)) {
                    if (!(context instanceof ContextWrapper)) {
                        break;
                    } else {
                        context = ((ContextWrapper) context).getBaseContext();
                    }
                } else {
                    appCompatActivity = (AppCompatActivity) context;
                    break;
                }
            }
            if (appCompatActivity != null) {
                this.T = ((AppCompatDelegateImpl) appCompatActivity.i()).T;
            }
        }
        if (this.T == -100) {
            String name = this.j.getClass().getName();
            v.g<String, Integer> gVar = f1301i0;
            Integer num = (Integer) gVar.get(name);
            if (num != null) {
                this.T = num.intValue();
                gVar.remove(this.j.getClass().getName());
            }
        }
        if (window != null) {
            s(window);
        }
        androidx.appcompat.widget.f.d();
    }

    public static p0.f D(Configuration configuration) {
        return Build.VERSION.SDK_INT >= 24 ? f.b(configuration) : p0.f.b(e.b(configuration.locale));
    }

    public static p0.f t(Context context) {
        p0.f fVar;
        p0.f fVarB;
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 33 || (fVar = androidx.appcompat.app.k.f1425c) == null) {
            return null;
        }
        p0.h hVar = fVar.f30758a;
        p0.f fVarD = D(context.getApplicationContext().getResources().getConfiguration());
        int i11 = 0;
        if (i10 < 24) {
            fVarB = hVar.isEmpty() ? p0.f.f30757b : p0.f.b(e.b(hVar.get(0)));
        } else if (hVar.isEmpty()) {
            fVarB = p0.f.f30757b;
        } else {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            while (i11 < fVarD.f30758a.size() + hVar.size()) {
                Locale locale = i11 < hVar.size() ? hVar.get(i11) : fVarD.f30758a.get(i11 - hVar.size());
                if (locale != null) {
                    linkedHashSet.add(locale);
                }
                i11++;
            }
            fVarB = p0.f.a((Locale[]) linkedHashSet.toArray(new Locale[linkedHashSet.size()]));
        }
        return fVarB.f30758a.isEmpty() ? fVarD : fVarB;
    }

    public static Configuration x(Context context, int i10, p0.f fVar, Configuration configuration, boolean z10) {
        int i11;
        if (i10 == 1) {
            i11 = 16;
        } else if (i10 != 2) {
            i11 = z10 ? 0 : context.getApplicationContext().getResources().getConfiguration().uiMode & 48;
        } else {
            i11 = 32;
        }
        Configuration configuration2 = new Configuration();
        configuration2.fontScale = 0.0f;
        if (configuration != null) {
            configuration2.setTo(configuration);
        }
        configuration2.uiMode = i11 | (configuration2.uiMode & (-49));
        if (fVar != null) {
            p0.h hVar = fVar.f30758a;
            if (Build.VERSION.SDK_INT >= 24) {
                f.d(configuration2, fVar);
                return configuration2;
            }
            configuration2.setLocale(hVar.get(0));
            configuration2.setLayoutDirection(hVar.get(0));
        }
        return configuration2;
    }

    public final void A() {
        ViewGroup viewGroup;
        if (this.A) {
            return;
        }
        Context context = this.f1312k;
        int[] iArr = i.a.j;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(iArr);
        if (!typedArrayObtainStyledAttributes.hasValue(117)) {
            typedArrayObtainStyledAttributes.recycle();
            throw new IllegalStateException("You need to use a Theme.AppCompat theme (or descendant) with this activity.");
        }
        if (typedArrayObtainStyledAttributes.getBoolean(126, false)) {
            m(1);
        } else if (typedArrayObtainStyledAttributes.getBoolean(117, false)) {
            m(108);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(118, false)) {
            m(109);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(119, false)) {
            m(10);
        }
        this.J = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
        B();
        this.f1313l.getDecorView();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        if (this.K) {
            viewGroup = this.I ? (ViewGroup) layoutInflaterFrom.inflate(studio.scillarium.ottnavigator.R.layout.abc_screen_simple_overlay_action_mode, (ViewGroup) null) : (ViewGroup) layoutInflaterFrom.inflate(studio.scillarium.ottnavigator.R.layout.abc_screen_simple, (ViewGroup) null);
        } else if (this.J) {
            viewGroup = (ViewGroup) layoutInflaterFrom.inflate(studio.scillarium.ottnavigator.R.layout.abc_dialog_title_material, (ViewGroup) null);
            this.H = false;
            this.G = false;
        } else if (this.G) {
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarTheme, typedValue, true);
            viewGroup = (ViewGroup) LayoutInflater.from(typedValue.resourceId != 0 ? new n.c(context, typedValue.resourceId) : context).inflate(studio.scillarium.ottnavigator.R.layout.abc_screen_toolbar, (ViewGroup) null);
            androidx.appcompat.widget.v vVar = (androidx.appcompat.widget.v) viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.decor_content_parent);
            this.f1319r = vVar;
            vVar.setWindowCallback(this.f1313l.getCallback());
            if (this.H) {
                this.f1319r.h(109);
            }
            if (this.E) {
                this.f1319r.h(2);
            }
            if (this.F) {
                this.f1319r.h(5);
            }
        } else {
            viewGroup = null;
        }
        if (viewGroup == null) {
            throw new IllegalArgumentException("AppCompat does not support the current theme features: { windowActionBar: " + this.G + ", windowActionBarOverlay: " + this.H + ", android:windowIsFloating: " + this.J + ", windowActionModeOverlay: " + this.I + ", windowNoTitle: " + this.K + " }");
        }
        androidx.appcompat.app.m mVar = new androidx.appcompat.app.m(this);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        i0.d.l(viewGroup, mVar);
        if (this.f1319r == null) {
            this.C = (TextView) viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.title);
        }
        boolean z10 = c1.f1999a;
        try {
            Method method = viewGroup.getClass().getMethod("makeOptionalFitsSystemWindows", null);
            if (!method.isAccessible()) {
                method.setAccessible(true);
            }
            method.invoke(viewGroup, null);
        } catch (IllegalAccessException | NoSuchMethodException | InvocationTargetException unused) {
        }
        ContentFrameLayout contentFrameLayout = (ContentFrameLayout) viewGroup.findViewById(studio.scillarium.ottnavigator.R.id.action_bar_activity_content);
        ViewGroup viewGroup2 = (ViewGroup) this.f1313l.findViewById(R.id.content);
        if (viewGroup2 != null) {
            while (viewGroup2.getChildCount() > 0) {
                View childAt = viewGroup2.getChildAt(0);
                viewGroup2.removeViewAt(0);
                contentFrameLayout.addView(childAt);
            }
            viewGroup2.setId(-1);
            contentFrameLayout.setId(R.id.content);
            if (viewGroup2 instanceof FrameLayout) {
                ((FrameLayout) viewGroup2).setForeground(null);
            }
        }
        this.f1313l.setContentView(viewGroup);
        contentFrameLayout.setAttachListener(new androidx.appcompat.app.n(this));
        this.B = viewGroup;
        Object obj = this.j;
        CharSequence title = obj instanceof Activity ? ((Activity) obj).getTitle() : this.f1318q;
        if (!TextUtils.isEmpty(title)) {
            androidx.appcompat.widget.v vVar2 = this.f1319r;
            if (vVar2 != null) {
                vVar2.setWindowTitle(title);
            } else {
                androidx.appcompat.app.a aVar = this.f1316o;
                if (aVar != null) {
                    aVar.r(title);
                } else {
                    TextView textView = this.C;
                    if (textView != null) {
                        textView.setText(title);
                    }
                }
            }
        }
        ContentFrameLayout contentFrameLayout2 = (ContentFrameLayout) this.B.findViewById(R.id.content);
        View decorView = this.f1313l.getDecorView();
        contentFrameLayout2.f1861g.set(decorView.getPaddingLeft(), decorView.getPaddingTop(), decorView.getPaddingRight(), decorView.getPaddingBottom());
        if (contentFrameLayout2.isLaidOut()) {
            contentFrameLayout2.requestLayout();
        }
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(iArr);
        typedArrayObtainStyledAttributes2.getValue(124, contentFrameLayout2.getMinWidthMajor());
        typedArrayObtainStyledAttributes2.getValue(125, contentFrameLayout2.getMinWidthMinor());
        if (typedArrayObtainStyledAttributes2.hasValue(122)) {
            typedArrayObtainStyledAttributes2.getValue(122, contentFrameLayout2.getFixedWidthMajor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(123)) {
            typedArrayObtainStyledAttributes2.getValue(123, contentFrameLayout2.getFixedWidthMinor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(120)) {
            typedArrayObtainStyledAttributes2.getValue(120, contentFrameLayout2.getFixedHeightMajor());
        }
        if (typedArrayObtainStyledAttributes2.hasValue(121)) {
            typedArrayObtainStyledAttributes2.getValue(121, contentFrameLayout2.getFixedHeightMinor());
        }
        typedArrayObtainStyledAttributes2.recycle();
        contentFrameLayout2.requestLayout();
        this.A = true;
        m mVarE = E(0);
        if (this.R || mVarE.f1352h != null) {
            return;
        }
        G(108);
    }

    public final void B() {
        if (this.f1313l == null) {
            Object obj = this.j;
            if (obj instanceof Activity) {
                s(((Activity) obj).getWindow());
            }
        }
        if (this.f1313l == null) {
            throw new IllegalStateException("We have not been given a Window");
        }
    }

    public final k C(Context context) {
        if (this.X == null) {
            if (b0.f1369d == null) {
                Context applicationContext = context.getApplicationContext();
                b0.f1369d = new b0(applicationContext, (LocationManager) applicationContext.getSystemService(av.at));
            }
            this.X = new l(b0.f1369d);
        }
        return this.X;
    }

    public final m E(int i10) {
        m[] mVarArr = this.M;
        if (mVarArr == null || mVarArr.length <= i10) {
            m[] mVarArr2 = new m[i10 + 1];
            if (mVarArr != null) {
                System.arraycopy(mVarArr, 0, mVarArr2, 0, mVarArr.length);
            }
            this.M = mVarArr2;
            mVarArr = mVarArr2;
        }
        m mVar = mVarArr[i10];
        if (mVar != null) {
            return mVar;
        }
        m mVar2 = new m();
        mVar2.f1345a = i10;
        mVar2.f1357n = false;
        mVarArr[i10] = mVar2;
        return mVar2;
    }

    public final void F() {
        A();
        if (this.G && this.f1316o == null) {
            Object obj = this.j;
            if (obj instanceof Activity) {
                this.f1316o = new c0((Activity) obj, this.H);
            } else if (obj instanceof Dialog) {
                this.f1316o = new c0((Dialog) obj);
            }
            androidx.appcompat.app.a aVar = this.f1316o;
            if (aVar != null) {
                aVar.l(this.f1306c0);
            }
        }
    }

    public final void G(int i10) {
        this.f1304a0 = (1 << i10) | this.f1304a0;
        if (this.Z) {
            return;
        }
        View decorView = this.f1313l.getDecorView();
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        decorView.postOnAnimation(this.f1305b0);
        this.Z = true;
    }

    public final int H(int i10, Context context) {
        if (i10 != -100) {
            if (i10 == -1) {
                return i10;
            }
            if (i10 != 0) {
                if (i10 == 1 || i10 == 2) {
                    return i10;
                }
                if (i10 != 3) {
                    throw new IllegalStateException("Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate.");
                }
                if (this.Y == null) {
                    this.Y = new j(context);
                }
                return this.Y.c();
            }
            if (Build.VERSION.SDK_INT < 23 || ((UiModeManager) context.getApplicationContext().getSystemService("uimode")).getNightMode() != 0) {
                return C(context).c();
            }
        }
        return -1;
    }

    public final boolean I() {
        boolean z10 = this.O;
        this.O = false;
        m mVarE = E(0);
        if (!mVarE.f1356m) {
            n.a aVar = this.u;
            if (aVar != null) {
                aVar.c();
                return true;
            }
            F();
            androidx.appcompat.app.a aVar2 = this.f1316o;
            if (aVar2 == null || !aVar2.b()) {
                return false;
            }
        } else if (!z10) {
            w(mVarE, true);
            return true;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:105:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:87:0x0175, code lost:
    
        if (r2.f1588f.getCount() > 0) goto L88;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final void J(androidx.appcompat.app.AppCompatDelegateImpl.m r18, android.view.KeyEvent r19) {
        /*
            Method dump skipped, instruction units count: 473
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.appcompat.app.AppCompatDelegateImpl.J(androidx.appcompat.app.AppCompatDelegateImpl$m, android.view.KeyEvent):void");
    }

    public final boolean K(m mVar, int i10, KeyEvent keyEvent) {
        androidx.appcompat.view.menu.h hVar;
        if (keyEvent.isSystem()) {
            return false;
        }
        if ((mVar.f1354k || L(mVar, keyEvent)) && (hVar = mVar.f1352h) != null) {
            return hVar.performShortcut(i10, keyEvent, 1);
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:62:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:67:0x00da  */
    /* JADX WARN: Code duplicated, block: B:71:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:74:0x00fa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:75:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:82:0x010f  */
    public final boolean L(m mVar, KeyEvent keyEvent) {
        androidx.appcompat.view.menu.h hVar;
        androidx.appcompat.widget.v vVar;
        androidx.appcompat.widget.v vVar2;
        Resources.Theme themeNewTheme;
        androidx.appcompat.widget.v vVar3;
        androidx.appcompat.widget.v vVar4;
        if (!this.R) {
            boolean z10 = mVar.f1354k;
            int i10 = mVar.f1345a;
            if (z10) {
                return true;
            }
            m mVar2 = this.N;
            if (mVar2 != null && mVar2 != mVar) {
                w(mVar2, false);
            }
            Window.Callback callback = this.f1313l.getCallback();
            if (callback != null) {
                mVar.f1351g = callback.onCreatePanelView(i10);
            }
            boolean z11 = i10 == 0 || i10 == 108;
            if (z11 && (vVar4 = this.f1319r) != null) {
                vVar4.f();
            }
            if (mVar.f1351g == null && (!z11 || !(this.f1316o instanceof z))) {
                androidx.appcompat.view.menu.h hVar2 = mVar.f1352h;
                if (hVar2 == null || mVar.f1358o) {
                    if (hVar2 == null) {
                        Context context = this.f1312k;
                        if ((i10 == 0 || i10 == 108) && this.f1319r != null) {
                            TypedValue typedValue = new TypedValue();
                            Resources.Theme theme = context.getTheme();
                            theme.resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarTheme, typedValue, true);
                            if (typedValue.resourceId != 0) {
                                themeNewTheme = context.getResources().newTheme();
                                themeNewTheme.setTo(theme);
                                themeNewTheme.applyStyle(typedValue.resourceId, true);
                                themeNewTheme.resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarWidgetTheme, typedValue, true);
                            } else {
                                theme.resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarWidgetTheme, typedValue, true);
                                themeNewTheme = null;
                            }
                            if (typedValue.resourceId != 0) {
                                if (themeNewTheme == null) {
                                    themeNewTheme = context.getResources().newTheme();
                                    themeNewTheme.setTo(theme);
                                }
                                themeNewTheme.applyStyle(typedValue.resourceId, true);
                            }
                            if (themeNewTheme != null) {
                                n.c cVar = new n.c(context, 0);
                                cVar.getTheme().setTo(themeNewTheme);
                                context = cVar;
                            }
                        }
                        androidx.appcompat.view.menu.h hVar3 = new androidx.appcompat.view.menu.h(context);
                        hVar3.f1602e = this;
                        androidx.appcompat.view.menu.h hVar4 = mVar.f1352h;
                        if (hVar3 != hVar4) {
                            if (hVar4 != null) {
                                hVar4.r(mVar.f1353i);
                            }
                            mVar.f1352h = hVar3;
                            androidx.appcompat.view.menu.f fVar = mVar.f1353i;
                            if (fVar != null) {
                                hVar3.b(fVar, hVar3.f1598a);
                            }
                        }
                        if (mVar.f1352h != null) {
                            if (z11 && (vVar2 = this.f1319r) != null) {
                                if (this.f1320s == null) {
                                    this.f1320s = new c();
                                }
                                vVar2.d(mVar.f1352h, this.f1320s);
                            }
                            mVar.f1352h.w();
                            if (callback.onCreatePanelMenu(i10, mVar.f1352h)) {
                                mVar.f1358o = false;
                            } else {
                                hVar = mVar.f1352h;
                                if (hVar != null) {
                                    if (hVar != null) {
                                        hVar.r(mVar.f1353i);
                                    }
                                    mVar.f1352h = null;
                                }
                                if (z11 && (vVar = this.f1319r) != null) {
                                    vVar.d(null, this.f1320s);
                                }
                            }
                        }
                    } else {
                        if (z11) {
                            if (this.f1320s == null) {
                                this.f1320s = new c();
                            }
                            vVar2.d(mVar.f1352h, this.f1320s);
                        }
                        mVar.f1352h.w();
                        if (callback.onCreatePanelMenu(i10, mVar.f1352h)) {
                            hVar = mVar.f1352h;
                            if (hVar != null) {
                                if (hVar != null) {
                                    hVar.r(mVar.f1353i);
                                }
                                mVar.f1352h = null;
                            }
                            if (z11) {
                                vVar.d(null, this.f1320s);
                            }
                        } else {
                            mVar.f1358o = false;
                        }
                    }
                }
                mVar.f1352h.w();
                Bundle bundle = mVar.f1359p;
                if (bundle != null) {
                    mVar.f1352h.s(bundle);
                    mVar.f1359p = null;
                }
                if (!callback.onPreparePanel(0, mVar.f1351g, mVar.f1352h)) {
                    if (z11 && (vVar3 = this.f1319r) != null) {
                        vVar3.d(null, this.f1320s);
                    }
                    mVar.f1352h.v();
                    return false;
                }
                mVar.f1352h.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
                mVar.f1352h.v();
            }
            mVar.f1354k = true;
            mVar.f1355l = false;
            this.N = mVar;
            return true;
        }
        return false;
    }

    public final void M() {
        if (this.A) {
            throw new AndroidRuntimeException("Window feature must be requested before adding content");
        }
    }

    public final void N() {
        OnBackInvokedCallback onBackInvokedCallback;
        if (Build.VERSION.SDK_INT >= 33) {
            boolean z10 = false;
            if (this.f1310g0 != null && (E(0).f1356m || this.u != null)) {
                z10 = true;
            }
            if (z10 && this.f1311h0 == null) {
                this.f1311h0 = h.b(this.f1310g0, this);
            } else {
                if (z10 || (onBackInvokedCallback = this.f1311h0) == null) {
                    return;
                }
                h.c(this.f1310g0, onBackInvokedCallback);
                this.f1311h0 = null;
            }
        }
    }

    @Override // androidx.appcompat.view.menu.h.a
    public final boolean a(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
        m mVar;
        Window.Callback callback = this.f1313l.getCallback();
        if (callback != null && !this.R) {
            androidx.appcompat.view.menu.h hVarK = hVar.k();
            m[] mVarArr = this.M;
            int length = mVarArr != null ? mVarArr.length : 0;
            int i10 = 0;
            while (true) {
                if (i10 < length) {
                    mVar = mVarArr[i10];
                    if (mVar != null && mVar.f1352h == hVarK) {
                        break;
                    }
                    i10++;
                } else {
                    mVar = null;
                    break;
                }
            }
            if (mVar != null) {
                return callback.onMenuItemSelected(mVar.f1345a, menuItem);
            }
        }
        return false;
    }

    @Override // androidx.appcompat.view.menu.h.a
    public final void b(androidx.appcompat.view.menu.h hVar) {
        androidx.appcompat.widget.v vVar = this.f1319r;
        if (vVar == null || !vVar.a() || (ViewConfiguration.get(this.f1312k).hasPermanentMenuKey() && !this.f1319r.g())) {
            m mVarE = E(0);
            mVarE.f1357n = true;
            w(mVarE, false);
            J(mVarE, null);
            return;
        }
        Window.Callback callback = this.f1313l.getCallback();
        if (this.f1319r.e()) {
            this.f1319r.b();
            if (this.R) {
                return;
            }
            callback.onPanelClosed(108, E(0).f1352h);
            return;
        }
        if (callback == null || this.R) {
            return;
        }
        if (this.Z && (1 & this.f1304a0) != 0) {
            View decorView = this.f1313l.getDecorView();
            a aVar = this.f1305b0;
            decorView.removeCallbacks(aVar);
            aVar.run();
        }
        m mVarE2 = E(0);
        androidx.appcompat.view.menu.h hVar2 = mVarE2.f1352h;
        if (hVar2 == null || mVarE2.f1358o || !callback.onPreparePanel(0, mVarE2.f1351g, hVar2)) {
            return;
        }
        callback.onMenuOpened(108, mVarE2.f1352h);
        this.f1319r.c();
    }

    @Override // androidx.appcompat.app.k
    public final void c(View view, ViewGroup.LayoutParams layoutParams) {
        A();
        ((ViewGroup) this.B.findViewById(R.id.content)).addView(view, layoutParams);
        this.f1314m.a(this.f1313l.getCallback());
    }

    @Override // androidx.appcompat.app.k
    public final <T extends View> T d(int i10) {
        A();
        return (T) this.f1313l.findViewById(i10);
    }

    @Override // androidx.appcompat.app.k
    public final Context e() {
        return this.f1312k;
    }

    @Override // androidx.appcompat.app.k
    public final void f() {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this.f1312k);
        if (layoutInflaterFrom.getFactory() == null) {
            layoutInflaterFrom.setFactory2(this);
        } else {
            if (layoutInflaterFrom.getFactory2() instanceof AppCompatDelegateImpl) {
                return;
            }
            Log.i("AppCompatDelegate", "The Activity's LayoutInflater already has a Factory installed so we can not install AppCompat's");
        }
    }

    @Override // androidx.appcompat.app.k
    public final void g() {
        if (this.f1316o != null) {
            F();
            if (this.f1316o.f()) {
                return;
            }
            G(0);
        }
    }

    @Override // androidx.appcompat.app.k
    public final void i() throws IllegalAccessException {
        String strC;
        this.P = true;
        r(false, true);
        B();
        Object obj = this.j;
        if (obj instanceof Activity) {
            try {
                Activity activity = (Activity) obj;
                try {
                    strC = h0.j.c(activity, activity.getComponentName());
                } catch (PackageManager.NameNotFoundException e10) {
                    throw new IllegalArgumentException(e10);
                }
            } catch (IllegalArgumentException unused) {
                strC = null;
            }
            if (strC != null) {
                androidx.appcompat.app.a aVar = this.f1316o;
                if (aVar == null) {
                    this.f1306c0 = true;
                } else {
                    aVar.l(true);
                }
            }
            synchronized (androidx.appcompat.app.k.f1430h) {
                androidx.appcompat.app.k.l(this);
                androidx.appcompat.app.k.f1429g.add(new WeakReference<>(this));
            }
        }
        this.S = new Configuration(this.f1312k.getResources().getConfiguration());
        this.Q = true;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x004d  */
    @Override // androidx.appcompat.app.k
    public final void j() {
        if (this.j instanceof Activity) {
            synchronized (androidx.appcompat.app.k.f1430h) {
                androidx.appcompat.app.k.l(this);
            }
        }
        if (this.Z) {
            this.f1313l.getDecorView().removeCallbacks(this.f1305b0);
        }
        this.R = true;
        if (this.T != -100) {
            Object obj = this.j;
            if ((obj instanceof Activity) && ((Activity) obj).isChangingConfigurations()) {
                f1301i0.put(this.j.getClass().getName(), Integer.valueOf(this.T));
            } else {
                f1301i0.remove(this.j.getClass().getName());
            }
        } else {
            f1301i0.remove(this.j.getClass().getName());
        }
        androidx.appcompat.app.a aVar = this.f1316o;
        if (aVar != null) {
            aVar.h();
        }
        l lVar = this.X;
        if (lVar != null) {
            lVar.a();
        }
        j jVar = this.Y;
        if (jVar != null) {
            jVar.a();
        }
    }

    @Override // androidx.appcompat.app.k
    public final void k() {
        F();
        androidx.appcompat.app.a aVar = this.f1316o;
        if (aVar != null) {
            aVar.o(false);
        }
    }

    @Override // androidx.appcompat.app.k
    public final boolean m(int i10) {
        if (i10 == 8) {
            Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature.");
            i10 = 108;
        } else if (i10 == 9) {
            Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature.");
            i10 = 109;
        }
        if (this.K && i10 == 108) {
            return false;
        }
        if (this.G && i10 == 1) {
            this.G = false;
        }
        if (i10 == 1) {
            M();
            this.K = true;
            return true;
        }
        if (i10 == 2) {
            M();
            this.E = true;
            return true;
        }
        if (i10 == 5) {
            M();
            this.F = true;
            return true;
        }
        if (i10 == 10) {
            M();
            this.I = true;
            return true;
        }
        if (i10 == 108) {
            M();
            this.G = true;
            return true;
        }
        if (i10 != 109) {
            return this.f1313l.requestFeature(i10);
        }
        M();
        this.H = true;
        return true;
    }

    @Override // androidx.appcompat.app.k
    public final void n(int i10) {
        A();
        ViewGroup viewGroup = (ViewGroup) this.B.findViewById(R.id.content);
        viewGroup.removeAllViews();
        LayoutInflater.from(this.f1312k).inflate(i10, viewGroup);
        this.f1314m.a(this.f1313l.getCallback());
    }

    @Override // androidx.appcompat.app.k
    public final void o(View view) {
        A();
        ViewGroup viewGroup = (ViewGroup) this.B.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view);
        this.f1314m.a(this.f1313l.getCallback());
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:24:0x0095  */
    @Override // android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        View appCompatRatingBar;
        View view2 = null;
        if (this.f1309f0 == null) {
            int[] iArr = i.a.j;
            Context context2 = this.f1312k;
            TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(iArr);
            String string = typedArrayObtainStyledAttributes.getString(116);
            typedArrayObtainStyledAttributes.recycle();
            if (string == null) {
                this.f1309f0 = new x();
            } else {
                try {
                    this.f1309f0 = (x) context2.getClassLoader().loadClass(string).getDeclaredConstructor(null).newInstance(null);
                } catch (Throwable th2) {
                    Log.i("AppCompatDelegate", "Failed to instantiate custom view inflater " + string + ". Falling back to default.", th2);
                    this.f1309f0 = new x();
                }
            }
        }
        x xVar = this.f1309f0;
        int i10 = b1.f1992a;
        xVar.getClass();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, i.a.f24179y, 0, 0);
        byte b10 = 4;
        int resourceId = typedArrayObtainStyledAttributes2.getResourceId(4, 0);
        if (resourceId != 0) {
            Log.i("AppCompatViewInflater", "app:theme is now deprecated. Please move to using android:theme instead.");
        }
        typedArrayObtainStyledAttributes2.recycle();
        Context cVar = (resourceId == 0 || ((context instanceof n.c) && ((n.c) context).f28510a == resourceId)) ? context : new n.c(context, resourceId);
        str.getClass();
        switch (str.hashCode()) {
            case -1946472170:
                if (!str.equals("RatingBar")) {
                    b10 = -1;
                } else {
                    b10 = 0;
                }
                break;
            case -1455429095:
                if (!str.equals("CheckedTextView")) {
                    b10 = -1;
                } else {
                    b10 = 1;
                }
                break;
            case -1346021293:
                if (!str.equals("MultiAutoCompleteTextView")) {
                    b10 = -1;
                } else {
                    b10 = 2;
                }
                break;
            case -938935918:
                if (!str.equals("TextView")) {
                    b10 = -1;
                } else {
                    b10 = 3;
                }
                break;
            case -937446323:
                if (!str.equals("ImageButton")) {
                    b10 = -1;
                }
                break;
            case -658531749:
                if (!str.equals("SeekBar")) {
                    b10 = -1;
                } else {
                    b10 = 5;
                }
                break;
            case -339785223:
                if (!str.equals("Spinner")) {
                    b10 = -1;
                } else {
                    b10 = 6;
                }
                break;
            case 776382189:
                if (!str.equals("RadioButton")) {
                    b10 = -1;
                } else {
                    b10 = 7;
                }
                break;
            case 799298502:
                if (!str.equals("ToggleButton")) {
                    b10 = -1;
                } else {
                    b10 = 8;
                }
                break;
            case 1125864064:
                if (!str.equals("ImageView")) {
                    b10 = -1;
                } else {
                    b10 = 9;
                }
                break;
            case 1413872058:
                if (!str.equals("AutoCompleteTextView")) {
                    b10 = -1;
                } else {
                    b10 = 10;
                }
                break;
            case 1601505219:
                if (!str.equals("CheckBox")) {
                    b10 = -1;
                } else {
                    b10 = 11;
                }
                break;
            case 1666676343:
                if (!str.equals("EditText")) {
                    b10 = -1;
                } else {
                    b10 = 12;
                }
                break;
            case 2001146706:
                if (!str.equals("Button")) {
                    b10 = -1;
                } else {
                    b10 = 13;
                }
                break;
            default:
                b10 = -1;
                break;
        }
        switch (b10) {
            case 0:
                appCompatRatingBar = new AppCompatRatingBar(cVar, attributeSet);
                break;
            case 1:
                appCompatRatingBar = new AppCompatCheckedTextView(cVar, attributeSet);
                break;
            case 2:
                appCompatRatingBar = new AppCompatMultiAutoCompleteTextView(cVar, attributeSet);
                break;
            case 3:
                appCompatRatingBar = xVar.e(cVar, attributeSet);
                break;
            case 4:
                appCompatRatingBar = new AppCompatImageButton(cVar, attributeSet);
                break;
            case 5:
                appCompatRatingBar = new AppCompatSeekBar(cVar, attributeSet);
                break;
            case 6:
                appCompatRatingBar = new AppCompatSpinner(cVar, attributeSet, studio.scillarium.ottnavigator.R.attr.spinnerStyle);
                break;
            case 7:
                appCompatRatingBar = xVar.d(cVar, attributeSet);
                break;
            case 8:
                appCompatRatingBar = new AppCompatToggleButton(cVar, attributeSet);
                break;
            case 9:
                appCompatRatingBar = new AppCompatImageView(cVar, attributeSet);
                break;
            case 10:
                appCompatRatingBar = xVar.a(cVar, attributeSet);
                break;
            case 11:
                appCompatRatingBar = xVar.c(cVar, attributeSet);
                break;
            case 12:
                appCompatRatingBar = new AppCompatEditText(cVar, attributeSet);
                break;
            case 13:
                appCompatRatingBar = xVar.b(cVar, attributeSet);
                break;
            default:
                appCompatRatingBar = null;
                break;
        }
        if (appCompatRatingBar == null && context != cVar) {
            Object[] objArr = xVar.f1459a;
            if (str.equals("view")) {
                str = attributeSet.getAttributeValue(null, "class");
            }
            try {
                objArr[0] = cVar;
                objArr[1] = attributeSet;
                if (-1 == str.indexOf(46)) {
                    int i11 = 0;
                    while (true) {
                        String[] strArr = x.f1457g;
                        if (i11 >= 3) {
                            objArr[0] = null;
                            objArr[1] = null;
                            break;
                        }
                        View viewF = xVar.f(cVar, str, strArr[i11]);
                        if (viewF != null) {
                            objArr[0] = null;
                            objArr[1] = null;
                            view2 = viewF;
                            break;
                        }
                        i11++;
                    }
                } else {
                    View viewF2 = xVar.f(cVar, str, null);
                    objArr[0] = null;
                    objArr[1] = null;
                    view2 = viewF2;
                }
            } catch (Exception unused) {
                objArr[0] = null;
                objArr[1] = null;
            } catch (Throwable th3) {
                objArr[0] = null;
                objArr[1] = null;
                throw th3;
            }
            appCompatRatingBar = view2;
        }
        if (appCompatRatingBar != null) {
            Context context3 = appCompatRatingBar.getContext();
            if ((context3 instanceof ContextWrapper) && appCompatRatingBar.hasOnClickListeners()) {
                TypedArray typedArrayObtainStyledAttributes3 = context3.obtainStyledAttributes(attributeSet, x.f1453c);
                String string2 = typedArrayObtainStyledAttributes3.getString(0);
                if (string2 != null) {
                    appCompatRatingBar.setOnClickListener(new x.a(appCompatRatingBar, string2));
                }
                typedArrayObtainStyledAttributes3.recycle();
            }
            if (Build.VERSION.SDK_INT <= 28) {
                TypedArray typedArrayObtainStyledAttributes4 = cVar.obtainStyledAttributes(attributeSet, x.f1454d);
                if (typedArrayObtainStyledAttributes4.hasValue(0)) {
                    boolean z10 = typedArrayObtainStyledAttributes4.getBoolean(0, false);
                    WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                    new h0(studio.scillarium.ottnavigator.R.id.tag_accessibility_heading, Boolean.class, 0, 28).c(appCompatRatingBar, Boolean.valueOf(z10));
                }
                typedArrayObtainStyledAttributes4.recycle();
                TypedArray typedArrayObtainStyledAttributes5 = cVar.obtainStyledAttributes(attributeSet, x.f1455e);
                if (typedArrayObtainStyledAttributes5.hasValue(0)) {
                    i0.r(appCompatRatingBar, typedArrayObtainStyledAttributes5.getString(0));
                }
                typedArrayObtainStyledAttributes5.recycle();
                TypedArray typedArrayObtainStyledAttributes6 = cVar.obtainStyledAttributes(attributeSet, x.f1456f);
                if (typedArrayObtainStyledAttributes6.hasValue(0)) {
                    boolean z11 = typedArrayObtainStyledAttributes6.getBoolean(0, false);
                    WeakHashMap<View, p0> weakHashMap2 = i0.f33904a;
                    new e0(studio.scillarium.ottnavigator.R.id.tag_screen_reader_focusable, Boolean.class, 0, 28).c(appCompatRatingBar, Boolean.valueOf(z11));
                }
                typedArrayObtainStyledAttributes6.recycle();
            }
        }
        return appCompatRatingBar;
    }

    @Override // android.view.LayoutInflater.Factory
    public final View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }

    @Override // androidx.appcompat.app.k
    public final void p(View view, ViewGroup.LayoutParams layoutParams) {
        A();
        ViewGroup viewGroup = (ViewGroup) this.B.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view, layoutParams);
        this.f1314m.a(this.f1313l.getCallback());
    }

    @Override // androidx.appcompat.app.k
    public final void q(CharSequence charSequence) {
        this.f1318q = charSequence;
        androidx.appcompat.widget.v vVar = this.f1319r;
        if (vVar != null) {
            vVar.setWindowTitle(charSequence);
            return;
        }
        androidx.appcompat.app.a aVar = this.f1316o;
        if (aVar != null) {
            aVar.r(charSequence);
            return;
        }
        TextView textView = this.C;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }

    /* JADX WARN: Code duplicated, block: B:170:0x0229  */
    /* JADX WARN: Code duplicated, block: B:71:0x00f9  */
    /* JADX WARN: Multi-variable type inference failed */
    public final boolean r(boolean z10, boolean z11) throws IllegalAccessException {
        int i10;
        boolean z12;
        boolean z13;
        boolean z14;
        Map map;
        boolean z15;
        Object obj;
        Object obj2;
        int i11;
        if (this.R) {
            return false;
        }
        int i12 = this.T;
        if (i12 == -100) {
            i12 = androidx.appcompat.app.k.f1424b;
        }
        Context context = this.f1312k;
        int iH = H(i12, context);
        int i13 = Build.VERSION.SDK_INT;
        Object obj3 = null;
        p0.f fVarT = i13 < 33 ? t(context) : null;
        if (!z11 && fVarT != null) {
            fVarT = D(context.getResources().getConfiguration());
        }
        Configuration configurationX = x(context, iH, fVarT, null, false);
        boolean z16 = this.W;
        Object obj4 = this.j;
        if (z16 || !(obj4 instanceof Activity)) {
            this.W = true;
            i10 = this.V;
        } else {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager == null) {
                i10 = 0;
            } else {
                if (i13 >= 29) {
                    i11 = 269221888;
                } else {
                    i11 = i13 >= 24 ? 786432 : 0;
                }
                try {
                    ActivityInfo activityInfo = packageManager.getActivityInfo(new ComponentName(context, obj4.getClass()), i11);
                    if (activityInfo != null) {
                        this.V = activityInfo.configChanges;
                    }
                } catch (PackageManager.NameNotFoundException unused) {
                    this.V = 0;
                }
                this.W = true;
                i10 = this.V;
            }
        }
        Configuration configuration = this.S;
        if (configuration == null) {
            configuration = context.getResources().getConfiguration();
        }
        int i14 = configuration.uiMode & 48;
        int i15 = configurationX.uiMode & 48;
        p0.f fVarD = D(configuration);
        p0.f fVarD2 = fVarT == null ? null : D(configurationX);
        int i16 = i14 != i15 ? 512 : 0;
        if (fVarD2 != null && !fVarD.equals(fVarD2)) {
            i16 |= 8196;
        }
        if (((~i10) & i16) != 0 && z10 && this.P && ((f1303k0 || this.Q) && (obj4 instanceof Activity))) {
            Activity activity = (Activity) obj4;
            if (activity.isChild()) {
                z12 = false;
            } else {
                int i17 = Build.VERSION.SDK_INT;
                if (i17 >= 31 && (i16 & 8192) != 0) {
                    activity.getWindow().getDecorView().setLayoutDirection(configurationX.getLayoutDirection());
                }
                if (i17 >= 28) {
                    activity.recreate();
                } else {
                    new Handler(activity.getMainLooper()).post(new com.applovin.impl.adview.r(activity, 9));
                }
                z12 = true;
            }
        } else {
            z12 = false;
        }
        if (z12 || i16 == 0) {
            z13 = z12;
        } else {
            boolean z17 = (i16 & i10) == i16;
            Resources resources = context.getResources();
            Configuration configuration2 = new Configuration(resources.getConfiguration());
            configuration2.uiMode = (resources.getConfiguration().uiMode & (-49)) | i15;
            if (fVarD2 != null) {
                p0.h hVar = fVarD2.f30758a;
                if (Build.VERSION.SDK_INT >= 24) {
                    f.d(configuration2, fVarD2);
                } else {
                    configuration2.setLocale(hVar.get(0));
                    configuration2.setLayoutDirection(hVar.get(0));
                }
            }
            resources.updateConfiguration(configuration2, null);
            int i18 = Build.VERSION.SDK_INT;
            if (i18 < 26 && i18 < 28) {
                if (i18 >= 24) {
                    if (!y.f1471h) {
                        try {
                            Field declaredField = Resources.class.getDeclaredField("mResourcesImpl");
                            y.f1470g = declaredField;
                            declaredField.setAccessible(true);
                        } catch (NoSuchFieldException e10) {
                            Log.e("ResourcesFlusher", "Could not retrieve Resources#mResourcesImpl field", e10);
                        }
                        y.f1471h = true;
                    }
                    Field field = y.f1470g;
                    if (field != null) {
                        try {
                            obj2 = field.get(resources);
                        } catch (IllegalAccessException e11) {
                            Log.e("ResourcesFlusher", "Could not retrieve value from Resources#mResourcesImpl", e11);
                            obj2 = null;
                        }
                        if (obj2 != null) {
                            if (!y.f1465b) {
                                try {
                                    Field declaredField2 = obj2.getClass().getDeclaredField("mDrawableCache");
                                    y.f1464a = declaredField2;
                                    declaredField2.setAccessible(true);
                                } catch (NoSuchFieldException e12) {
                                    Log.e("ResourcesFlusher", "Could not retrieve ResourcesImpl#mDrawableCache field", e12);
                                }
                                y.f1465b = true;
                            }
                            Field field2 = y.f1464a;
                            if (field2 != null) {
                                try {
                                    obj3 = field2.get(obj2);
                                } catch (IllegalAccessException e13) {
                                    Log.e("ResourcesFlusher", "Could not retrieve value from ResourcesImpl#mDrawableCache", e13);
                                }
                            }
                            if (obj3 != null) {
                                y.a(obj3);
                            }
                        }
                    }
                } else if (i18 >= 23) {
                    if (!y.f1465b) {
                        try {
                            Field declaredField3 = Resources.class.getDeclaredField("mDrawableCache");
                            y.f1464a = declaredField3;
                            z15 = true;
                            try {
                                declaredField3.setAccessible(true);
                            } catch (NoSuchFieldException e14) {
                                e = e14;
                                Log.e("ResourcesFlusher", "Could not retrieve Resources#mDrawableCache field", e);
                            }
                        } catch (NoSuchFieldException e15) {
                            e = e15;
                            z15 = true;
                        }
                        y.f1465b = z15;
                    }
                    Field field3 = y.f1464a;
                    if (field3 != null) {
                        try {
                            obj = field3.get(resources);
                        } catch (IllegalAccessException e16) {
                            Log.e("ResourcesFlusher", "Could not retrieve value from Resources#mDrawableCache", e16);
                            obj = null;
                        }
                    } else {
                        obj = null;
                    }
                    if (obj != null) {
                        y.a(obj);
                    }
                } else {
                    if (!y.f1465b) {
                        try {
                            Field declaredField4 = Resources.class.getDeclaredField("mDrawableCache");
                            y.f1464a = declaredField4;
                            z14 = true;
                            try {
                                declaredField4.setAccessible(true);
                            } catch (NoSuchFieldException e17) {
                                e = e17;
                                Log.e("ResourcesFlusher", "Could not retrieve Resources#mDrawableCache field", e);
                            }
                        } catch (NoSuchFieldException e18) {
                            e = e18;
                            z14 = true;
                        }
                        y.f1465b = z14;
                    }
                    Field field4 = y.f1464a;
                    if (field4 != null) {
                        try {
                            map = (Map) field4.get(resources);
                        } catch (IllegalAccessException e19) {
                            Log.e("ResourcesFlusher", "Could not retrieve value from Resources#mDrawableCache", e19);
                            map = null;
                        }
                        if (map != null) {
                            map.clear();
                        }
                    }
                }
            }
            int i19 = this.U;
            if (i19 != 0) {
                context.setTheme(i19);
                if (Build.VERSION.SDK_INT >= 23) {
                    context.getTheme().applyStyle(this.U, true);
                }
            }
            if (z17 && (obj4 instanceof Activity)) {
                Activity activity2 = (Activity) obj4;
                if (activity2 instanceof androidx.lifecycle.r) {
                    if (((androidx.lifecycle.r) activity2).getLifecycle().b().a(androidx.lifecycle.k.b.f2958c)) {
                        activity2.onConfigurationChanged(configuration2);
                    }
                } else if (this.Q && !this.R) {
                    activity2.onConfigurationChanged(configuration2);
                }
            }
            z13 = true;
        }
        if (fVarD2 != null) {
            p0.f fVarD3 = D(context.getResources().getConfiguration());
            if (Build.VERSION.SDK_INT >= 24) {
                f.c(fVarD3);
            } else {
                Locale.setDefault(fVarD3.f30758a.get(0));
            }
        }
        if (i12 == 0) {
            C(context).e();
        } else {
            l lVar = this.X;
            if (lVar != null) {
                lVar.a();
            }
        }
        if (i12 == 3) {
            if (this.Y == null) {
                this.Y = new j(context);
            }
            this.Y.e();
        } else {
            j jVar = this.Y;
            if (jVar != null) {
                jVar.a();
            }
        }
        return z13;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0074  */
    public final void s(Window window) {
        Drawable drawableG;
        OnBackInvokedDispatcher onBackInvokedDispatcher;
        OnBackInvokedCallback onBackInvokedCallback;
        int resourceId;
        if (this.f1313l != null) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        Window.Callback callback = window.getCallback();
        if (callback instanceof i) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        i iVar = new i(callback);
        this.f1314m = iVar;
        window.setCallback(iVar);
        Context context = this.f1312k;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes((AttributeSet) null, f1302j0);
        if (!typedArrayObtainStyledAttributes.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0)) == 0) {
            drawableG = null;
        } else {
            androidx.appcompat.widget.f fVarA = androidx.appcompat.widget.f.a();
            synchronized (fVarA) {
                drawableG = fVarA.f2028a.g(context, true, resourceId);
            }
        }
        if (drawableG != null) {
            window.setBackgroundDrawable(drawableG);
        }
        typedArrayObtainStyledAttributes.recycle();
        this.f1313l = window;
        if (Build.VERSION.SDK_INT < 33 || (onBackInvokedDispatcher = this.f1310g0) != null) {
            return;
        }
        Object obj = this.j;
        if (onBackInvokedDispatcher != null && (onBackInvokedCallback = this.f1311h0) != null) {
            h.c(onBackInvokedDispatcher, onBackInvokedCallback);
            this.f1311h0 = null;
        }
        if (obj instanceof Activity) {
            Activity activity = (Activity) obj;
            if (activity.getWindow() != null) {
                this.f1310g0 = h.a(activity);
            } else {
                this.f1310g0 = null;
            }
        } else {
            this.f1310g0 = null;
        }
        N();
    }

    public final void u(int i10, m mVar, androidx.appcompat.view.menu.h hVar) {
        if (hVar == null) {
            if (mVar == null && i10 >= 0) {
                m[] mVarArr = this.M;
                if (i10 < mVarArr.length) {
                    mVar = mVarArr[i10];
                }
            }
            if (mVar != null) {
                hVar = mVar.f1352h;
            }
        }
        if ((mVar == null || mVar.f1356m) && !this.R) {
            i iVar = this.f1314m;
            Window.Callback callback = this.f1313l.getCallback();
            iVar.getClass();
            try {
                iVar.f1336e = true;
                callback.onPanelClosed(i10, hVar);
            } finally {
                iVar.f1336e = false;
            }
        }
    }

    public final void v(androidx.appcompat.view.menu.h hVar) {
        if (this.L) {
            return;
        }
        this.L = true;
        this.f1319r.l();
        Window.Callback callback = this.f1313l.getCallback();
        if (callback != null && !this.R) {
            callback.onPanelClosed(108, hVar);
        }
        this.L = false;
    }

    public final void w(m mVar, boolean z10) {
        ViewGroup viewGroup;
        androidx.appcompat.widget.v vVar;
        if (z10 && mVar.f1345a == 0 && (vVar = this.f1319r) != null && vVar.e()) {
            v(mVar.f1352h);
            return;
        }
        WindowManager windowManager = (WindowManager) this.f1312k.getSystemService("window");
        if (windowManager != null && mVar.f1356m && (viewGroup = mVar.f1349e) != null) {
            windowManager.removeView(viewGroup);
            if (z10) {
                u(mVar.f1345a, mVar, null);
            }
        }
        mVar.f1354k = false;
        mVar.f1355l = false;
        mVar.f1356m = false;
        mVar.f1350f = null;
        mVar.f1357n = true;
        if (this.N == mVar) {
            this.N = null;
        }
        if (mVar.f1345a == 0) {
            N();
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x003f  */
    /* JADX WARN: Code duplicated, block: B:23:0x004a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:24:0x004c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x0050  */
    /* JADX WARN: Code duplicated, block: B:28:0x0056  */
    /* JADX WARN: Code duplicated, block: B:30:0x005e  */
    /* JADX WARN: Code duplicated, block: B:32:0x0062  */
    /* JADX WARN: Code duplicated, block: B:35:0x006b  */
    /* JADX WARN: Code duplicated, block: B:38:0x006f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x0071 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:41:0x0075  */
    /* JADX WARN: Code duplicated, block: B:44:0x007b  */
    /* JADX WARN: Code duplicated, block: B:58:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:60:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:71:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:74:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:76:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:78:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:80:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:83:0x00fe A[RETURN] */
    public final boolean y(KeyEvent keyEvent) {
        View decorView;
        int keyCode;
        m mVarE;
        androidx.appcompat.widget.v vVar;
        Context context;
        boolean z10;
        boolean zB;
        boolean zL;
        AudioManager audioManager;
        m mVarE2;
        Object obj = this.j;
        if ((!(obj instanceof t0.h.a) && !(obj instanceof w)) || (decorView = this.f1313l.getDecorView()) == null || !t0.h.a(decorView, keyEvent)) {
            if (keyEvent.getKeyCode() == 82) {
                i iVar = this.f1314m;
                Window.Callback callback = this.f1313l.getCallback();
                iVar.getClass();
                try {
                    iVar.f1335d = true;
                    boolean zDispatchKeyEvent = callback.dispatchKeyEvent(keyEvent);
                    iVar.f1335d = false;
                    if (!zDispatchKeyEvent) {
                        keyCode = keyEvent.getKeyCode();
                        if (keyEvent.getAction() == 0) {
                            if (keyCode != 4) {
                                this.O = (keyEvent.getFlags() & 128) != 0;
                                return false;
                            }
                            if (keyCode == 82) {
                                if (keyEvent.getRepeatCount() == 0) {
                                    mVarE2 = E(0);
                                    if (!mVarE2.f1356m) {
                                        L(mVarE2, keyEvent);
                                        return true;
                                    }
                                }
                            }
                            return false;
                        }
                        if (keyCode != 4) {
                            if (keyCode == 82) {
                                if (this.u == null) {
                                    mVarE = E(0);
                                    vVar = this.f1319r;
                                    context = this.f1312k;
                                    if (vVar != null || !vVar.a() || ViewConfiguration.get(context).hasPermanentMenuKey()) {
                                        z10 = mVarE.f1356m;
                                        if (!z10 || mVarE.f1355l) {
                                            w(mVarE, true);
                                            zB = z10;
                                        } else if (mVarE.f1354k) {
                                            if (mVarE.f1358o) {
                                                mVarE.f1354k = false;
                                                zL = L(mVarE, keyEvent);
                                            } else {
                                                zL = true;
                                            }
                                            if (zL) {
                                                J(mVarE, keyEvent);
                                                zB = true;
                                            } else {
                                                zB = false;
                                            }
                                        } else {
                                            zB = false;
                                        }
                                    } else if (this.f1319r.e()) {
                                        zB = this.f1319r.b();
                                    } else if (this.R || !L(mVarE, keyEvent)) {
                                        zB = false;
                                    } else {
                                        zB = this.f1319r.c();
                                    }
                                    if (zB) {
                                        audioManager = (AudioManager) context.getApplicationContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                                        if (audioManager != null) {
                                            audioManager.playSoundEffect(0);
                                            return true;
                                        }
                                        Log.w("AppCompatDelegate", "Couldn't get audio manager");
                                        return true;
                                    }
                                }
                            }
                            return false;
                        }
                        if (I()) {
                            return false;
                        }
                    }
                } catch (Throwable th2) {
                    iVar.f1335d = false;
                    throw th2;
                }
            } else {
                keyCode = keyEvent.getKeyCode();
                if (keyEvent.getAction() == 0) {
                    if (keyCode != 4) {
                        this.O = (keyEvent.getFlags() & 128) != 0;
                        return false;
                    }
                    if (keyCode == 82) {
                        if (keyEvent.getRepeatCount() == 0) {
                            mVarE2 = E(0);
                            if (!mVarE2.f1356m) {
                                L(mVarE2, keyEvent);
                                return true;
                            }
                        }
                    }
                    return false;
                }
                if (keyCode != 4) {
                    if (keyCode == 82) {
                        if (this.u == null) {
                            mVarE = E(0);
                            vVar = this.f1319r;
                            context = this.f1312k;
                            if (vVar != null) {
                                z10 = mVarE.f1356m;
                                if (z10) {
                                    w(mVarE, true);
                                    zB = z10;
                                } else {
                                    w(mVarE, true);
                                    zB = z10;
                                }
                            } else {
                                z10 = mVarE.f1356m;
                                if (z10) {
                                    w(mVarE, true);
                                    zB = z10;
                                } else {
                                    w(mVarE, true);
                                    zB = z10;
                                }
                            }
                            if (zB) {
                                audioManager = (AudioManager) context.getApplicationContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                                if (audioManager != null) {
                                    audioManager.playSoundEffect(0);
                                    return true;
                                }
                                Log.w("AppCompatDelegate", "Couldn't get audio manager");
                                return true;
                            }
                        }
                    }
                    return false;
                }
                if (I()) {
                    return false;
                }
            }
        }
        return true;
    }

    public final void z(int i10) {
        m mVarE = E(i10);
        if (mVarE.f1352h != null) {
            Bundle bundle = new Bundle();
            mVarE.f1352h.t(bundle);
            if (bundle.size() > 0) {
                mVarE.f1359p = bundle;
            }
            mVarE.f1352h.w();
            mVarE.f1352h.clear();
        }
        mVarE.f1358o = true;
        mVarE.f1357n = true;
        if ((i10 == 108 || i10 == 0) && this.f1319r != null) {
            m mVarE2 = E(0);
            mVarE2.f1354k = false;
            L(mVarE2, null);
        }
    }
}
