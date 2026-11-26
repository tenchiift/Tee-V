package androidx.appcompat.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.c1;
import com.google.android.gms.common.Feature;
import com.google.android.gms.internal.cast.c2;
import com.google.android.gms.internal.cast.c3;
import com.google.android.gms.internal.cast.j0;
import com.google.android.gms.internal.cast.l5;
import com.google.android.gms.internal.cast.z1;
import com.google.android.gms.tasks.OnFailureListener;
import com.google.android.gms.tasks.OnSuccessListener;
import j$.util.DesugarCollections;
import java.lang.reflect.Method;
import java.nio.charset.Charset;
import java.util.Collections;
import java.util.Locale;
import java.util.Set;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.p0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class m implements t0.t, OnFailureListener, OnSuccessListener, z3.b.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f1439a;

    public /* synthetic */ m(Object obj) {
        this.f1439a = obj;
    }

    @Override // t0.t
    public x0 a(View view, x0 x0Var) {
        boolean z10;
        x0.g cVar;
        boolean z11;
        x0 x0VarB = x0Var;
        int iD = x0VarB.d();
        AppCompatDelegateImpl appCompatDelegateImpl = (AppCompatDelegateImpl) this.f1439a;
        Context context = appCompatDelegateImpl.f1312k;
        int iD2 = x0VarB.d();
        ActionBarContextView actionBarContextView = appCompatDelegateImpl.f1322v;
        if (actionBarContextView == null || !(actionBarContextView.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) {
            z10 = false;
        } else {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) appCompatDelegateImpl.f1322v.getLayoutParams();
            boolean z12 = true;
            if (appCompatDelegateImpl.f1322v.isShown()) {
                if (appCompatDelegateImpl.f1307d0 == null) {
                    appCompatDelegateImpl.f1307d0 = new Rect();
                    appCompatDelegateImpl.f1308e0 = new Rect();
                }
                Rect rect = appCompatDelegateImpl.f1307d0;
                Rect rect2 = appCompatDelegateImpl.f1308e0;
                rect.set(x0VarB.b(), x0VarB.d(), x0VarB.c(), x0VarB.a());
                ViewGroup viewGroup = appCompatDelegateImpl.B;
                if (Build.VERSION.SDK_INT >= 29) {
                    boolean z13 = c1.f1999a;
                    c1.a.a(viewGroup, rect, rect2);
                } else {
                    if (!c1.f1999a) {
                        c1.f1999a = true;
                        try {
                            Method declaredMethod = View.class.getDeclaredMethod("computeFitSystemWindows", Rect.class, Rect.class);
                            c1.f2000b = declaredMethod;
                            if (!declaredMethod.isAccessible()) {
                                c1.f2000b.setAccessible(true);
                            }
                        } catch (NoSuchMethodException unused) {
                        }
                    }
                    Method method = c1.f2000b;
                    if (method != null) {
                        try {
                            method.invoke(viewGroup, rect, rect2);
                        } catch (Exception unused2) {
                        }
                    }
                }
                int i10 = rect.top;
                int i11 = rect.left;
                int i12 = rect.right;
                x0 x0VarI = i0.i(appCompatDelegateImpl.B);
                int iB = x0VarI == null ? 0 : x0VarI.b();
                int iC = x0VarI == null ? 0 : x0VarI.c();
                if (marginLayoutParams.topMargin == i10 && marginLayoutParams.leftMargin == i11 && marginLayoutParams.rightMargin == i12) {
                    z11 = false;
                } else {
                    marginLayoutParams.topMargin = i10;
                    marginLayoutParams.leftMargin = i11;
                    marginLayoutParams.rightMargin = i12;
                    z11 = true;
                }
                if (i10 <= 0 || appCompatDelegateImpl.D != null) {
                    View view2 = appCompatDelegateImpl.D;
                    if (view2 != null) {
                        ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) view2.getLayoutParams();
                        int i13 = marginLayoutParams2.height;
                        int i14 = marginLayoutParams.topMargin;
                        if (i13 != i14 || marginLayoutParams2.leftMargin != iB || marginLayoutParams2.rightMargin != iC) {
                            marginLayoutParams2.height = i14;
                            marginLayoutParams2.leftMargin = iB;
                            marginLayoutParams2.rightMargin = iC;
                            appCompatDelegateImpl.D.setLayoutParams(marginLayoutParams2);
                        }
                    }
                } else {
                    View view3 = new View(context);
                    appCompatDelegateImpl.D = view3;
                    view3.setVisibility(8);
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, marginLayoutParams.topMargin, 51);
                    layoutParams.leftMargin = iB;
                    layoutParams.rightMargin = iC;
                    appCompatDelegateImpl.B.addView(appCompatDelegateImpl.D, -1, layoutParams);
                }
                View view4 = appCompatDelegateImpl.D;
                z12 = view4 != null;
                if (z12 && view4.getVisibility() != 0) {
                    View view5 = appCompatDelegateImpl.D;
                    view5.setBackgroundColor((view5.getWindowSystemUiVisibility() & 8192) != 0 ? j0.a.b(R.color.abc_decor_view_status_guard_light, context) : j0.a.b(R.color.abc_decor_view_status_guard, context));
                }
                if (!appCompatDelegateImpl.I && z12) {
                    iD2 = 0;
                }
                z10 = z12;
                z12 = z11;
            } else if (marginLayoutParams.topMargin != 0) {
                marginLayoutParams.topMargin = 0;
                z10 = false;
            } else {
                z10 = false;
                z12 = false;
            }
            if (z12) {
                appCompatDelegateImpl.f1322v.setLayoutParams(marginLayoutParams);
            }
        }
        View view6 = appCompatDelegateImpl.D;
        if (view6 != null) {
            view6.setVisibility(z10 ? 0 : 8);
        }
        if (iD != iD2) {
            int iB2 = x0VarB.b();
            int iC2 = x0VarB.c();
            int iA = x0VarB.a();
            int i15 = Build.VERSION.SDK_INT;
            if (i15 >= 34) {
                cVar = new x0.f(x0VarB);
            } else if (i15 >= 31) {
                cVar = new x0.e(x0VarB);
            } else if (i15 >= 30) {
                cVar = new x0.d(x0VarB);
            } else {
                cVar = i15 >= 29 ? new x0.c(x0VarB) : new x0.b(x0VarB);
            }
            cVar.g(l0.b.c(iB2, iD2, iC2, iA));
            x0VarB = cVar.b();
        }
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        WindowInsets windowInsetsF = x0VarB.f();
        if (windowInsetsF == null) {
            return x0VarB;
        }
        WindowInsets windowInsetsB = i0.c.b(view, windowInsetsF);
        return !windowInsetsB.equals(windowInsetsF) ? x0.g(view, windowInsetsB) : x0VarB;
    }

    @Override // z3.b.a
    public Object execute() {
        return Integer.valueOf(((y3.c) this.f1439a).e());
    }

    @Override // com.google.android.gms.tasks.OnFailureListener
    public void onFailure(Exception exc) {
        com.google.android.gms.internal.cast.i iVar = (com.google.android.gms.internal.cast.i) this.f1439a;
        o7.b bVar = com.google.android.gms.internal.cast.i.f11016f;
        Log.w(bVar.f29671a, bVar.d("Error storing session", new Object[0]), exc);
        l5<Void> l5Var = iVar.f11020d;
        if (l5Var != null) {
            l5Var.cancel(false);
        }
    }

    @Override // com.google.android.gms.tasks.OnSuccessListener
    public void onSuccess(Object obj) {
        Set setSingleton;
        byte[] bytes;
        final j7.b bVar = (j7.b) this.f1439a;
        Bundle bundle = (Bundle) obj;
        boolean z10 = bundle.getBoolean("com.google.android.gms.cast.FLAG_CLIENT_SESSION_ANALYTICS_ENABLED");
        boolean z11 = bundle.getBoolean("com.google.android.gms.cast.FLAG_CLIENT_FEATURE_USAGE_ANALYTICS_ENABLED");
        if (!z10) {
            if (!z11) {
                return;
            } else {
                z11 = true;
            }
        }
        String packageName = bVar.f25572a.getPackageName();
        Locale locale = Locale.ROOT;
        String strD = a9.a.d(bVar.f25572a.getPackageName(), ".client_cast_analytics_data");
        s3.k.b(bVar.f25572a);
        s3.k kVarA = s3.k.a();
        q3.a aVar = q3.a.f31137e;
        kVarA.getClass();
        if (aVar != null) {
            aVar.getClass();
            setSingleton = DesugarCollections.unmodifiableSet(q3.a.f31136d);
        } else {
            setSingleton = Collections.singleton(new p3.b("proto"));
        }
        p3.c cVar = p3.c.f30779a;
        aVar.getClass();
        String str = aVar.f31138a;
        String str2 = aVar.f31139b;
        if (str2 == null && str == null) {
            bytes = null;
        } else {
            if (str2 == null) {
                str2 = "";
            }
            bytes = a9.a.e("1$", str, "\\", str2).getBytes(Charset.forName("UTF-8"));
        }
        s3.c cVar2 = new s3.c("cct", bytes, cVar);
        p3.b bVar2 = new p3.b("proto");
        if (!setSingleton.contains(bVar2)) {
            throw new IllegalArgumentException(String.format("%s is not supported byt this factory. Supported encodings are: %s.", bVar2, setSingleton));
        }
        s3.j jVar = new s3.j(cVar2, bVar2, kVarA);
        long j = bundle.getLong("com.google.android.gms.cast.FLAG_FIRELOG_UPLOAD_MODE");
        final SharedPreferences sharedPreferences = bVar.f25572a.getApplicationContext().getSharedPreferences(strD, 0);
        final j0 j0Var = new j0(sharedPreferences, jVar, j);
        if (z10) {
            o7.z zVar = new o7.z(bVar.f25572a);
            com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
            aVarA.f10763a = new ff.c(zVar, new String[]{"com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_ERROR", "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_CHANGE_REASON"});
            aVarA.f10765c = new Feature[]{i7.m.f24453c};
            aVarA.f10764b = false;
            aVarA.f10766d = 8426;
            zVar.c(0, aVarA.a()).addOnSuccessListener(new OnSuccessListener() { // from class: j7.b0
                @Override // com.google.android.gms.tasks.OnSuccessListener
                public final void onSuccess(Object obj2) {
                    b bVar3 = bVar;
                    g gVar = bVar3.f25574c;
                    t7.g.f(gVar);
                    String packageName2 = bVar3.f25572a.getPackageName();
                    gVar.a(new bb.a(new z1(sharedPreferences, j0Var, (Bundle) obj2, packageName2)));
                }
            });
        }
        if (z11) {
            o7.b bVar3 = c3.f10960i;
            synchronized (c3.class) {
                if (c3.f10961k == null) {
                    c3.f10961k = new c3(sharedPreferences, j0Var, packageName);
                }
            }
            c3.a(c2.CAST_CONTEXT);
        }
    }
}
