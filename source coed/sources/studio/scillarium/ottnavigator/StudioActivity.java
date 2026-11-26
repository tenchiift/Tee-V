package studio.scillarium.ottnavigator;

import ag.g0;
import ah.b5;
import ah.c5;
import ah.d1;
import ah.e2;
import ah.i0;
import ah.m2;
import ah.m4;
import ah.o5;
import ah.q;
import ah.z3;
import android.annotation.SuppressLint;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.appcompat.widget.z;
import cc.j;
import cc.n;
import cd.q0;
import cg.l;
import cg.w;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.constant.ag;
import dc.s;
import dc.u;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;
import jg.a1;
import jg.o0;
import jg.p0;
import jg.y0;
import jg.z0;
import kg.g3;
import og.b0;
import sh.c4;
import sh.r2;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;
import vh.k0;
import vh.m1;
import vh.p;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class StudioActivity extends BaseTopLevelActivity {
    public static final /* synthetic */ int u = 0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public StudioVideoView f33432n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public StudioVideoView f33433o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f33434p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f33435q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public FrameLayout f33437s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public FrameLayout f33438t;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CopyOnWriteArrayList<StudioVideoView> f33431m = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final AtomicInteger f33436r = new AtomicInteger();

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ StudioVideoView f33440b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ boolean f33441c;

        public a(StudioVideoView studioVideoView, boolean z10) {
            this.f33440b = studioVideoView;
            this.f33441c = z10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            StudioActivity studioActivity = StudioActivity.this;
            try {
                FrameLayout frameLayout = studioActivity.f33437s;
                String[] strArr = k.f36809a;
                if (frameLayout == null) {
                    ah.a.f(5235565133824L, strArr);
                    frameLayout = null;
                }
                frameLayout.removeView(this.f33440b);
                if (this.f33441c) {
                    return;
                }
                n nVar = g0.f588c;
                FrameLayout frameLayout2 = studioActivity.f33437s;
                if (frameLayout2 == null) {
                    ah.a.f(5265629904896L, strArr);
                    frameLayout2 = null;
                }
                Integer num = -1;
                long jLongValue = num.longValue();
                b bVar = new b(frameLayout2 != null ? new WeakReference(frameLayout2) : null, studioActivity);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(bVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33442a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ StudioActivity f33443b;

        public b(WeakReference weakReference, StudioActivity studioActivity) {
            this.f33442a = weakReference;
            this.f33443b = studioActivity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            View view;
            StudioActivity studioActivity = this.f33443b;
            try {
                WeakReference weakReference = this.f33442a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    studioActivity.t();
                    studioActivity.w();
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33444a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f33445b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ StudioActivity f33446c;

        public c(WeakReference weakReference, int i10, StudioActivity studioActivity) {
            this.f33444a = weakReference;
            this.f33445b = i10;
            this.f33446c = studioActivity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            StudioActivity studioActivity = this.f33446c;
            try {
                View view = (View) this.f33444a.get();
                if (view != null && view.isAttachedToWindow() && this.f33445b == studioActivity.f33436r.get()) {
                    for (StudioVideoView studioVideoView : studioActivity.f33431m) {
                        studioVideoView.getTextIndex().setVisibility(8);
                        studioVideoView.getTextHolder().setVisibility(8);
                    }
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public static void A(StudioActivity studioActivity, StudioVideoView studioVideoView, ng.e eVar, fg.c cVar, int i10) {
        if ((i10 & 4) != 0) {
            cVar = null;
        }
        studioActivity.getClass();
        studioVideoView.a(eVar, cVar, new b5(1, studioActivity, studioVideoView));
    }

    public static void p(StudioActivity studioActivity, ng.e eVar, fg.c cVar, int i10) {
        FrameLayout frameLayout = null;
        if ((i10 & 2) != 0) {
            cVar = null;
        }
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = studioActivity.f33431m;
        ArrayList arrayList = new ArrayList();
        Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
        while (it.hasNext()) {
            ng.e channel = it.next().getChannel();
            if (channel != null) {
                arrayList.add(channel);
            }
        }
        ng.e eVarA = fh.i.a(studioActivity, eVar, arrayList);
        if (eVarA != null) {
            if (cVar == null) {
                b0.g();
            } else {
                b0.d();
            }
            String[] strArr = k.f36809a;
            b0.j(ah.a.f(1108101562368L, strArr));
            d1.e(6, null, eVarA);
            StudioVideoView studioVideoView = new StudioVideoView(studioActivity);
            studioVideoView.setLayoutParams(new FrameLayout.LayoutParams(0, 0));
            FrameLayout frameLayout2 = studioActivity.f33437s;
            if (frameLayout2 == null) {
                ah.a.f(1125281431552L, strArr);
            } else {
                frameLayout = frameLayout2;
            }
            frameLayout.addView(studioVideoView);
            copyOnWriteArrayList.add(studioVideoView);
            studioVideoView.a(eVarA, cVar, new b5(1, studioActivity, studioVideoView));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [dc.u] */
    /* JADX WARN: Type inference failed for: r3v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r3v5, types: [java.util.ArrayList] */
    public static void u(StudioActivity studioActivity, String str) {
        ?? arrayList;
        int i10 = 0;
        if (str != null) {
            List<String> listW = xc.n.W(str, new char[]{','}, 6);
            arrayList = new ArrayList();
            for (String str2 : listW) {
                e2.f761a.getClass();
                ng.e eVarH = i0.h(e2.f765e, str2);
                if (eVarH != null) {
                    arrayList.add(eVarH);
                }
            }
        } else {
            arrayList = u.f21755a;
        }
        int size = arrayList.size();
        String[] strArr = k.f36809a;
        FrameLayout frameLayout = null;
        if (size < 2) {
            boolean z10 = m1.f35931a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found);
            ah.a.f(1962800054272L, strArr);
            m1.B(studioActivity, string, null);
            return;
        }
        ArrayList arrayList2 = new ArrayList(studioActivity.f33431m);
        int size2 = arrayList2.size();
        while (i10 < size2) {
            Object obj = arrayList2.get(i10);
            i10++;
            studioActivity.s((StudioVideoView) obj, true);
        }
        Iterator it = ((Iterable) arrayList).iterator();
        while (it.hasNext()) {
            p(studioActivity, (ng.e) it.next(), null, 6);
        }
        n nVar = g0.f588c;
        FrameLayout frameLayout2 = studioActivity.f33437s;
        if (frameLayout2 == null) {
            ah.a.f(1928440315904L, strArr);
        } else {
            frameLayout = frameLayout2;
        }
        Integer num = -1;
        long jLongValue = num.longValue();
        a1 a1Var = new a1(new WeakReference(frameLayout), studioActivity);
        if (jLongValue <= 0) {
            ((Handler) g0.f588c.getValue()).post(a1Var);
        } else {
            ((Handler) g0.f588c.getValue()).postDelayed(a1Var, jLongValue);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final String k() {
        return ah.a.f(1047972020224L, k.f36809a);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final boolean l() {
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        Map<String, String> map;
        Map<String, String> map2;
        super.onCreate(bundle);
        setContentView(R.layout.studio_screen);
        View viewFindViewById = findViewById(R.id.studio_screen_holder);
        String[] strArr = k.f36809a;
        ah.a.f(691489734656L, strArr);
        this.f33437s = (FrameLayout) viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.screen_top_layer);
        ah.a.f(768799145984L, strArr);
        this.f33438t = (FrameLayout) viewFindViewById2;
        boolean z10 = m1.f35931a;
        j jVarV = m1.v(this);
        int iIntValue = ((Number) jVarV.f5588a).intValue();
        int iIntValue2 = ((Number) jVarV.f5589b).intValue();
        FrameLayout frameLayout = this.f33437s;
        if (frameLayout == null) {
            ah.a.f(846108557312L, strArr);
            frameLayout = null;
        }
        ViewGroup.LayoutParams layoutParams = frameLayout.getLayoutParams();
        double d10 = iIntValue;
        double d11 = iIntValue2;
        double d12 = d10 / d11;
        if (d12 > 1.7777777777777777d) {
            layoutParams.width = (int) (d11 * 1.7777777777777777d);
            layoutParams.height = iIntValue2;
        } else if (d12 < 1.7777777777777777d) {
            layoutParams.width = iIntValue;
            layoutParams.height = (int) (d10 / 1.7777777777777777d);
        } else {
            layoutParams.width = iIntValue;
            layoutParams.height = iIntValue2;
        }
        this.f33434p = layoutParams.width;
        this.f33435q = layoutParams.height;
        FrameLayout frameLayout2 = this.f33437s;
        if (frameLayout2 == null) {
            ah.a.f(876173328384L, strArr);
            frameLayout2 = null;
        }
        frameLayout2.setLayoutParams(layoutParams);
        FrameLayout frameLayout3 = this.f33437s;
        if (frameLayout3 == null) {
            ah.a.f(906238099456L, strArr);
            frameLayout3 = null;
        }
        frameLayout3.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.d(this, 2));
        Intent intent = getIntent();
        if (intent != null) {
            e2.f761a.getClass();
            i0 i0Var = e2.f765e;
            ng.e eVarH = i0.h(i0Var, intent.getStringExtra(ah.a.f(936302870528L, strArr)));
            if (eVarH != null) {
                p(this, eVarH, null, 6);
            }
            ng.e eVarH2 = i0.h(i0Var, intent.getStringExtra(ah.a.f(970662608896L, strArr)));
            if (eVarH2 != null) {
                p(this, eVarH2, null, 6);
            }
        }
        if (this.f33431m.isEmpty()) {
            l lVar = l.j;
            lVar.getClass();
            w wVarB = cg.k.b(lVar, null);
            if (wVarB != null && (map2 = wVarB.f5919c) != null && map2.size() == 1) {
                u(this, (String) s.a0(map2.values()));
            } else if (wVarB == null || (map = wVarB.f5919c) == null || !(!map.isEmpty())) {
                x();
            } else {
                y();
            }
        }
        n nVar = p.f35950a;
        if (p.i()) {
            return;
        }
        q0.k(this, 1, null, new dh.c(3));
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        ah.a.f(3603477561344L, k.f36809a);
        if (!this.f33630g.isEmpty()) {
            return super.onKeyDown(i10, keyEvent);
        }
        n nVar = g0.f588c;
        k.a(3629247365120L);
        try {
            if (k0.f35915a.contains(Integer.valueOf(i10))) {
                x();
                return true;
            }
            if (k0.f35916b.contains(Integer.valueOf(i10))) {
                keyEvent.startTracking();
                return true;
            }
            if (k0.f35917c.contains(Integer.valueOf(i10))) {
                keyEvent.startTracking();
                return true;
            }
            return super.onKeyDown(i10, keyEvent);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyLongPress(int i10, KeyEvent keyEvent) {
        StudioVideoView studioVideoView;
        int iIndexOf;
        int size;
        ah.a.f(3728031612928L, k.f36809a);
        n nVar = g0.f588c;
        k.a(3753801416704L);
        int i11 = 1;
        if (i10 != 21 && i10 != 22) {
            if (i10 == 19) {
                new r2(this, null, null, new q(i11, this, this.f33433o), 54);
                return true;
            }
            if (!k0.f35917c.contains(Integer.valueOf(i10))) {
                return super.onKeyLongPress(i10, keyEvent);
            }
            r();
            return true;
        }
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = this.f33431m;
        if (copyOnWriteArrayList.size() > 1) {
            StudioVideoView studioVideoView2 = this.f33432n;
            if (studioVideoView2 == null || (iIndexOf = copyOnWriteArrayList.indexOf(studioVideoView2)) == -1) {
                studioVideoView = null;
            } else {
                if (i10 == 21) {
                    size = iIndexOf > 0 ? iIndexOf - 1 : copyOnWriteArrayList.size() - 1;
                } else {
                    size = iIndexOf < copyOnWriteArrayList.size() - 1 ? iIndexOf + 1 : 0;
                }
                studioVideoView = copyOnWriteArrayList.get(size);
            }
            if (studioVideoView == null) {
                studioVideoView = (StudioVideoView) s.c0(copyOnWriteArrayList);
            }
            if (studioVideoView != null) {
                v(studioVideoView);
            }
        }
        return true;
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyUp(int i10, KeyEvent keyEvent) {
        StudioVideoView studioVideoView;
        int size;
        String[] strArr = k.f36809a;
        ah.a.f(3646427234304L, strArr);
        n nVar = g0.f588c;
        k.a(3672197038080L);
        if (!keyEvent.isCanceled()) {
            CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = this.f33431m;
            try {
                if (8 <= i10 && i10 < 17) {
                    int i11 = i10 - 8;
                    if (copyOnWriteArrayList.size() <= i11) {
                        q(null);
                        return true;
                    }
                    StudioVideoView studioVideoView2 = copyOnWriteArrayList.get(i11);
                    ah.a.f(3689376907264L, strArr);
                    z(i11, studioVideoView2);
                    return true;
                }
                if (i10 == 21 || i10 == 22) {
                    if (copyOnWriteArrayList.size() > 1) {
                        StudioVideoView studioVideoView3 = this.f33433o;
                        if (studioVideoView3 != null) {
                            int iIndexOf = copyOnWriteArrayList.indexOf(studioVideoView3);
                            if (iIndexOf != -1) {
                                if (i10 == 21) {
                                    size = iIndexOf > 0 ? iIndexOf - 1 : copyOnWriteArrayList.size() - 1;
                                } else {
                                    size = iIndexOf < copyOnWriteArrayList.size() - 1 ? iIndexOf + 1 : 0;
                                }
                                studioVideoView = copyOnWriteArrayList.get(size);
                            } else {
                                studioVideoView = null;
                            }
                        } else {
                            studioVideoView = (StudioVideoView) (i10 == 21 ? s.c0(copyOnWriteArrayList) : s.j0(copyOnWriteArrayList));
                        }
                        if (studioVideoView == null) {
                            studioVideoView = (StudioVideoView) s.c0(copyOnWriteArrayList);
                        }
                        if (studioVideoView != null) {
                            b0.j(ah.a.f(2542620639232L, strArr));
                            v(studioVideoView);
                            this.f33433o = studioVideoView;
                            t();
                            w();
                        }
                    }
                } else if (i10 == 20) {
                    if (this.f33433o != null) {
                        b0.j(ah.a.f(2508260900864L, strArr));
                        this.f33433o = null;
                        t();
                        w();
                        return true;
                    }
                } else if (i10 == 19) {
                    q(this.f33433o);
                    return true;
                }
                return true;
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
        return super.onKeyUp(i10, keyEvent);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        super.onPause();
        Iterator<T> it = this.f33431m.iterator();
        while (it.hasNext()) {
            ((StudioVideoView) it.next()).f33853h.e();
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        super.onResume();
        FrameLayout frameLayout = this.f33438t;
        if (frameLayout == null) {
            ah.a.f(1009317314560L, k.f36809a);
            frameLayout = null;
        }
        Float f10 = lh.q.f27956c;
        if (f10 != null) {
            float fFloatValue = f10.floatValue();
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.screenBrightness = fFloatValue;
            getWindow().setAttributes(attributes);
        }
        Float f11 = lh.q.f27955b;
        if (f11 != null) {
            float fFloatValue2 = f11.floatValue();
            if (fFloatValue2 < 1.0f) {
                lh.q.b(this, frameLayout, fFloatValue2);
            }
        }
        for (StudioVideoView studioVideoView : this.f33431m) {
            if (studioVideoView.f33855k) {
                studioVideoView.f33855k = false;
                ng.e eVar = studioVideoView.f33854i;
                if (eVar != null) {
                    studioVideoView.a(eVar, studioVideoView.j, null);
                }
            } else {
                studioVideoView.f33853h.f();
            }
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onStop() {
        super.onStop();
        for (StudioVideoView studioVideoView : this.f33431m) {
            tg.h hVar = studioVideoView.f33853h;
            hVar.d();
            studioVideoView.f33855k = true;
            hVar.b();
        }
    }

    public final void q(final StudioVideoView studioVideoView) {
        if (studioVideoView == null) {
            new c4(null, null, null, new ch.l(this, 1), new pc.q() { // from class: jg.s0
                @Override // pc.q
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    int i10 = StudioActivity.u;
                    String[] strArr = xa.k.f36809a;
                    ah.a.f(4964982194176L, strArr);
                    ah.a.f(4999341932544L, strArr);
                    fg.c cVarA = ((ng.h) obj3).A();
                    StudioActivity.p(this.f25771a, (ng.e) obj2, cVarA, 4);
                    return cc.r.f5602a;
                }
            }, null, false, 207).m(this);
        } else {
            ng.e channel = studioVideoView.getChannel();
            new c4(channel != null ? channel.f29048f : null, null, studioVideoView.getChannel(), new pc.p() { // from class: jg.t0
                @Override // pc.p
                public final Object invoke(Object obj, Object obj2) {
                    ng.e eVar = (ng.e) obj2;
                    int i10 = StudioActivity.u;
                    String[] strArr = xa.k.f36809a;
                    ah.a.f(5020816769024L, strArr);
                    og.b0.g();
                    og.b0.j(ah.a.f(5055176507392L, strArr));
                    ah.d1.e(6, null, eVar);
                    StudioActivity.A(this.f25776a, studioVideoView, eVar, null, 12);
                    return cc.r.f5602a;
                }
            }, new pc.q() { // from class: jg.u0
                @Override // pc.q
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    ng.e eVar = (ng.e) obj2;
                    int i10 = StudioActivity.u;
                    String[] strArr = xa.k.f36809a;
                    ah.a.f(5089536245760L, strArr);
                    ah.a.f(5123895984128L, strArr);
                    og.b0.d();
                    og.b0.j(ah.a.f(5145370820608L, strArr));
                    ah.d1.e(6, null, eVar);
                    StudioActivity.A(this.f25781a, studioVideoView, eVar, ((ng.h) obj3).A(), 8);
                    return cc.r.f5602a;
                }
            }, null, false, 198).m(this);
        }
    }

    public final void r() {
        finish();
        StudioVideoView studioVideoView = (StudioVideoView) s.c0(this.f33431m);
        ng.e channel = studioVideoView != null ? studioVideoView.getChannel() : null;
        if (channel != null) {
            Intent intent = new Intent(this, (Class<?>) PlayerActivity.class);
            String[] strArr = k.f36809a;
            intent.putExtra(ah.a.f(1803886264320L, strArr), true);
            intent.putExtra(ah.a.f(1825361100800L, strArr), channel.f29043a);
            startActivity(intent);
        }
    }

    public final void s(StudioVideoView studioVideoView, boolean z10) {
        StudioVideoView next;
        tg.h player;
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = this.f33431m;
        if (copyOnWriteArrayList.remove(studioVideoView)) {
            b0.j(ah.a.f(1155346202624L, k.f36809a));
            tg.h hVar = studioVideoView.f33853h;
            hVar.d();
            studioVideoView.f33855k = true;
            hVar.b();
            if (kotlin.jvm.internal.l.a(this.f33432n, studioVideoView)) {
                this.f33432n = null;
                if (copyOnWriteArrayList.size() == 2) {
                    Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (kotlin.jvm.internal.l.a(next, studioVideoView));
                    StudioVideoView studioVideoView2 = next;
                    if (studioVideoView2 != null && (player = studioVideoView2.getPlayer()) != null) {
                        player.m(1.0f);
                    }
                }
            }
            if (kotlin.jvm.internal.l.a(this.f33433o, studioVideoView)) {
                this.f33433o = null;
            }
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            a aVar = new a(studioVideoView, z10);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
        }
    }

    public final void t() {
        StudioVideoView next;
        int i10;
        int i11;
        e2.f761a.getClass();
        if (e2.f770k) {
            return;
        }
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = this.f33431m;
        int size = copyOnWriteArrayList.size();
        StudioVideoView studioVideoView = this.f33433o;
        int i12 = 1;
        int iT = (int) g3.B3.t(true);
        int i13 = 100 - iT;
        if (1 > size || size >= 21) {
            return;
        }
        Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a(next, studioVideoView));
        StudioVideoView studioVideoView2 = next;
        String[] strArr = k.f36809a;
        if (studioVideoView2 != null) {
            ArrayList<StudioVideoView> arrayList = new ArrayList();
            for (StudioVideoView studioVideoView3 : copyOnWriteArrayList) {
                if (!kotlin.jvm.internal.l.a(studioVideoView3, studioVideoView)) {
                    arrayList.add(studioVideoView3);
                }
            }
            ViewGroup.LayoutParams layoutParams = studioVideoView2.getLayoutParams();
            ah.a.f(2581275344896L, strArr);
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            layoutParams2.setMargins(0, 0, 0, 0);
            if (size == 1) {
                layoutParams2.width = (this.f33434p * 95) / 100;
                layoutParams2.height = (this.f33435q * 95) / 100;
                layoutParams2.gravity = 17;
            } else {
                layoutParams2.width = (this.f33434p * iT) / 100;
                layoutParams2.height = (this.f33435q * iT) / 100;
                layoutParams2.gravity = 8388627;
            }
            studioVideoView2.setLayoutParams(layoutParams2);
            int i14 = 0;
            for (StudioVideoView studioVideoView4 : arrayList) {
                int i15 = i14 + 1;
                ViewGroup.LayoutParams layoutParams3 = studioVideoView4.getLayoutParams();
                ah.a.f(2911987826688L, strArr);
                FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
                layoutParams4.setMargins(0, 0, 0, 0);
                layoutParams4.width = (this.f33434p * i13) / 100;
                layoutParams4.height = (this.f33435q * i13) / 100;
                int size2 = arrayList.size();
                if (size2 == 1) {
                    layoutParams4.gravity = 8388629;
                } else if (size2 != 2) {
                    layoutParams4.gravity = 8388661;
                    layoutParams4.topMargin = (((i14 % 5) * this.f33435q) * i13) / 100;
                } else {
                    layoutParams4.gravity = 8388629;
                    if (i14 == 0) {
                        layoutParams4.bottomMargin = ((this.f33435q * i13) / 100) / 2;
                    } else {
                        layoutParams4.topMargin = ((this.f33435q * i13) / 100) / 2;
                    }
                }
                studioVideoView4.setLayoutParams(layoutParams4);
                i14 = i15;
            }
            return;
        }
        int i16 = 0;
        for (StudioVideoView studioVideoView5 : copyOnWriteArrayList) {
            int i17 = i16 + 1;
            ViewGroup.LayoutParams layoutParams5 = studioVideoView5.getLayoutParams();
            ah.a.f(3242700308480L, strArr);
            FrameLayout.LayoutParams layoutParams6 = (FrameLayout.LayoutParams) layoutParams5;
            layoutParams6.setMargins(0, 0, 0, 0);
            if (size == i12) {
                layoutParams6.gravity = 17;
                layoutParams6.width = (this.f33434p * 95) / 100;
                layoutParams6.height = (this.f33435q * 95) / 100;
            } else if (size == 2) {
                layoutParams6.gravity = i16 != 0 ? i16 != i12 ? 0 : 8388629 : 8388627;
                layoutParams6.width = this.f33434p / 2;
                layoutParams6.height = this.f33435q / 2;
            } else if (3 <= size && size < 5) {
                if (i16 == 0) {
                    i11 = 8388659;
                } else if (i16 == i12) {
                    i11 = 8388661;
                } else if (i16 != 2) {
                    i11 = i16 != 3 ? 0 : 8388693;
                } else {
                    i11 = 8388691;
                }
                layoutParams6.gravity = i11;
                layoutParams6.width = this.f33434p / 2;
                layoutParams6.height = this.f33435q / 2;
            } else if (5 <= size && size < 10) {
                switch (i16) {
                    case 0:
                        i10 = 8388659;
                        break;
                    case 1:
                        i10 = 49;
                        break;
                    case 2:
                        i10 = 8388661;
                        break;
                    case 3:
                        i10 = 8388627;
                        break;
                    case 4:
                        i10 = 17;
                        break;
                    case 5:
                        i10 = 8388629;
                        break;
                    case 6:
                        i10 = 8388691;
                        break;
                    case 7:
                        i10 = 81;
                        break;
                    case 8:
                        i10 = 8388693;
                        break;
                    default:
                        i10 = 0;
                        break;
                }
                layoutParams6.gravity = i10;
                layoutParams6.width = this.f33434p / 3;
                layoutParams6.height = this.f33435q / 3;
            } else if (10 <= size && size < 13) {
                int i18 = this.f33434p / 4;
                int i19 = this.f33435q / 3;
                layoutParams6.gravity = 8388659;
                switch (i16) {
                    case 0:
                        layoutParams6.setMargins(0, 0, 0, 0);
                        break;
                    case 1:
                        layoutParams6.setMargins(i18, 0, 0, 0);
                        break;
                    case 2:
                        layoutParams6.setMargins(i18 * 2, 0, 0, 0);
                        break;
                    case 3:
                        layoutParams6.setMargins(i18 * 3, 0, 0, 0);
                        break;
                    case 4:
                        layoutParams6.setMargins(0, i19, 0, 0);
                        break;
                    case 5:
                        layoutParams6.setMargins(i18, i19, 0, 0);
                        break;
                    case 6:
                        layoutParams6.setMargins(i18 * 2, i19, 0, 0);
                        break;
                    case 7:
                        layoutParams6.setMargins(i18 * 3, i19, 0, 0);
                        break;
                    case 8:
                        layoutParams6.setMargins(0, i19 * 2, 0, 0);
                        break;
                    case 9:
                        layoutParams6.setMargins(i18, i19 * 2, 0, 0);
                        break;
                    case 10:
                        layoutParams6.setMargins(i18 * 2, i19 * 2, 0, 0);
                        break;
                    case 11:
                        layoutParams6.setMargins(i18 * 3, i19 * 2, 0, 0);
                        break;
                }
                layoutParams6.width = i18;
                layoutParams6.height = i19;
            } else if (13 <= size && size < 16) {
                int i20 = this.f33434p / 5;
                int i21 = this.f33435q / 3;
                layoutParams6.gravity = 8388659;
                switch (i16) {
                    case 0:
                        layoutParams6.setMargins(0, 0, 0, 0);
                        break;
                    case 1:
                        layoutParams6.setMargins(i20, 0, 0, 0);
                        break;
                    case 2:
                        layoutParams6.setMargins(i20 * 2, 0, 0, 0);
                        break;
                    case 3:
                        layoutParams6.setMargins(i20 * 3, 0, 0, 0);
                        break;
                    case 4:
                        layoutParams6.setMargins(i20 * 4, 0, 0, 0);
                        break;
                    case 5:
                        layoutParams6.setMargins(0, i21, 0, 0);
                        break;
                    case 6:
                        layoutParams6.setMargins(i20, i21, 0, 0);
                        break;
                    case 7:
                        layoutParams6.setMargins(i20 * 2, i21, 0, 0);
                        break;
                    case 8:
                        layoutParams6.setMargins(i20 * 3, i21, 0, 0);
                        break;
                    case 9:
                        layoutParams6.setMargins(i20 * 4, i21, 0, 0);
                        break;
                    case 10:
                        layoutParams6.setMargins(0, i21 * 2, 0, 0);
                        break;
                    case 11:
                        layoutParams6.setMargins(i20, i21 * 2, 0, 0);
                        break;
                    case 12:
                        layoutParams6.setMargins(i20 * 2, i21 * 2, 0, 0);
                        break;
                    case 13:
                        layoutParams6.setMargins(i20 * 3, i21 * 2, 0, 0);
                        break;
                    case 14:
                        layoutParams6.setMargins(i20 * 4, i21 * 2, 0, 0);
                        break;
                }
                layoutParams6.width = i20;
                layoutParams6.height = i21;
            } else if (16 <= size && size < 21) {
                int i22 = this.f33434p / 5;
                int i23 = this.f33435q / 4;
                layoutParams6.gravity = 8388659;
                switch (i16) {
                    case 0:
                        layoutParams6.setMargins(0, 0, 0, 0);
                        break;
                    case 1:
                        layoutParams6.setMargins(i22, 0, 0, 0);
                        break;
                    case 2:
                        layoutParams6.setMargins(i22 * 2, 0, 0, 0);
                        break;
                    case 3:
                        layoutParams6.setMargins(i22 * 3, 0, 0, 0);
                        break;
                    case 4:
                        layoutParams6.setMargins(i22 * 4, 0, 0, 0);
                        break;
                    case 5:
                        layoutParams6.setMargins(0, i23, 0, 0);
                        break;
                    case 6:
                        layoutParams6.setMargins(i22, i23, 0, 0);
                        break;
                    case 7:
                        layoutParams6.setMargins(i22 * 2, i23, 0, 0);
                        break;
                    case 8:
                        layoutParams6.setMargins(i22 * 3, i23, 0, 0);
                        break;
                    case 9:
                        layoutParams6.setMargins(i22 * 4, i23, 0, 0);
                        break;
                    case 10:
                        layoutParams6.setMargins(0, i23 * 2, 0, 0);
                        break;
                    case 11:
                        layoutParams6.setMargins(i22, i23 * 2, 0, 0);
                        break;
                    case 12:
                        layoutParams6.setMargins(i22 * 2, i23 * 2, 0, 0);
                        break;
                    case 13:
                        layoutParams6.setMargins(i22 * 3, i23 * 2, 0, 0);
                        break;
                    case 14:
                        layoutParams6.setMargins(i22 * 4, i23 * 2, 0, 0);
                        break;
                    case 15:
                        layoutParams6.setMargins(0, i23 * 3, 0, 0);
                        break;
                    case 16:
                        layoutParams6.setMargins(i22, i23 * 3, 0, 0);
                        break;
                    case 17:
                        layoutParams6.setMargins(i22 * 2, i23 * 3, 0, 0);
                        break;
                    case 18:
                        layoutParams6.setMargins(i22 * 3, i23 * 3, 0, 0);
                        break;
                    case 19:
                        layoutParams6.setMargins(i22 * 4, i23 * 3, 0, 0);
                        break;
                }
                layoutParams6.width = i22;
                layoutParams6.height = i23;
            }
            studioVideoView5.setLayoutParams(layoutParams6);
            i16 = i17;
            i12 = 1;
        }
    }

    public final void v(StudioVideoView studioVideoView) {
        tg.h player;
        if (kotlin.jvm.internal.l.a(studioVideoView, this.f33432n)) {
            return;
        }
        StudioVideoView studioVideoView2 = this.f33432n;
        if (studioVideoView2 != null && (player = studioVideoView2.getPlayer()) != null) {
            player.m(0.0f);
        }
        this.f33432n = studioVideoView;
        studioVideoView.getPlayer().m(1.0f);
    }

    @SuppressLint({"SetTextI18n"})
    public final void w() {
        String strR;
        int iIncrementAndGet = this.f33436r.incrementAndGet();
        Iterator<StudioVideoView> it = this.f33431m.iterator();
        int i10 = 0;
        while (true) {
            FrameLayout frameLayout = null;
            if (!it.hasNext()) {
                n nVar = g0.f588c;
                FrameLayout frameLayout2 = this.f33437s;
                if (frameLayout2 == null) {
                    ah.a.f(3573412790272L, k.f36809a);
                } else {
                    frameLayout = frameLayout2;
                }
                long jDoubleValue = (long) (Integer.valueOf((int) g3.f26754t3.t(true)).doubleValue() * 1000);
                c cVar = new c(new WeakReference(frameLayout), iIncrementAndGet, this);
                if (jDoubleValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(cVar);
                    return;
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
                    return;
                }
            }
            StudioVideoView next = it.next();
            int i11 = i10 + 1;
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            StudioVideoView studioVideoView = next;
            studioVideoView.getTextIndex().setText(String.valueOf(i11));
            studioVideoView.getTextIndex().setVisibility(0);
            ng.e channel = studioVideoView.getChannel();
            if (channel != null) {
                studioVideoView.getTextHolder().setVisibility(0);
                studioVideoView.getChannelIcon().c(channel);
                studioVideoView.getChannelTitle().setText(channel.displayName());
                TextView showTitle = studioVideoView.getShowTitle();
                fg.c epg = studioVideoView.getEpg();
                if (epg == null || (strR = epg.e()) == null) {
                    e2.f761a.getClass();
                    strR = i0.u(e2.f765e, channel, false, 0L, 6).r();
                }
                showTitle.setText(strR);
            }
            i10 = i11;
        }
    }

    public final void x() {
        Map<String, String> map;
        boolean z10;
        String[] strArr;
        StudioActivity studioActivity = this;
        studioActivity.w();
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_title);
        String[] strArr2 = k.f36809a;
        ah.a.f(1189705940992L, strArr2);
        sh.h hVar = new sh.h(string, new m2(studioActivity, 3), 4);
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList = studioActivity.f33431m;
        Iterator<StudioVideoView> it = copyOnWriteArrayList.iterator();
        int i10 = 0;
        while (true) {
            String strDisplayName = null;
            if (!it.hasNext()) {
                CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList2 = copyOnWriteArrayList;
                String[] strArr3 = strArr2;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_add);
                ah.a.f(1258425417728L, strArr3);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search);
                ah.a.f(1327144894464L, strArr3);
                sh.h.d(hVar, v8.d(string2, " (", string3, ")"), null, null, false, false, null, 840, null, null, null, null, false, null, null, false, new c5(this, 2), 65470);
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_add);
                ah.a.f(1395864371200L, strArr3);
                sh.h.d(hVar, string4, null, null, false, false, null, 1266, null, null, null, null, false, null, null, false, new o0(1, this), 65470);
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
                ah.a.f(1464583847936L, strArr3);
                hVar.i(string5);
                l lVar = l.j;
                lVar.getClass();
                w wVarB = cg.k.b(lVar, null);
                Map<String, String> map2 = wVarB != null ? wVarB.f5919c : null;
                if (copyOnWriteArrayList2.size() > 1) {
                    String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.save_state);
                    ah.a.f(1533303324672L, strArr3);
                    map = map2;
                    z10 = true;
                    sh.h.d(hVar, string6, null, null, false, false, null, Integer.valueOf(ag.f13166k), null, null, null, null, false, null, null, false, new m4(2, this, map2), 65470);
                } else {
                    map = map2;
                    z10 = true;
                }
                if (map == null || (map.isEmpty() ^ z10) != z10) {
                    strArr = strArr3;
                } else {
                    String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_state);
                    strArr = strArr3;
                    ah.a.f(1602022801408L, strArr);
                    sh.h.d(hVar, string7, null, null, false, false, null, 215, null, null, null, null, false, null, null, false, new dh.g(this, 3), 65470);
                }
                String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
                ah.a.f(1670742278144L, strArr);
                sh.h.d(hVar, string8, null, null, false, false, null, 1876, null, null, null, null, false, null, null, false, new dh.h(this, 2), 65470);
                String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_exit);
                ah.a.f(1739461754880L, strArr);
                sh.h.d(hVar, string9, null, null, false, false, null, 517, null, null, null, null, false, null, null, false, new dh.i(this, 2), 65470);
                hVar.g(this);
                return;
            }
            StudioVideoView next = it.next();
            int i11 = i10 + 1;
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            StudioVideoView studioVideoView = next;
            ng.e channel = studioVideoView.getChannel();
            if (channel != null) {
                strDisplayName = channel.displayName();
            }
            sh.h.d(hVar, z.e(i11, ". ", strDisplayName), null, null, false, false, new gg.a(15), null, null, null, null, null, false, null, null, false, new z0(studioActivity, i10, studioVideoView), 65502);
            strArr2 = strArr2;
            i10 = i11;
            copyOnWriteArrayList = copyOnWriteArrayList;
            studioActivity = this;
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x004d  */
    public final void y() {
        Map<String, String> map;
        int i10;
        l lVar = l.j;
        lVar.getClass();
        pc.a aVar = null;
        w wVarB = cg.k.b(lVar, null);
        if (wVarB == null || (map = wVarB.f5919c) == null) {
            return;
        }
        if (map.isEmpty()) {
            map = null;
        }
        if (map == null) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restore_state);
        ah.a.f(1864015806464L, k.f36809a);
        int i11 = 6;
        sh.h hVar = new sh.h(string, aVar, i11);
        int i12 = 1;
        while (i12 < 10) {
            String str = map.get(String.valueOf(i12));
            if (str == null) {
                i10 = i12;
            } else {
                int i13 = 0;
                List<String> listW = xc.n.W(str, new char[]{','}, i11);
                ArrayList arrayList = new ArrayList();
                for (String str2 : listW) {
                    e2.f761a.getClass();
                    ng.e eVarH = i0.h(e2.f765e, str2);
                    if (eVarH != null) {
                        arrayList.add(eVarH);
                    }
                }
                if (arrayList.isEmpty()) {
                    i10 = i12;
                } else {
                    String strH0 = s.h0(arrayList, null, null, null, new o5(5), 31);
                    boolean z10 = m1.f35931a;
                    i10 = i12;
                    sh.h.d(hVar, strH0, null, null, false, false, new gg.a(m1.s(i12 - 1)), null, null, null, null, null, false, null, null, false, new y0(i13, this, str), 65502);
                }
            }
            i12 = i10 + 1;
            i11 = 6;
        }
        hVar.g(this);
    }

    public final void z(final int i10, final StudioVideoView studioVideoView) {
        String[] strArr;
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList;
        int i11;
        int i12 = i10 + 1;
        ng.e channel = studioVideoView.getChannel();
        sh.h hVar = new sh.h(z.e(i12, ". ", channel != null ? channel.displayName() : null), new o0(0, this), 4);
        boolean zA = kotlin.jvm.internal.l.a(this.f33433o, studioVideoView);
        String[] strArr2 = k.f36809a;
        if (zA) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_minimize);
            ah.a.f(2031519531008L, strArr2);
            strArr = strArr2;
            sh.h.d(hVar, string, null, null, false, false, null, 1457, null, null, null, null, false, null, null, false, new ch.f(this, 3), 65470);
        } else {
            strArr = strArr2;
        }
        boolean zA2 = kotlin.jvm.internal.l.a(this.f33433o, studioVideoView);
        CopyOnWriteArrayList<StudioVideoView> copyOnWriteArrayList2 = this.f33431m;
        int i13 = 1;
        if (zA2 || copyOnWriteArrayList2.size() <= 1) {
            copyOnWriteArrayList = copyOnWriteArrayList2;
        } else {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_maximize);
            ah.a.f(2100239007744L, strArr);
            copyOnWriteArrayList = copyOnWriteArrayList2;
            sh.h.d(hVar, string2, null, null, false, false, null, 1454, null, null, null, null, false, null, null, false, new ig.a(i13, this, studioVideoView), 65470);
        }
        if (!kotlin.jvm.internal.l.a(this.f33432n, studioVideoView)) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_set_sound);
            ah.a.f(2168958484480L, strArr);
            sh.h.d(hVar, string3, null, null, false, false, null, 1405, null, null, null, null, false, null, null, false, new p0(0, this, studioVideoView), 65470);
        }
        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title);
        ah.a.f(2237677961216L, strArr);
        sh.h.d(hVar, string4, null, null, false, false, null, 1248, null, null, null, null, false, null, null, false, new jg.q0(0, this, studioVideoView), 65470);
        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_remove);
        ah.a.f(2306397437952L, strArr);
        sh.h.d(hVar, string5, null, null, false, false, null, 2104, null, null, null, null, false, null, null, false, new ag.h(2, this, studioVideoView), 65470);
        if (studioVideoView.getChannel() != null) {
            String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.restart);
            ah.a.f(2375116914688L, strArr);
            i11 = 1;
            sh.h.d(hVar, string6, null, null, false, false, new gg.a(79), null, null, null, null, null, false, null, null, false, new z3(1, this, studioVideoView), 65502);
        } else {
            i11 = 1;
        }
        if (copyOnWriteArrayList.size() > i11) {
            String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_place);
            ah.a.f(2443836391424L, strArr);
            sh.h.d(hVar, string7, null, null, false, false, null, 1621, null, null, null, null, false, null, null, false, new pc.a() { // from class: jg.r0
                @Override // pc.a
                public final Object invoke() {
                    int i14 = StudioActivity.u;
                    final StudioActivity studioActivity = this.f25764a;
                    studioActivity.w();
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.change_pip_place);
                    ah.a.f(4866197946368L, xa.k.f36809a);
                    final int i15 = i10;
                    final StudioVideoView studioVideoView2 = studioVideoView;
                    sh.h hVar2 = new sh.h(string8, new pc.a() { // from class: jg.v0
                        @Override // pc.a
                        public final Object invoke() {
                            int i16 = StudioActivity.u;
                            studioActivity.z(i15, studioVideoView2);
                            return cc.r.f5602a;
                        }
                    }, 4);
                    int size = studioActivity.f33431m.size();
                    final int i16 = 0;
                    while (i16 < size) {
                        int i17 = i16 + 1;
                        int i18 = size;
                        sh.h.d(hVar2, String.valueOf(i17), null, null, false, false, null, null, null, null, null, Boolean.valueOf(i15 == i16), false, null, null, false, new pc.a() { // from class: jg.w0
                            @Override // pc.a
                            public final Object invoke() {
                                int i19 = i16;
                                StudioActivity studioActivity2 = studioActivity;
                                Collections.swap(studioActivity2.f33431m, i15, i19);
                                studioActivity2.t();
                                studioActivity2.w();
                                return cc.r.f5602a;
                            }
                        }, 64510);
                        i16 = i17;
                        size = i18;
                        i15 = i15;
                    }
                    hVar2.g(studioActivity);
                    return cc.r.f5602a;
                }
            }, 65470);
            hVar = hVar;
        }
        hVar.g(this);
    }
}
