package eg;

import ag.g0;
import ah.e2;
import ah.u4;
import android.os.Bundle;
import android.os.Handler;
import android.util.JsonReader;
import cc.j;
import cc.r;
import com.applovin.impl.v8;
import dc.b0;
import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import kg.e1;
import kotlin.jvm.internal.z;
import nh.d0;
import og.a0;
import oh.k4;
import oh.p1;
import oh.p1.d;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.f;
import studio.scillarium.ottnavigator.i;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import vg.t;
import vh.r0;
import xc.k;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22595a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22596b;

    public /* synthetic */ a(Object obj, int i10) {
        this.f22595a = i10;
        this.f22596b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        Integer numN;
        Integer numN2;
        String string;
        ArrayList arrayListB;
        int i10 = this.f22595a;
        int i11 = 3;
        int i12 = 0;
        Object obj = this.f22596b;
        switch (i10) {
            case 0:
                d dVar = (d) obj;
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                for (d.a aVar : dVar.f22605e.values()) {
                    linkedHashSet.add(new j(Integer.valueOf(aVar.f22616a), Integer.valueOf(aVar.f22621f & 127)));
                }
                for (int i13 = 0; i13 < 512; i13++) {
                    linkedHashSet.add(new j(Integer.valueOf(i13), Integer.valueOf(dVar.f22606f[i13] & 127)));
                }
                File[] fileArrListFiles = dVar.f22601a.listFiles();
                if (fileArrListFiles != null) {
                    int i14 = 0;
                    for (File file : fileArrListFiles) {
                        List listW = n.W(file.getName(), new char[]{'.'}, 6);
                        if (listW.size() == 2 && (numN = k.n(10, (String) listW.get(0))) != null && (numN2 = k.n(10, (String) listW.get(1))) != null && !linkedHashSet.contains(new j(numN, numN2))) {
                            file.length();
                            file.delete();
                            i14++;
                        }
                    }
                    i12 = i14;
                }
                if (i12 > 0) {
                    cc.n nVar = g0.f588c;
                }
                return r.f5602a;
            case 1:
                androidx.fragment.app.c cVar = ((jg.c) obj).f2824w;
                studio.scillarium.ottnavigator.c cVar2 = cVar instanceof studio.scillarium.ottnavigator.c ? (studio.scillarium.ottnavigator.c) cVar : null;
                if (cVar2 != null) {
                    studio.scillarium.ottnavigator.c.k0(cVar2, true, true, 4);
                }
                return r.f5602a;
            case 2:
                f fVar = (f) obj;
                return new j(Integer.valueOf((int) ((Number) fVar.f33553q.getValue()).doubleValue()), Integer.valueOf((int) ((Number) fVar.f33554r.getValue()).doubleValue()));
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_player_resize_mode);
                switch (((i) obj).f33616b.f33555s) {
                    case 1:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                        break;
                    case 2:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fill_details);
                        break;
                    case 3:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_details);
                        break;
                    case 4:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_zoom_in_details);
                        break;
                    case 5:
                        string = "16:9";
                        break;
                    case 6:
                        string = "21:9";
                        break;
                    case 7:
                        string = "18:9";
                        break;
                    case 8:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_zoom_shrink);
                        break;
                    default:
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_aspect_ratio_fit_details);
                        break;
                }
                return v8.d(string2, " (", string, ")");
            case 4:
                new e1().a(((LauncherButtons) obj).f33643a, null);
                return r.f5602a;
            case 5:
                d0.e((d0) obj, null, 3);
                return r.f5602a;
            case 6:
                JsonReader jsonReader = (JsonReader) obj;
                a0.a aVar2 = new a0.a();
                z zVar = new z();
                cc.n nVar2 = ag.k.f605a;
                ag.k.d(jsonReader, new u4(aVar2, jsonReader, zVar, i11));
                if (zVar.f27030a < 1562871850000L) {
                    zVar.f27030a = 1562871850000L;
                }
                aVar2.f29887b = zVar.f27030a;
                return aVar2;
            case 7:
                p1 p1Var = (p1) obj;
                Bundle bundle = p1Var.f2809f;
                if (bundle != null ? bundle.getBoolean("is_series", false) : false) {
                    e2.f761a.getClass();
                    arrayListB = e2.f768h.C(null);
                } else {
                    e2.f761a.getClass();
                    arrayListB = e2.f768h.B(null);
                }
                ArrayList arrayList = new ArrayList();
                int size = arrayListB.size();
                while (i12 < size) {
                    Object obj2 = arrayListB.get(i12);
                    i12++;
                    e2.f761a.getClass();
                    if (!e2.f768h.z((jh.j) obj2)) {
                        arrayList.add(obj2);
                    }
                }
                ArrayList arrayList2 = arrayList.isEmpty() ? null : arrayList;
                cc.n nVar3 = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                p1.d dVar2 = p1Var.new d(arrayList2);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(dVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(dVar2, jLongValue);
                }
                return r.f5602a;
            case 8:
                ((k4) obj).a();
                return r.f5602a;
            case 9:
                ((qh.a) obj).f31823b.r();
                return r.f5602a;
            case 10:
                vg.e1 e1Var = new vg.e1(null, 44);
                a0.a aVar3 = ((t) obj).f30064a;
                e1Var.f30064a = aVar3 != null ? aVar3 : null;
                return e1Var;
            case 11:
                String[] strArr = xa.k.f36809a;
                vg.g0.c((vg.g0) obj, b0.f(new j(ah.a.f(67216238182400L, strArr), ah.a.f(67237713018880L, strArr)), new j(ah.a.f(67293547593728L, strArr), ah.a.f(67323612364800L, strArr))), false, false, null, false, 62);
                return r.f5602a;
            default:
                ((r0) obj).e();
                return r.f5602a;
        }
    }
}
