package vh;

import ah.e2;
import ah.l4;
import ah.m2;
import ah.u1;
import ah.v1;
import ah.z3;
import android.animation.AnimatorInflater;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Display;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ListView;
import android.widget.Toast;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import com.google.android.material.snackbar.Snackbar;
import com.google.android.material.snackbar.SnackbarContentLayout;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import kg.f3;
import kg.g3;
import oh.j2;
import sh.a3;
import sh.b2;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.EditProviderActivity;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class m1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f35931a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f35932b = new cc.n(new bg.c(17));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f35933c = 307;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final LruCache<Integer, Integer> f35934d = new LruCache<>(10);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f35935e;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f35936a;

        public final boolean a(int i10, KeyEvent keyEvent) {
            if (keyEvent.getAction() != 0) {
                return false;
            }
            if ((!k0.f35916b.contains(Integer.valueOf(i10)) && !k0.f35915a.contains(Integer.valueOf(i10)) && !k0.f35917c.contains(Integer.valueOf(i10))) || this.f35936a) {
                return false;
            }
            if (keyEvent.getRepeatCount() > 0) {
                cc.n nVar = ag.g0.f588c;
                return true;
            }
            this.f35936a = true;
            return false;
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f35937a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f35938b;

        public b(View view, String str) {
            this.f35937a = view;
            this.f35938b = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                boolean z10 = m1.f35931a;
                m1.C(this.f35937a, this.f35938b, null);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ String f35939a;

        public c(String str) {
            this.f35939a = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                Toast.makeText(studio.scillarium.ottnavigator.b.a.a(), this.f35939a, 0).show();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0080  */
    /* JADX WARN: Code duplicated, block: B:40:0x0083  */
    public static void A(Activity activity) {
        String str;
        int i10;
        int i11;
        if (n()) {
            pc.a aVar = null;
            if (kg.a.f26496c) {
                String strE = z.f36032b;
                if (strE == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
                    String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
                    if (language == null) {
                        language = Locale.getDefault().getLanguage();
                    }
                    strE = ag.h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
                    if (strE == null) {
                        strE = language;
                    }
                    z.f36032b = strE;
                }
                int iHashCode = strE.hashCode();
                if (iHashCode != 3139) {
                    if (iHashCode != 3651) {
                        if (iHashCode != 3710) {
                            if (iHashCode == 3734 && strE.equals("uk")) {
                                str = "ottnavigator";
                            }
                        } else if (strE.equals(cz.f14672a)) {
                            str = "ottnav_tr";
                        }
                        str = "ottnav_global";
                    } else if (strE.equals("ru")) {
                        str = "ottnavigator";
                    } else {
                        str = "ottnav_global";
                    }
                } else if (strE.equals("be")) {
                    str = "ottnavigator";
                } else {
                    str = "ottnav_global";
                }
            } else {
                str = null;
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_btn_help), aVar, 4);
            int i12 = 1;
            if (kg.a.f26497d != null) {
                i10 = 1;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.help_faq), null, null, false, false, new gg.a(14), null, null, null, null, null, false, null, null, false, new oh.l(activity, i12), 65502);
            } else {
                i10 = 1;
            }
            if (kg.a.f26495b != null) {
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_contact_via_email);
                if (string.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string.charAt(0);
                    string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, i10);
                }
                hVar.i(string);
                i11 = 0;
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_tpl), null, null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new m2(activity, 22), 65502);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_premium), null, null, false, false, new gg.a(16), null, null, null, null, null, false, null, null, false, new kg.n(activity, 2), 65502);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_feature), null, null, false, false, new gg.a(17), null, null, null, null, null, false, null, null, false, new u1(activity, 14), 65502);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_bug), null, null, false, false, new gg.a(18), null, null, null, null, null, false, null, null, false, new ah.y0(activity, 15), 65502);
            } else {
                i11 = 0;
            }
            if (str != null) {
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.join_app_community);
                if (string2.length() > 0) {
                    StringBuilder sb3 = new StringBuilder();
                    char cCharAt2 = string2.charAt(i11);
                    string2 = a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string2, 1);
                }
                hVar.i(string2);
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_telegram), null, null, false, false, new gg.a(19), null, null, null, null, null, false, null, null, false, new l4(9, str, activity), 65502);
            }
            hVar.g(activity);
        }
    }

    public static void B(Activity activity, String str, Number number) {
        if (activity != null) {
            try {
                if (activity.isFinishing()) {
                    return;
                }
                C(activity.getWindow().getDecorView().getRootView(), str, number);
                return;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return;
            }
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = -1;
        long jLongValue = num.longValue();
        c cVar = new c(str);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(cVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jLongValue);
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0057  */
    /* JADX WARN: Code duplicated, block: B:26:0x005a  */
    /* JADX WARN: Code duplicated, block: B:82:0x005d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:? A[LOOP:0: B:14:0x0035->B:86:?, LOOP_END, SYNTHETIC] */
    public static void C(View view, String str, Number number) {
        int iIntValue;
        ViewGroup viewGroup;
        Object parent;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        if (studio.scillarium.ottnavigator.b.a.a().i().f568a > 0) {
            if (!kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper())) {
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                b bVar2 = new b(view, str);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(bVar2);
                    return;
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar2, jLongValue);
                    return;
                }
            }
            boolean z10 = false;
            if (number == null) {
                iIntValue = str.length() < 50 ? -1 : 0;
            } else {
                iIntValue = number.intValue();
            }
            int[] iArr = Snackbar.B;
            View view2 = view;
            ViewGroup viewGroup2 = null;
            while (true) {
                if (view2 instanceof CoordinatorLayout) {
                    viewGroup = (ViewGroup) view2;
                    break;
                }
                if (!(view2 instanceof FrameLayout)) {
                    parent = view2.getParent();
                    if (parent instanceof View) {
                        view2 = (View) parent;
                    } else {
                        view2 = null;
                    }
                    if (view2 == null) {
                        viewGroup = viewGroup2;
                        break;
                    }
                } else {
                    if (view2.getId() == 16908290) {
                        viewGroup = (ViewGroup) view2;
                        break;
                    }
                    viewGroup2 = (ViewGroup) view2;
                    parent = view2.getParent();
                    if (parent instanceof View) {
                        view2 = (View) parent;
                    } else {
                        view2 = null;
                    }
                    if (view2 == null) {
                        viewGroup = viewGroup2;
                        break;
                    }
                }
            }
            if (viewGroup == null) {
                throw new IllegalArgumentException("No suitable parent found from the given view. Please provide a valid view.");
            }
            Context context = viewGroup.getContext();
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Snackbar.B);
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, -1);
            int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, -1);
            typedArrayObtainStyledAttributes.recycle();
            SnackbarContentLayout snackbarContentLayout = (SnackbarContentLayout) layoutInflaterFrom.inflate((resourceId == -1 || resourceId2 == -1) ? R.layout.design_layout_snackbar_include : R.layout.mtrl_layout_snackbar_include, viewGroup, false);
            Snackbar snackbar = new Snackbar(context, viewGroup, snackbarContentLayout, snackbarContentLayout);
            ((SnackbarContentLayout) snackbar.f12012i.getChildAt(0)).getMessageView().setText(str);
            snackbar.f12013k = iIntValue;
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            Context contextA = studio.scillarium.ottnavigator.b.a.a().i().a();
            if (contextA == null) {
                contextA = view.getContext();
            }
            snackbar.f12012i.setBackgroundTintList(ColorStateList.valueOf(c(R.attr.bg_dark, contextA)));
            com.google.android.material.snackbar.g gVarB = com.google.android.material.snackbar.g.b();
            int iH = snackbar.h();
            BaseTransientBottomBar.e eVar = snackbar.f12022t;
            synchronized (gVarB.f12050a) {
                try {
                    if (gVarB.c(eVar)) {
                        com.google.android.material.snackbar.g.c cVar = gVarB.f12052c;
                        cVar.f12056b = iH;
                        gVarB.f12051b.removeCallbacksAndMessages(cVar);
                        gVarB.f(gVarB.f12052c);
                        return;
                    }
                    com.google.android.material.snackbar.g.c cVar2 = gVarB.f12053d;
                    if (cVar2 != null && cVar2.f12055a.get() == eVar) {
                        z10 = true;
                    }
                    if (z10) {
                        gVarB.f12053d.f12056b = iH;
                    } else {
                        gVarB.f12053d = new com.google.android.material.snackbar.g.c(iH, eVar);
                    }
                    com.google.android.material.snackbar.g.c cVar3 = gVarB.f12052c;
                    if (cVar3 == null || !gVarB.a(cVar3, 4)) {
                        gVarB.f12052c = null;
                        com.google.android.material.snackbar.g.c cVar4 = gVarB.f12053d;
                        if (cVar4 != null) {
                            gVarB.f12052c = cVar4;
                            gVarB.f12053d = null;
                            com.google.android.material.snackbar.g.b bVar4 = cVar4.f12055a.get();
                            if (bVar4 != null) {
                                bVar4.show();
                            } else {
                                gVarB.f12052c = null;
                            }
                        }
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public static void a(View... viewArr) {
        View view;
        if (viewArr.length == 0) {
            return;
        }
        int length = viewArr.length;
        int i10 = 0;
        int i11 = 0;
        while (true) {
            if (i11 >= length) {
                view = null;
                break;
            }
            view = viewArr[i11];
            if (view != null) {
                break;
            } else {
                i11++;
            }
        }
        if (view == null || p(view)) {
            return;
        }
        int iD = f3.B.d();
        if (iD == 0) {
            int length2 = viewArr.length;
            while (i10 < length2) {
                View view2 = viewArr[i10];
                if (view2 != null) {
                    view2.setStateListAnimator(AnimatorInflater.loadStateListAnimator(view.getContext(), R.animator.focus_animator_small));
                }
                i10++;
            }
            return;
        }
        if (iD != 1) {
            return;
        }
        int length3 = viewArr.length;
        while (i10 < length3) {
            View view3 = viewArr[i10];
            if (view3 != null) {
                view3.setStateListAnimator(AnimatorInflater.loadStateListAnimator(view.getContext(), R.animator.focus_animator_normal));
            }
            i10++;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void b(Window window) {
        int iT;
        View decorView;
        View viewFindViewById;
        HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
        if (kg.v0.a.f26952p) {
            cc.n nVar = p.f35950a;
            if (p.i() || (iT = (int) g3.f26763v1.t(true)) == 0 || window == null || (decorView = window.getDecorView()) == null || (viewFindViewById = decorView.findViewById(android.R.id.content)) == null) {
                return;
            }
            if (iT >= 0) {
                int iM = m(iT);
                if (viewFindViewById.getPaddingLeft() != iM) {
                    viewFindViewById.setPadding(iM, iM, iM, iM);
                    return;
                }
                return;
            }
            Context context = window.getContext();
            Activity activity = context instanceof Activity ? (Activity) context : null;
            if (activity == null) {
                return;
            }
            cc.j jVarV = v(activity);
            int iIntValue = ((Number) jVarV.f5588a).intValue();
            int iIntValue2 = ((Number) jVarV.f5589b).intValue();
            double d10 = 2;
            int iAbs = (int) ((((double) (Math.abs(iT) * iIntValue)) / 100.0d) / d10);
            int iAbs2 = (int) ((((double) (Math.abs(iT) * iIntValue2)) / 100.0d) / d10);
            if (viewFindViewById.getPaddingLeft() == iAbs && viewFindViewById.getPaddingTop() == iAbs2) {
                return;
            }
            viewFindViewById.setPadding(iAbs, iAbs2, iAbs, iAbs2);
        }
    }

    public static int c(int i10, Context context) {
        Integer numValueOf = Integer.valueOf(i10);
        LruCache<Integer, Integer> lruCache = f35934d;
        Integer num = lruCache.get(numValueOf);
        if (num != null) {
            return num.intValue();
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new int[]{i10});
        int color = typedArrayObtainStyledAttributes.getColor(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        lruCache.put(Integer.valueOf(i10), Integer.valueOf(color));
        return color;
    }

    public static float d(int i10, Context context) {
        Integer numValueOf = Integer.valueOf(i10);
        LruCache<Integer, Integer> lruCache = f35934d;
        Integer num = lruCache.get(numValueOf);
        if (num != null) {
            return num.intValue();
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(new TypedValue().data, new int[]{i10});
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
        typedArrayObtainStyledAttributes.recycle();
        lruCache.put(Integer.valueOf(i10), Integer.valueOf(dimensionPixelSize));
        return dimensionPixelSize;
    }

    public static String e(Integer num) {
        int iIntValue = num.intValue();
        if (iIntValue == 0) {
            return "";
        }
        return iIntValue > 999 ? "999+" : String.valueOf(iIntValue);
    }

    public static String f(ng.e eVar) {
        e2.f761a.getClass();
        e2.f769i.getClass();
        return v1.h(eVar) ? androidx.appcompat.widget.y.e("☆ ", eVar.displayName()) : eVar.displayName();
    }

    public static String g(ng.c cVar, ng.e eVar) {
        if (!z()) {
            return f(eVar);
        }
        e2.f761a.getClass();
        int iJ = v1.j(e2.f769i, eVar, cVar, 4);
        Integer numValueOf = Integer.valueOf(iJ);
        if (1 > iJ || iJ >= 10000) {
            numValueOf = null;
        }
        return numValueOf != null ? androidx.appcompat.widget.z.e(numValueOf.intValue(), ". ", f(eVar)) : f(eVar);
    }

    public static int h(boolean z10) {
        if (z10) {
            return f35933c;
        }
        if (z10) {
            throw new cc.h();
        }
        return 303;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void i(Activity activity, pc.a aVar, pc.l lVar) {
        String strC;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        int i10 = 4;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_category), aVar, i10);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_new_cat), null, null, false, false, null, 1044, null, null, null, null, false, null, null, false, new oh.d1(activity, aVar, lVar, i10), 65470);
        e2.f761a.getClass();
        List listJ = ah.i0.j(e2.f765e, 3);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listJ) {
            if (!((ng.c) obj).f29017a.k()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj2 = arrayList.get(i11);
            i11++;
            ng.c cVar = (ng.c) obj2;
            String str = cVar.p().f993g;
            if (str == null || (strC = a9.b.c(str, " / ", cVar.f29018b)) == null) {
                strC = cVar.f29018b;
            }
            arrayList2.add(new cc.j(strC, cVar));
        }
        for (cc.j jVar : dc.s.r0(arrayList2, new j2(1))) {
            String str2 = (String) jVar.f5588a;
            ng.c cVar2 = (ng.c) jVar.f5589b;
            og.i iVar = cVar2.f29017a;
            iVar.getClass();
            sh.h.d(hVar, str2, null, null, false, false, null, Integer.valueOf(iVar.f29994b), null, null, null, null, false, null, null, false, new z3(15, lVar, cVar2), 65438);
        }
        hVar.g(activity);
    }

    public static Display j(Activity activity) {
        if (!f35931a && Build.VERSION.SDK_INT >= 30) {
            try {
                return activity.getDisplay();
            } catch (Throwable unused) {
                f35931a = true;
            }
        }
        return activity.getWindowManager().getDefaultDisplay();
    }

    public static void k(Activity activity, String str) {
        if (studio.scillarium.ottnavigator.a.f33453f || kg.a.f26495b == null) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        new a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_provide_more_info), false, null, 14).q(activity, null, new ag.e(7, str, activity));
    }

    public static Activity l(Context context) {
        if (context == null) {
            return null;
        }
        if (context instanceof Activity) {
            return (Activity) context;
        }
        if (context instanceof ContextWrapper) {
            return l(((ContextWrapper) context).getBaseContext());
        }
        return null;
    }

    public static int m(int i10) {
        if (i10 <= 0) {
            return 0;
        }
        return (int) Math.ceil(TypedValue.applyDimension(1, i10, Resources.getSystem().getDisplayMetrics()));
    }

    public static boolean n() {
        return kg.a.f26495b != null || kg.a.f26496c;
    }

    public static studio.scillarium.ottnavigator.c o(Activity activity) {
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            return mainActivity.p();
        }
        return null;
    }

    public static boolean p(View view) {
        HashMap<String, String> map = studio.scillarium.ottnavigator.a.f33449b;
        if (kg.v0.a.f26952p && !f35935e) {
            cc.n nVar = p.f35950a;
            if (!p.i()) {
                if (view == null || !view.isInTouchMode()) {
                    return false;
                }
                f35935e = true;
                return true;
            }
        }
        return true;
    }

    public static boolean q(View view) {
        if (!view.isShown()) {
            return false;
        }
        Rect rect = new Rect();
        return view.getGlobalVisibleRect(rect) && view.getHeight() == rect.height() && view.getWidth() == rect.width();
    }

    public static CharSequence r(ArrayList arrayList, String str, int i10, int i11, Double d10, uc.f fVar, int i12) {
        int i13;
        Double dValueOf = Double.valueOf(0.8d);
        String str2 = (i12 & 2) != 0 ? " " : str;
        Double d11 = (i12 & 32) != 0 ? null : d10;
        if ((i12 & 64) != 0) {
            dValueOf = null;
        }
        int i14 = 0;
        uc.f fVar2 = (i12 & 128) != 0 ? new uc.f(0, NetworkUtil.UNAVAILABLE, 1) : fVar;
        int i15 = fVar2.f34757b;
        int i16 = fVar2.f34756a;
        if (arrayList == null || arrayList.isEmpty()) {
            return "";
        }
        if (arrayList.size() == 1) {
            if (i15 < 0 || i16 > 0) {
                return (CharSequence) dc.s.b0(arrayList);
            }
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(dc.s.b0(arrayList) + " ");
            spannableStringBuilder.setSpan(new lh.w(i11, i10, d11 != null ? d11.doubleValue() : 1.0d, dValueOf != null ? dValueOf.doubleValue() : 1.0d), 0, ((String) dc.s.b0(arrayList)).length(), 33);
            return spannableStringBuilder;
        }
        String str3 = str2;
        SpannableStringBuilder spannableStringBuilder2 = new SpannableStringBuilder(dc.s.h0(arrayList, str2, null, null, null, 62));
        Iterator it = arrayList.iterator();
        int length = 0;
        while (it.hasNext()) {
            int i17 = i14 + 1;
            String str4 = (String) it.next();
            if (i14 > i15 || i16 > i14) {
                i13 = length;
            } else {
                i13 = length;
                spannableStringBuilder2.setSpan(new lh.w(i11, i10, d11 != null ? d11.doubleValue() : 1.0d, dValueOf != null ? dValueOf.doubleValue() : 1.0d), i13, str4.length() + i13, 33);
            }
            length = str3.length() + str4.length() + i13;
            i14 = i17;
        }
        return spannableStringBuilder2;
    }

    public static int s(int i10) {
        switch (i10) {
            case 0:
                return 3;
            case 1:
                return 4;
            case 2:
                return 5;
            case 3:
                return 6;
            case 4:
                return 7;
            case 5:
                return 8;
            case 6:
                return 9;
            case 7:
                return 10;
            case 8:
                return 11;
            default:
                return 12;
        }
    }

    public static void t(Activity activity, String str) {
        String strC;
        if (studio.scillarium.ottnavigator.a.f33453f || (strC = kg.a.f26497d) == null) {
            return;
        }
        if (str != null) {
            strC = a9.b.c(strC, "#", str);
        }
        u(Uri.parse(strC), activity);
    }

    public static void u(Uri uri, Activity activity) {
        String str = null;
        try {
            try {
                cc.n nVar = p.f35950a;
                if (p.k()) {
                    new b2(str, uri.toString(), false).m(activity);
                    return;
                }
                s.e.C0334e c0334e = new s.e.C0334e();
                c0334e.f32312a.putExtra("android.support.customtabs.extra.ENABLE_URLBAR_HIDING", true);
                s.e eVarA = c0334e.a();
                Intent intent = eVarA.f32310a;
                intent.setData(uri);
                activity.startActivity(intent, eVarA.f32311b);
            } catch (ActivityNotFoundException unused) {
                Intent intent2 = new Intent("android.intent.action.VIEW");
                intent2.setData(uri);
                activity.startActivity(intent2);
            }
        } catch (ActivityNotFoundException unused2) {
            B(activity, "No browser available", null);
        }
    }

    public static cc.j v(Activity activity) {
        Point point = new Point();
        j(activity).getRealSize(point);
        return new cc.j(Integer.valueOf(Math.max(point.x, point.y)), Integer.valueOf(Math.min(point.x, point.y)));
    }

    public static void w(IconView iconView, int i10) {
        Context context = iconView.getContext();
        int iC = c(R.attr.fg_normal, context);
        td.a aVar = new td.a(context);
        aVar.c(Integer.valueOf(i10));
        aVar.b(iC);
        iconView.setImageDrawable(aVar.a());
    }

    public static void x(ListView listView, int i10) {
        int iMax = Math.max(i10, 0);
        listView.setSelectionFromTop(iMax, iMax > 0 ? m(40) * Math.min(iMax, 3) : 0);
    }

    public static boolean y(Activity activity) {
        if (!(activity instanceof MainActivity) && !(activity instanceof EditProviderActivity)) {
            return false;
        }
        boolean z10 = MainActivity.f33393p;
        if (MainActivity.a.a()) {
            return MainActivity.f33393p;
        }
        return false;
    }

    public static boolean z() {
        int iT = (int) g3.f26730p3.t(true);
        if (iT == -1) {
            return false;
        }
        if (iT != 1 && g3.a.n(g3.f26686i, g3.f26646a0.y(true)) != c0.b.f35802d) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (!studio.scillarium.ottnavigator.b.a.a().l() || p(null)) {
                return false;
            }
        }
        return true;
    }
}
