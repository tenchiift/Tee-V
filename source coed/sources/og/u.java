package og;

import ah.e2;
import android.net.Uri;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.constant.et;
import kg.g3;
import oh.d4;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30087a;

    public /* synthetic */ u(int i10) {
        this.f30087a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f30087a) {
            case 0:
                ah.a.f(99763500351488L, xa.k.f36809a);
                return new vg.j(null, null, null, 15);
            case 1:
                String strE = (String) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(121289876439040L, strArr);
                ah.a.f(11901354377216L, strArr);
                if (!xc.n.y(strE, ah.a.f(11918534246400L, strArr), false)) {
                    strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
                }
                Uri.Builder builderAppendPath = Uri.parse(strE).buildUpon().appendPath(ah.a.f(121302761340928L, strArr)).appendPath(ah.a.f(121345711013888L, strArr));
                bg.f fVar = bg.f.f4679a;
                String string = builderAppendPath.toString();
                ah.a.f(121401545588736L, strArr);
                String strA = bg.f.a(string, null, null, 54);
                if (strA == null) {
                    strA = ah.a.f(121461675130880L, strArr);
                }
                return Boolean.valueOf(xc.l.w(strA, ah.a.f(121465970098176L, strArr), false));
            case 2:
                return new d4.d((View) obj);
            case 3:
                return new cc.o(1170, null, null);
            case 4:
                if (kg.a.j && g3.I1.l(true) && (jg.a.f25653b & 128) == 128) {
                    e2.f761a.getClass();
                    if (e2.f768h.u()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 5:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_premium);
            default:
                return 8;
        }
    }
}
