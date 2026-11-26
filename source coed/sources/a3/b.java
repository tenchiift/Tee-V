package a3;

import ag.g0;
import ah.e2;
import ah.x3;
import ah.y3;
import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.util.JsonWriter;
import androidx.appcompat.app.s;
import cc.n;
import cc.r;
import cg.z;
import dc.k;
import java.io.IOException;
import jh.j;
import kg.g3;
import nh.o;
import pc.l;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import vh.j1;
import vh.m1;
import vh.y;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f284a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f285b;

    public /* synthetic */ b(Object obj, int i10) {
        this.f284a = i10;
        this.f285b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        Object objInvoke;
        boolean z10 = false;
        z = false;
        z = false;
        z = false;
        boolean z11 = false;
        switch (this.f284a) {
            case 0:
                ((d) this.f285b).f297k = true;
                return r.f5602a;
            case 1:
                ag.a aVar = (ag.a) this.f285b;
                String str = (String) obj;
                String[] strArr = new String[2];
                Object value = x3.f1094c.getValue();
                n nVar = x3.f1092a;
                if (kotlin.jvm.internal.l.a((String) value, (String) x3.f1095d.getValue())) {
                    value = null;
                }
                strArr[0] = value;
                Object value2 = x3.f1092a.getValue();
                strArr[1] = kotlin.jvm.internal.l.a((String) value2, (String) x3.f1093b.getValue()) ? null : value2;
                if (k.v(strArr).contains(str)) {
                    n nVar2 = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    y3 y3Var = new y3(aVar);
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(y3Var);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(y3Var, jLongValue);
                    }
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 2:
                z zVar = (z) this.f285b;
                LauncherButtons.LauncherView launcherView = (LauncherButtons.LauncherView) obj;
                if ((jg.a.f25653b & 128) == 128) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    if (studio.scillarium.ottnavigator.b.a.a().l()) {
                        e2.f761a.getClass();
                        j jVarO = e2.f768h.o(zVar.c());
                        if (jVarO != null) {
                            if (launcherView == null) {
                                if (zVar.c() != null) {
                                }
                            } else if (!kotlin.jvm.internal.l.a(launcherView.getTag(), jVarO.d())) {
                                launcherView.setTag(jVarO.d());
                                launcherView.getTitle().setText(jVarO.f25967c.f22868a);
                                Integer num2 = jVarO.f25971g;
                                if (num2 == null) {
                                    objInvoke = num2;
                                    objInvoke = studio.scillarium.ottnavigator.c.b.j.f33498a.invoke();
                                }
                                objInvoke = num2;
                                if (objInvoke instanceof Integer) {
                                    launcherView.getIcon().a(((Number) objInvoke).intValue());
                                } else if (objInvoke instanceof gg.a) {
                                    launcherView.getIcon().d(((gg.a) objInvoke).f23529a);
                                }
                            }
                            z11 = true;
                        }
                    }
                }
                return Boolean.valueOf(z11);
            case 3:
                PlayerActivity playerActivity = ((o) this.f285b).f29152a;
                int iIntValue = ((Integer) obj).intValue();
                int i10 = m1.p(null) ? R.string.player_touch_to_cancel : R.string.player_press_to_cancel;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                m1.B(playerActivity, s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_warn_turn_off), " ", j1.g(iIntValue, playerActivity.getResources()), ". ", studio.scillarium.ottnavigator.b.a.a().getString(i10)), null);
                return r.f5602a;
            case 4:
                ag.z.a aVar2 = (ag.z.a) obj;
                ((JsonWriter) this.f285b).name((String) aVar2.f630a).value((String) aVar2.f631b);
                return r.f5602a;
            default:
                kg.k kVar = (kg.k) this.f285b;
                Uri data = ((Intent) obj).getData();
                if (data == null) {
                    return r.f5602a;
                }
                Activity activity = kVar.f26826a;
                Activity activity2 = kVar.f26826a;
                try {
                    activity.getContentResolver().takePersistableUriPermission(data, 1);
                    break;
                } catch (Exception unused) {
                }
                if (y.e(activity2, data.toString()).size() < 10) {
                    boolean z12 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    c.e(R.string.error_search_nothing_found, activity2, null);
                    return r.f5602a;
                }
                g3.a.c(g3.f26686i, g3.f26667e1, data.toString());
                e2 e2Var = e2.f761a;
                ah.s sVar = new ah.s(false ? 1 : 0);
                e2Var.getClass();
                e2.e(500, sVar);
                pc.a<r> aVar3 = kVar.j;
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                return r.f5602a;
        }
    }
}
