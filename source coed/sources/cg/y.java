package cg;

import android.hardware.input.InputManager;
import java.util.Arrays;
import kg.f3;
import okhttp3.OkHttpClient;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class y implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5922a;

    public /* synthetic */ y(int i10) {
        this.f5922a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f5922a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                return Arrays.asList("1", "on", "true");
            case 1:
                return new ch.o();
            case 2:
                return Boolean.valueOf(f3.O.a());
            case 3:
                return 1080;
            case 4:
                return ah.a.f(152900835737600L, strArr);
            case 5:
                return ah.a.f(152316720185344L, strArr);
            case 6:
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? ah.a.f(158741991260160L, strArr) : ah.a.f(158759171129344L, strArr);
            case 7:
                return studio.scillarium.ottnavigator.c.b.f33490h.f33498a.invoke();
            case 8:
                return studio.scillarium.ottnavigator.c.b.f33489g.f33498a.invoke();
            case 9:
                og.i iVar = og.i.Favorite;
                String strF = ah.a.f(28552942583808L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_fav_channels);
                ah.a.f(28613072125952L, strArr);
                return new ng.c(iVar, strF, string);
            case 10:
                return og.i.values();
            case 11:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide);
            case 12:
                return a8.d.l();
            case 13:
                cc.n nVar2 = vh.p.f35950a;
                return (InputManager) vh.p.b().getSystemService("input");
            case 14:
                return ah.a.f(18030272708608L, strArr);
            case 15:
                return ah.a.f(46334107189248L, strArr);
            default:
                return new OkHttpClient();
        }
    }
}
