package ah;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Movie;
import android.net.Uri;
import android.widget.FrameLayout;
import androidx.fragment.app.FragmentActivity;
import java.io.IOException;
import java.util.Map;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.search.GlobalSearchProvider;
import studio.scillarium.ottnavigator.ui.views.SubtitleOverlayContainer;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1041a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1042b;

    public /* synthetic */ u3(Object obj, int i10) {
        this.f1041a = i10;
        this.f1042b = obj;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() throws IOException {
        ContentResolver contentResolver;
        int i10 = this.f1041a;
        Object[] objArr = 0;
        Object obj = this.f1042b;
        switch (i10) {
            case 0:
                ((pc.a) obj).invoke();
                return cc.r.f5602a;
            case 1:
                String str = (String) obj;
                eg.d dVarA = cg.k.a();
                if (dVarA != null) {
                    dVarA.j(str, null, null);
                }
                return cc.r.f5602a;
            case 2:
                GlobalSearchProvider globalSearchProvider = (GlobalSearchProvider) obj;
                String[] strArr = GlobalSearchProvider.f33624d;
                try {
                    Context context = globalSearchProvider.getContext();
                    if (context != null && (contentResolver = context.getContentResolver()) != null) {
                        contentResolver.notifyChange(Uri.parse("content://" + ((String) globalSearchProvider.f33625a.getValue()) + "/search_suggest_query"), null);
                    }
                    break;
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
                return cc.r.f5602a;
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                if (!kotlin.jvm.internal.l.a(studio.scillarium.ottnavigator.b.a.a().getPackageName(), ((studio.scillarium.ottnavigator.b) obj).e())) {
                    cc.n nVar = vh.p.f35950a;
                    vh.p.a();
                }
                return cc.r.f5602a;
            case 4:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                boolean z10 = vh.m1.f35931a;
                return Boolean.valueOf(vh.m1.y(((studio.scillarium.ottnavigator.c) obj).K()));
            case 5:
                new oh.h3().m((FragmentActivity) obj);
                return cc.r.f5602a;
            case 6:
                nh.u.b bVar2 = (nh.u.b) obj;
                SubtitleOverlayContainer subtitleOverlayContainer = new SubtitleOverlayContainer(bVar2.f29213a);
                bVar2.f29214b.addView(subtitleOverlayContainer, new FrameLayout.LayoutParams(-1, -1));
                subtitleOverlayContainer.setVisibility(8);
                subtitleOverlayContainer.bringToFront();
                return subtitleOverlayContainer;
            case 7:
                return Boolean.valueOf(((oh.d4) obj).f30237m0 ? false : kg.g3.f26788z4.l(true));
            case 8:
                ((b0) obj).invoke("year");
                return cc.r.f5602a;
            case 9:
                oh.k4 k4Var = (oh.k4) obj;
                e2.f761a.getClass();
                d5.a aVarF = e2.f768h.f(true);
                kotlin.jvm.internal.y yVar = new kotlin.jvm.internal.y();
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                new sh.b3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library), new jh.z(aVarF, yVar, k4Var, 4)).a(k4Var.f30410a.K());
                return cc.r.f5602a;
            case 10:
                mg.s sVar = ((qh.a) obj).f31824c;
                og.a0 a0Var = og.a0.f29882a;
                sVar.invoke(og.a0.p(a.f(133225590554624L, xa.k.f36809a)));
                return cc.r.f5602a;
            case 11:
                og.a0.a aVar = (og.a0.a) obj;
                e2 e2Var = e2.f761a;
                e2Var.getClass();
                e2.f765e.o(aVar);
                d5 d5Var = e2.f768h;
                d5Var.getClass();
                e2.f(e2Var, new l4(objArr == true ? 1 : 0, d5Var, aVar));
                return cc.r.f5602a;
            case 12:
                vh.h0.b((nh.u) obj, false, 60000L);
                return cc.r.f5602a;
            case 13:
                pc.a<cc.r> aVar2 = ((sh.p3) obj).f33091f;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                return cc.r.f5602a;
            case 14:
                return Boolean.valueOf(((kotlin.jvm.internal.a0) obj).f27018a != 0);
            default:
                z2.o oVar = (z2.o) obj;
                z2.r rVar = oVar.f37313a;
                h3.l lVar = oVar.f37314b;
                vd.c0 c0Var = new vd.c0(new z2.m(rVar.h()));
                try {
                    Movie movieDecodeStream = Movie.decodeStream(c0Var.inputStream());
                    c0Var.close();
                    if (movieDecodeStream == null || movieDecodeStream.width() <= 0 || movieDecodeStream.height() <= 0) {
                        throw new IllegalStateException("Failed to decode GIF.");
                    }
                    Bitmap.Config config = (movieDecodeStream.isOpaque() && lVar.f23792g) ? Bitmap.Config.RGB_565 : m3.c.a(lVar.f23787b) ? Bitmap.Config.ARGB_8888 : lVar.f23787b;
                    i3.f fVar = lVar.f23790e;
                    h3.m mVar = lVar.f23796l;
                    b3.b bVar4 = new b3.b(movieDecodeStream, config, fVar);
                    Map<String, h3.m.b> map = mVar.f23801a;
                    Map<String, h3.m.b> map2 = mVar.f23801a;
                    map.get("coil#repeat_count");
                    bVar4.f4433q = -1;
                    map2.get("coil#animation_start_callback");
                    map2.get("coil#animation_end_callback");
                    map2.get("coil#animated_transformation");
                    bVar4.f4434r = null;
                    bVar4.f4435s = k3.a.f26202a;
                    bVar4.f4436t = false;
                    bVar4.invalidateSelf();
                    return new z2.e(bVar4, false);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(c0Var, th2);
                        throw th3;
                    }
                }
        }
    }
}
