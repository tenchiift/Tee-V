package ah;

import android.content.Context;
import com.applovin.impl.v8;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q2 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f976a;

    public /* synthetic */ q2(int i10) {
        this.f976a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x023b  */
    @Override // pc.a
    public final Object invoke() {
        boolean z10 = false;
        switch (this.f976a) {
            case 0:
                return cc.r.f5602a;
            case 1:
                Context context = cg.k.f5863a;
                if (context == null) {
                    context = null;
                }
                wb.m.a aVar = new wb.m.a(new File(context.getFilesDir(), "prf2").getAbsolutePath());
                aVar.f36224c = new cg.k.b();
                String str = aVar.f36222a + aVar.f36223b;
                ConcurrentHashMap concurrentHashMap = wb.m.a.f36221d;
                wb.m mVar = (wb.m) concurrentHashMap.get(str);
                if (mVar == null) {
                    synchronized (wb.m.a.class) {
                        try {
                            mVar = (wb.m) concurrentHashMap.get(str);
                            if (mVar == null) {
                                wb.m mVar2 = new wb.m(aVar.f36222a, aVar.f36223b, null, aVar.f36224c, 0);
                                concurrentHashMap.put(str, mVar2);
                                mVar = mVar2;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                }
                return mVar;
            case 2:
                return a.f(146591528779776L, xa.k.f36809a);
            case 3:
                Map mapG = dc.b0.g(new cc.j(907276956453610L, 24), new cc.j(456877126842092L, 25));
                ArrayList arrayList = new ArrayList(mapG.size());
                for (Map.Entry entry : mapG.entrySet()) {
                    arrayList.add(new cc.j(String.valueOf(((Number) entry.getKey()).longValue()), Integer.valueOf(((Number) entry.getValue()).intValue())));
                }
                return dc.b0.n(arrayList);
            case 4:
                List listAsList = Arrays.asList("sd", "hd", "hd 50fps", "fhd", "50fps", "uhd", "4k", "orig");
                ArrayList arrayList2 = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    arrayList2.add(" " + ((String) it.next()));
                }
                return arrayList2;
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                if (AppStd.class.equals(studio.scillarium.ottnavigator.b.a.a().getClass())) {
                    vh.h1 h1Var = vh.h1.f35887a;
                    studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                    int[] iArrG = studio.scillarium.ottnavigator.b.a.a().g();
                    h1Var.getClass();
                    z10 = vh.h1.a(bVarA, iArrG) ? false : true;
                }
                return Boolean.valueOf(z10);
            case 6:
                return new gg.a(90);
            case 7:
                return a.f(152849296130048L, xa.k.f36809a);
            case 8:
                return a.f(152067612082176L, xa.k.f36809a);
            case 9:
                String[] strArr = xa.k.f36809a;
                return dc.b0.g(new cc.j(a.f(159927402233856L, strArr), Integer.valueOf(R.style.FontStyle_Small)), new cc.j(a.f(159953172037632L, strArr), Integer.valueOf(R.style.FontStyle_Large)), new cc.j(a.f(159978941841408L, strArr), Integer.valueOf(R.style.FontStyle_Huge)), new cc.j(a.f(160000416677888L, strArr), Integer.valueOf(R.style.FontStyle_Giant)), new cc.j(a.f(160026186481664L, strArr), Integer.valueOf(R.style.FontStyle_Normal)));
            case 10:
                String[] strArr2 = xa.k.f36809a;
                return dc.b0.g(new cc.j(1, a.f(158943854723072L, strArr2)), new cc.j(2, a.f(158961034592256L, strArr2)), new cc.j(3, a.f(158982509428736L, strArr2)), new cc.j(4, a.f(159003984265216L, strArr2)), new cc.j(5, a.f(159034049036288L, strArr2)), new cc.j(6, a.f(159059818840064L, strArr2)), new cc.j(7, a.f(159085588643840L, strArr2)), new cc.j(8, a.f(159111358447616L, strArr2)));
            case 11:
                return 1266;
            case 12:
                int i10 = ShowDescriptionView.U;
                return Boolean.valueOf(kg.g3.f26773x0.l(true));
            case 13:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.xt_compact_card), " 2 (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.on_bottom), ")");
            case 14:
                return new ag.y();
            case 15:
                return Boolean.valueOf(kg.g3.L1.l(true));
            case 16:
                return a.f(44908178046976L, xa.k.f36809a);
            case 17:
                cc.n nVar = vh.p.f35950a;
                int i11 = vh.p.b().getResources().getConfiguration().screenLayout & 15;
                if (!vh.p.f() && !vh.p.g() && vh.p.d().hasSystemFeature("android.hardware.touchscreen") && vh.p.b().getResources().getConfiguration().smallestScreenWidthDp >= 600 && (i11 == 3 || i11 == 4)) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            default:
                return a.f(16746077487104L, xa.k.f36809a);
        }
    }
}
