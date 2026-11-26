package ag;

import ah.s0;
import android.os.Handler;
import android.os.Looper;
import com.applovin.impl.v8;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import java.text.SimpleDateFormat;
import java.util.Locale;
import kg.g3;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;
import vh.h1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f573a;

    public /* synthetic */ d0(int i10) {
        this.f573a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f573a) {
            case 0:
                return new Handler(Looper.getMainLooper());
            case 1:
                return g3.W.y(true);
            case 2:
                return Boolean.valueOf(((int) g3.f26778y0.t(true)) < 0);
            case 3:
                h1 h1Var = h1.f35887a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
                int[] iArrG = studio.scillarium.ottnavigator.b.a.a().g();
                h1Var.getClass();
                int i10 = !h1.a(bVarA, iArrG) ? 242 : ct.f14579i;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                if (!AppStd.class.equals(studio.scillarium.ottnavigator.b.a.a().getClass())) {
                    i10 += 4;
                }
                fg.b bVar2 = s0.f1009a;
                if (bVar2 == null) {
                    bVar2 = null;
                }
                bVar2.f22867e = i10 == 240;
                return cc.r.f5602a;
            case 4:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("archive");
                return str == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive) : str;
            case 5:
                return 319;
            case 6:
                return 1621;
            case 7:
                return ah.a.f(152776281686016L, xa.k.f36809a);
            case 8:
                return ah.a.f(152351079923712L, xa.k.f36809a);
            case 9:
                String[] strArr = xa.k.f36809a;
                return dc.b0.g(new cc.j(ah.a.f(159334696747008L, strArr), Integer.valueOf(R.string.settings_codec_auto)), new cc.j(ah.a.f(159356171583488L, strArr), Integer.valueOf(R.string.settings_codec_hard)), new cc.j(ah.a.f(159377646419968L, strArr), Integer.valueOf(R.string.hardware_codec_exo1)), new cc.j(ah.a.f(159399121256448L, strArr), Integer.valueOf(R.string.cfg_codec_system)), new cc.j(ah.a.f(159429186027520L, strArr), Integer.valueOf(R.string.settings_codec_soft_vlc)));
            case 10:
                String[] strArr2 = xa.k.f36809a;
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? ah.a.f(158896610082816L, strArr2) : ah.a.f(158922379886592L, strArr2);
            case 11:
                return ah.a.f(99282464014336L, xa.k.f36809a);
            case 12:
                return cc.r.f5602a;
            case 13:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type_grid), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center), ")");
            case 14:
                return cc.r.f5602a;
            case 15:
                return cc.r.f5602a;
            case 16:
                return ah.a.f(44684839747584L, xa.k.f36809a);
            case 17:
                return new SimpleDateFormat("EEEE, d MMMM", Locale.getDefault());
            case 18:
                return ah.a.f(17690970292224L, xa.k.f36809a);
            default:
                return ah.a.f(17132624543744L, xa.k.f36809a);
        }
    }
}
