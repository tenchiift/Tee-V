package studio.scillarium.ottnavigator;

import ag.g0;
import ah.x1;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.View;
import cc.j;
import cc.n;
import cc.r;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import j1.p;
import java.lang.ref.WeakReference;
import java.util.Collections;
import jg.a0;
import jg.z;
import kg.f3;
import kg.g3;
import kg.v0;
import kotlin.jvm.internal.l;
import oh.l1;
import sh.r2;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import vh.f1;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class MainActivity extends BaseTopLevelActivity {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static boolean f33393p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final n f33394q = new n(new x1(3));

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static WeakReference<MainActivity> f33395r;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f33396m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WeakReference<c> f33397n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f33398o;

    public static final class a {
        public static boolean a() {
            return ((Boolean) MainActivity.f33394q.getValue()).booleanValue();
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final String k() {
        return (String) f1.f35868y.getValue();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final void m() {
        c cVarP = p();
        if (cVarP != null) {
            b bVar = b.f33462g;
            if (b.a.b().f21852a) {
                n nVar = g0.f588c;
                Integer num = 500;
                long jLongValue = num.longValue();
                c.d dVar = cVarP.f33476f0;
                if (dVar == null) {
                    dVar = null;
                }
                View view = dVar.f33515n;
                z zVar = new z(view != null ? new WeakReference(view) : null, cVarP);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(zVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(zVar, jLongValue);
                }
            } else {
                c.d dVar2 = cVarP.f33476f0;
                if (dVar2 == null) {
                    dVar2 = null;
                }
                View view2 = dVar2.f33515n;
                if (view2 != null) {
                    view2.setVisibility(8);
                }
            }
            n nVar2 = g0.f588c;
            c.d dVar3 = cVarP.f33476f0;
            if (dVar3 == null) {
                dVar3 = null;
            }
            View view3 = dVar3.f33503a;
            Integer num2 = -1;
            long jLongValue2 = num2.longValue();
            a0 a0Var = new a0(view3 != null ? new WeakReference(view3) : null, cVarP);
            if (jLongValue2 <= 0) {
                ((Handler) g0.f588c.getValue()).post(a0Var);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(a0Var, jLongValue2);
            }
        }
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    @SuppressLint({"MissingSuperCall"})
    public final void onBackPressed() {
        View view;
        WeakReference<androidx.fragment.app.c> weakReference;
        c cVarP = p();
        androidx.fragment.app.c cVar = (cVarP == null || (weakReference = cVarP.f33473c0) == null) ? null : weakReference.get();
        if (cVar instanceof lh.b) {
            lh.b bVar = (lh.b) cVar;
            if (bVar.q() && !bVar.r() && (view = bVar.G) != null && view.getWindowToken() != null && bVar.G.getVisibility() == 0 && bVar.S()) {
                return;
            }
        }
        c cVarP2 = p();
        if (cVarP2 == null || !cVarP2.Y()) {
            boolean z10 = kg.a.f26494a;
            boolean z11 = v0.a.f26938a;
            if (g3.f26717n1.l(true)) {
                b bVar2 = b.f33462g;
                if (b.a.a().l()) {
                    return;
                }
            }
            n nVar = g0.f588c;
            if (this.f33396m + ((long) 2000) < System.currentTimeMillis() + g0.f586a) {
                boolean z12 = m1.f35931a;
                b bVar3 = b.f33462g;
                m1.B(this, b.a.a().getString(R.string.press_back_once_more_to_exit), null);
                this.f33396m = System.currentTimeMillis() + g0.f586a;
                return;
            }
            if (!f3.W.a()) {
                getOnBackPressedDispatcher().c();
                return;
            }
            finishAndRemoveTask();
            b bVar4 = b.f33462g;
            b.a.a().c(this, false);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.activity.ComponentActivity, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (a.a()) {
            int i10 = configuration.orientation;
            if (i10 == 1) {
                f33393p = true;
            } else if (i10 != 2) {
                n nVar = g0.f588c;
            } else {
                f33393p = false;
            }
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        Bundle extras;
        String string;
        Bundle extras2;
        Bundle extras3;
        Bundle extras4;
        super.onCreate(bundle);
        f33395r = new WeakReference<>(this);
        if (a.a()) {
            setRequestedOrientation(2);
            f33393p = true;
        }
        c cVar = new c();
        if (this.f33398o || bundle == null) {
            cVar.f33474d0 = true;
            this.f33398o = false;
        }
        Intent intent = getIntent();
        String string2 = (intent == null || (extras4 = intent.getExtras()) == null) ? null : extras4.getString("_auto_open_ch_id");
        if (string2 != null) {
            cVar.V = string2;
            Intent intent2 = getIntent();
            long j = (intent2 == null || (extras3 = intent2.getExtras()) == null) ? 0L : extras3.getLong("_auto_open_vid_from");
            Intent intent3 = getIntent();
            long j10 = (intent3 == null || (extras2 = intent3.getExtras()) == null) ? 0L : extras2.getLong("_auto_open_vid_pos");
            if (j > 0 && j10 > 0) {
                cVar.W = new j(Long.valueOf(j), Long.valueOf(j10));
            }
        }
        Intent intent4 = getIntent();
        if (intent4 != null && (extras = intent4.getExtras()) != null && (string = extras.getString("_auto_open_vod_id")) != null) {
            cVar.X = string;
        }
        p pVarG = g();
        pVarG.getClass();
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(pVarG);
        aVar.d(android.R.id.content, cVar);
        aVar.f(true);
        this.f33397n = new WeakReference<>(cVar);
        q(getIntent());
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
        if (i10 == 84) {
            n nVar = vh.p.f35950a;
            if (vh.p.e()) {
                b bVar = b.f33462g;
                if (b.a.a().l()) {
                    new r2(this, null, null, null, 110);
                    return true;
                }
                boolean z10 = m1.f35931a;
                m1.B(this, b.a.a().getString(R.string.feature_requires_premium), null);
                r rVar = r.f5602a;
                return true;
            }
        }
        return super.onKeyDown(i10, keyEvent);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.activity.ComponentActivity, android.app.Activity
    public final void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        q(intent);
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        if (this.f33398o) {
            c cVarP = p();
            if (cVarP != null) {
                cVarP.f33474d0 = true;
            }
            this.f33398o = false;
        }
        super.onResume();
    }

    public final c p() {
        WeakReference<c> weakReference = this.f33397n;
        c cVar = weakReference != null ? weakReference.get() : null;
        if (cVar == null || !cVar.q() || cVar.r() || cVar.f2804a < 7 || cVar.B) {
            return null;
        }
        return cVar;
    }

    public final void q(Intent intent) {
        Uri data;
        String host;
        String lastPathSegment;
        String lastPathSegment2;
        String stringExtra;
        Uri data2;
        String stringExtra2;
        if (kg.a.f26507o != null) {
            String action = intent != null ? intent.getAction() : null;
            if (action != null) {
                int iHashCode = action.hashCode();
                if (iHashCode != -1173171990) {
                    if (iHashCode == 2068413101 && action.equals("android.intent.action.SEARCH") && (stringExtra2 = intent.getStringExtra("query")) != null && stringExtra2.length() != 0) {
                        new r2(this, Collections.singletonList(stringExtra2), null, null, 124);
                        return;
                    }
                } else if (action.equals("android.intent.action.VIEW") && (data2 = intent.getData()) != null) {
                    l.a(data2.getScheme(), "ottnav");
                }
            }
        }
        String action2 = intent != null ? intent.getAction() : null;
        if (action2 != null) {
            int iHashCode2 = action2.hashCode();
            if (iHashCode2 != -1173171990) {
                if (iHashCode2 == 2068413101 && action2.equals("android.intent.action.SEARCH") && (stringExtra = intent.getStringExtra("query")) != null && stringExtra.length() != 0) {
                    new r2(this, Collections.singletonList(stringExtra), null, null, 124);
                    return;
                }
                return;
            }
            if (action2.equals("android.intent.action.VIEW") && (data = intent.getData()) != null && l.a(data.getScheme(), "ottnav") && (host = data.getHost()) != null) {
                int iHashCode3 = host.hashCode();
                if (iHashCode3 == 116939) {
                    if (host.equals("vod") && (lastPathSegment = data.getLastPathSegment()) != null) {
                        c cVarP = p();
                        if (cVarP == null) {
                            intent.putExtra("_auto_open_vod_id", lastPathSegment);
                            return;
                        }
                        cVarP.X = lastPathSegment;
                        if ((jg.a.f25653b & 128) == 128) {
                            lh.e eVar = cVarP.Z;
                            new l1(eVar != null ? eVar : null, cVarP).run();
                        }
                        r rVar = r.f5602a;
                        return;
                    }
                    return;
                }
                if (iHashCode3 == 738950403 && host.equals(LocalChannelInfo.KEY_CHANNEL) && (lastPathSegment2 = data.getLastPathSegment()) != null) {
                    c cVarP2 = p();
                    if (cVarP2 == null) {
                        intent.putExtra("_auto_open_ch_id", lastPathSegment2);
                        return;
                    }
                    j<Long, ? extends pc.p<? super Activity, ? super c, r>> jVar = c.o0;
                    cVarP2.V = lastPathSegment2;
                    cVarP2.W = null;
                    if ((jg.a.f25653b & 2) == 2) {
                        lh.e eVar2 = cVarP2.Z;
                        new l1(eVar2 != null ? eVar2 : null, cVarP2).run();
                    }
                    r rVar2 = r.f5602a;
                }
            }
        }
    }
}
