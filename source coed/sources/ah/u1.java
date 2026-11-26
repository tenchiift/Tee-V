package ah;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.util.SparseArray;
import android.util.TypedValue;
import coil.memory.MemoryCache;
import com.huawei.hms.framework.common.ContainerUtils;
import defpackage.nl;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.PlayerHud;
import wh.k0.a;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1036a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1037b;

    public /* synthetic */ u1(Object obj, int i10) {
        this.f1036a = i10;
        this.f1037b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1036a;
        int i11 = 0;
        int i12 = 1;
        Object obj = this.f1037b;
        switch (i10) {
            case 0:
                ((v1.a) obj).f1060b.invoke();
                return cc.r.f5602a;
            case 1:
                fh.g.b bVar = (fh.g.b) obj;
                String str = bVar.f22945a;
                if (str == null) {
                    return dc.u.f21755a;
                }
                ag.x<SparseArray<String>> xVar = lg.a.f27900a;
                nl nlVar = nl.f29247a;
                String strO = nlVar.o(str);
                String str2 = bVar.f22946b;
                String strO2 = str2 != null ? nlVar.o(str2) : null;
                if (strO2 != null) {
                    return Arrays.asList(a0.a.b(" ", strO, ContainerUtils.KEY_VALUE_DELIMITER), a0.a.b(" ", strO2, ContainerUtils.KEY_VALUE_DELIMITER));
                }
                return Collections.singletonList(" " + strO + ContainerUtils.KEY_VALUE_DELIMITER);
            case 2:
                studio.scillarium.ottnavigator.b bVar2 = (studio.scillarium.ottnavigator.b) obj;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                try {
                    MemoryCache memoryCacheD = y2.a.a(bVar2).d();
                    if (memoryCacheD != null) {
                        memoryCacheD.clear();
                    }
                    break;
                } catch (Exception unused) {
                    cc.n nVar = ag.g0.f588c;
                }
                return cc.r.f5602a;
            case 3:
                ((studio.scillarium.ottnavigator.f) obj).g(false);
                return cc.r.f5602a;
            case 4:
                kg.k kVar = (kg.k) obj;
                cc.n nVar2 = x3.f1092a;
                x3.f(kVar.f26826a, new kg.r(kVar, i12));
                return cc.r.f5602a;
            case 5:
                new kg.e1().a(((LauncherButtons) obj).f33643a, null);
                return cc.r.f5602a;
            case 6:
                pc.a<cc.r> aVar = ((mg.h) obj).f28379e;
                if (aVar != null) {
                    aVar.invoke();
                }
                return cc.r.f5602a;
            case 7:
                ((nh.d0) obj).f29107a.j(kg.e3.f26563i);
                return cc.r.f5602a;
            case 8:
                e2.f761a.getClass();
                e2.f769i.getClass();
                v1.i((ng.e) obj, true);
                return cc.r.f5602a;
            case 9:
                TypedValue typedValue = new TypedValue();
                ((oh.p3) obj).f30528a.getTheme().resolveAttribute(R.attr.bg_light, typedValue, true);
                return Integer.valueOf(typedValue.data);
            case 10:
                oh.d4 d4Var = (oh.d4) obj;
                jh.j jVar = d4Var.f30236l0;
                if (jVar == null) {
                    jVar = null;
                }
                oh.d4.V(d4Var, jVar, null, 6);
                return cc.r.f5602a;
            case 11:
                ((qh.a) obj).a(null);
                return cc.r.f5602a;
            case 12:
                PlayerHud playerHud = (PlayerHud) obj;
                playerHud.u = true;
                PlayerActivity playerActivity = playerHud.f33768s;
                PlayerActivity playerActivity2 = playerActivity != null ? playerActivity : null;
                int i13 = PlayerActivity.O;
                playerActivity2.w(true);
                return cc.r.f5602a;
            case 13:
                return ((Context) obj).getApplicationContext().getSharedPreferences(a.f(77309411328L, xa.b.f36800a), 0);
            case 14:
                boolean z10 = vh.m1.f35931a;
                vh.m1.k((Activity) obj, "Requesting new feature");
                return cc.r.f5602a;
            case 15:
                ArrayList arrayList = (ArrayList) obj;
                ArrayList arrayList2 = new ArrayList();
                int size = arrayList.size();
                while (i11 < size) {
                    Object obj2 = arrayList.get(i11);
                    i11++;
                    if (((ng.e) obj2).f29052k) {
                        arrayList2.add(obj2);
                    }
                }
                return arrayList2;
            case 16:
                ((wh.e) obj).b();
                return cc.r.f5602a;
            case 17:
                cc.n nVar3 = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                wh.k0.a aVar2 = ((wh.k0) obj).new a();
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(aVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue);
                }
                return cc.r.f5602a;
            default:
                wh.p0.b();
                ((wh.f0) obj).invoke();
                return cc.r.f5602a;
        }
    }
}
