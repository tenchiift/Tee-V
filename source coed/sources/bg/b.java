package bg;

import ah.d4;
import ah.g4;
import ah.j;
import ah.m5;
import ah.n5;
import ah.o5;
import ah.v4;
import ah.w2;
import ah.z2;
import cc.n;
import cc.r;
import java.util.Arrays;
import java.util.Iterator;
import java.util.concurrent.TimeUnit;
import og.i;
import okhttp3.OkHttpClient;
import pc.l;
import studio.scillarium.ottnavigator.R;
import vh.p;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4672a;

    public /* synthetic */ b(int i10) {
        this.f4672a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f4672a;
        String[] strArr = k.f36809a;
        switch (i10) {
            case 0:
                OkHttpClient.Builder builder = new OkHttpClient.Builder();
                TimeUnit timeUnit = TimeUnit.MILLISECONDS;
                builder.connectTimeout(15000L, timeUnit);
                builder.writeTimeout(30000L, timeUnit);
                builder.readTimeout(30000L, timeUnit);
                Iterator<l<OkHttpClient.Builder, r>> it = f.f4686h.iterator();
                while (it.hasNext()) {
                    it.next().invoke(builder);
                }
                return builder.build();
            case 1:
                int i11 = 1;
                int i12 = 2;
                int i13 = 3;
                return Arrays.asList(new fh.c.b(new ch.b(i11)), new fh.c.b(new cg.f(i12)), new fh.c.b(new cg.g(i11)), new fh.c.b(new z2(i13), new d4(i13)), new fh.c.b(new v4(i11), new m5(i12)), new fh.c.b(new g4(i13)), new fh.c.b(new n5(i13)), new fh.c.b(new o5(i11), new d(i11)), new fh.c.b(new j(i11), new w2(i12)));
            case 2:
                return 1248;
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.radio_stations);
            case 4:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.current_epg_info);
            case 5:
                return Arrays.asList("box_mac", "box_client");
            case 6:
                return ah.a.f(152909425672192L, strArr);
            case 7:
                return ah.a.f(152325310119936L, strArr);
            case 8:
                n nVar = p.f35950a;
                return p.g() ? ah.a.f(158441343549440L, strArr) : ah.a.f(158467113353216L, strArr);
            case 9:
                i iVar = i.All;
                String strF = ah.a.f(28677496635392L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels);
                ah.a.f(28737626177536L, strArr);
                return new ng.c(iVar, strF, string);
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_set_pause_on_title);
            case 11:
                return ah.a.f(18086107283456L, strArr);
            default:
                return ah.a.f(46398531698688L, strArr);
        }
    }
}
