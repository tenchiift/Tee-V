package jg;

import ah.e2;
import ah.l5;
import android.app.Activity;
import android.os.Build;
import java.io.IOException;
import java.io.OutputStream;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import kg.e3;
import okhttp3.OkHttpClient;
import org.msgpack.core.buffer.OutputStreamBufferOutput;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.MediaPlayer;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.VodPlayActivity;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25675a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25676b;

    public /* synthetic */ f(Object obj, int i10) {
        this.f25675a = i10;
        this.f25676b = obj;
    }

    public /* synthetic */ f(String str, cg.w wVar) {
        this.f25675a = 8;
        this.f25676b = wVar;
    }

    /* JADX WARN: Code duplicated, block: B:82:0x0252  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = 0;
        switch (this.f25675a) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = (studio.scillarium.ottnavigator.b) this.f25676b;
                Activity activity = (Activity) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                ah.a.f(27689654157312L, xa.k.f36809a);
                if (!bVar.f33465b) {
                    bVar.f33465b = true;
                    OkHttpClient.Builder builderAddInterceptor = new OkHttpClient.Builder().addInterceptor(new g());
                    Proxy proxy = bg.f.f4687i;
                    if (proxy != null) {
                        builderAddInterceptor.proxy(proxy);
                    }
                    OkHttpClient okHttpClientBuild = builderAddInterceptor.build();
                    y2.d.a aVar = new y2.d.a(bVar);
                    aVar.f37010e = new cc.b(okHttpClientBuild);
                    zc.r0.f37555b.getClass();
                    gd.j jVar = gd.j.f23510a;
                    aVar.f37007b = h3.b.a(aVar.f37007b, jVar.S(20), null, null, 32765);
                    aVar.f37007b = h3.b.a(aVar.f37007b, null, jVar.S(20), null, 32763);
                    y2.b.a aVar2 = new y2.b.a();
                    aVar2.f37004e.add(new z2.v.a(0));
                    if (Build.VERSION.SDK_INT >= 28) {
                        aVar2.f37004e.add(new z2.p.a());
                    } else {
                        aVar2.f37004e.add(new z2.o.a());
                    }
                    aVar2.f37000a.add(new hh.h());
                    aVar2.f37000a.add(new lh.a0());
                    aVar.f37011f = aVar2.c();
                    int i11 = 2;
                    aVar.f37008c = new cc.n(new ah.c1(bVar, i11));
                    aVar.f37009d = new cc.n(new ah.d0(bVar, 3));
                    m3.o oVar = aVar.f37012g;
                    aVar.f37012g = new m3.o(oVar.f28047a, oVar.f28048b, false, oVar.f28050d, oVar.f28051e);
                    aVar.f37007b = h3.b.a(aVar.f37007b, null, null, new lh.y(), 32751);
                    y2.f fVarA = aVar.a();
                    synchronized (y2.a.class) {
                        y2.a.f36994b = fVarA;
                    }
                    e2 e2Var = e2.f761a;
                    ag.e0 e0Var = new ag.e0(bVar);
                    l5 l5Var = new l5(bVar, i11);
                    ah.a1 a1Var = new ah.a1(bVar, i11);
                    ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = e2.j;
                    if (scheduledThreadPoolExecutor == null) {
                        e2Var.getClass();
                    } else {
                        e2Var.getClass();
                        e2.a(scheduledThreadPoolExecutor);
                        scheduledThreadPoolExecutor.schedule(new ah.y1(e0Var, scheduledThreadPoolExecutor, l5Var, a1Var, 0), 10L, TimeUnit.MILLISECONDS);
                    }
                    Class<?> cls = activity.getClass();
                    if (cls.equals(MainActivity.class)) {
                        i10 = -1;
                    } else if (cls.equals(PlayerActivity.class)) {
                        i10 = -2;
                    } else if (cls.equals(StudioActivity.class)) {
                        i10 = -3;
                    } else if (cls.equals(VodPlayActivity.class)) {
                        i10 = -4;
                    }
                    bVar.f33469f = i10;
                } else if (bVar.f33466c) {
                    bVar.f33466c = false;
                    e2 e2Var2 = e2.f761a;
                    e2Var2.getClass();
                    e2.a(e2.c());
                    e2.f(e2Var2, new ah.x1(i10));
                } else {
                    e2.f761a.getClass();
                    ScheduledThreadPoolExecutor scheduledThreadPoolExecutor2 = e2.j;
                    if (scheduledThreadPoolExecutor2 == null || scheduledThreadPoolExecutor2.isShutdown()) {
                        bVar.f33466c = false;
                        e2 e2Var3 = e2.f761a;
                        e2Var3.getClass();
                        e2.a(e2.c());
                        e2.f(e2Var3, new ah.x1(i10));
                    }
                }
                return cc.r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f25676b;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar2 = studio.scillarium.ottnavigator.c.o0;
                cVar.W();
                og.b0.k("menu", "tv_guide");
                cVar.f0(null, null);
                return cc.r.f5602a;
            case 2:
                ((ah.d1.a) obj).b(((studio.scillarium.ottnavigator.f) this.f25676b).f33538a);
                return cc.r.f5602a;
            case 3:
                pc.l lVar = (pc.l) this.f25676b;
                oe.g.b bVar3 = oe.g.f29834b;
                oe.i iVar = new oe.i(new OutputStreamBufferOutput((OutputStream) obj, bVar3.f29838c), bVar3);
                try {
                    lVar.invoke(new ag.n(iVar));
                    cc.r rVar = cc.r.f5602a;
                    iVar.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(iVar, th2);
                        throw th3;
                    }
                }
            case 4:
                ArrayList arrayList = (ArrayList) this.f25676b;
                ng.e eVar = (ng.e) obj;
                if (kotlin.jvm.internal.l.a(eVar.q().j, Boolean.TRUE)) {
                    arrayList.add(eVar);
                }
                return cc.r.f5602a;
            case 5:
                ((sh.h.c) obj).a(kotlin.jvm.internal.l.a(((ng.e) this.f25676b).q().f899g, Boolean.TRUE));
                return cc.r.f5602a;
            case 6:
                PlayerLayerOverlayView playerLayerOverlayView = (PlayerLayerOverlayView) this.f25676b;
                e3 e3Var = (e3) obj;
                nh.u uVar = playerLayerOverlayView.j;
                if (uVar == null) {
                    uVar = null;
                }
                uVar.f29189a.w(false);
                nh.u uVar2 = playerLayerOverlayView.j;
                return Boolean.valueOf((uVar2 != null ? uVar2 : null).j(e3Var));
            case 7:
                tg.f fVar = (tg.f) this.f25676b;
                fVar.f34457h = (LibVLC) obj;
                if (fVar.f34458i == null) {
                    MediaPlayer mediaPlayer = new MediaPlayer(fVar.f34457h);
                    mediaPlayer.setEventListener((MediaPlayer.EventListener) new c5.v(fVar));
                    fVar.f34458i = mediaPlayer;
                }
                return cc.r.f5602a;
            default:
                cg.w wVar = (cg.w) this.f25676b;
                String[] strArr = xa.k.f36809a;
                ah.a.f(12751757901824L, strArr);
                vh.y0.e(wVar.f5919c.get(ah.a.f(12764642803712L, strArr)));
                ((ah.d1.a) obj).getClass();
                return cc.r.f5602a;
        }
    }
}
