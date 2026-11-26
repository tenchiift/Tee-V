package ah;

import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.Icon;
import android.os.Build;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutionException;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class l2 implements Runnable {
    public static void a(List list) {
        ShortcutManager shortcutManager;
        Icon iconCreateWithBitmap;
        Bitmap bitmapA;
        if (list.isEmpty() || Build.VERSION.SDK_INT < 25) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
        if (bVarA.l() && (shortcutManager = (ShortcutManager) bVarA.getSystemService(ShortcutManager.class)) != null) {
            ArrayList arrayList = new ArrayList();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ng.e eVar = (ng.e) it.next();
                try {
                    u.a aVarC = u.c(6, eVar);
                    Object obj = aVarC.f1035b;
                    if (obj != null || (obj = aVarC.f1034a) != null) {
                        try {
                            h3.g.a aVar = new h3.g.a(bVarA);
                            aVar.f23766c = obj;
                            aVar.c(128, 128);
                            aVar.f23780r = i3.f.f24195b;
                            aVar.f23773k = Boolean.FALSE;
                            Drawable drawableA = ((h3.h) zc.f.c(gc.g.f23466a, new k2(bVarA, aVar.a(), null))).a();
                            iconCreateWithBitmap = (drawableA == null || (bitmapA = m0.b.a(drawableA)) == null) ? null : Icon.createWithBitmap(bitmapA);
                        } catch (Exception unused) {
                        }
                        if (iconCreateWithBitmap != null) {
                            Intent intent = new Intent(bVarA, (Class<?>) MainActivity.class);
                            String[] strArr = xa.k.f36809a;
                            intent.setAction(a.f(24584392802304L, strArr));
                            intent.putExtra(a.f(24700356919296L, strArr), eVar.f29043a);
                            cc.n nVar = ag.g0.f588c;
                            xa.k.a(24773371363328L);
                            ShortcutInfo shortcutInfoBuild = new ShortcutInfo.Builder(bVarA, eVar.f29043a).setShortLabel(eVar.f29045c).setIcon(iconCreateWithBitmap).setIntent(intent).build();
                            a.f(24824910970880L, strArr);
                            arrayList.add(shortcutInfoBuild);
                            if (arrayList.size() > Math.min(shortcutManager.getMaxShortcutCountPerActivity(), 3)) {
                                break;
                            }
                        } else {
                            continue;
                        }
                    }
                } catch (Exception e10) {
                    if (!(e10 instanceof ExecutionException)) {
                        ag.g0.b(e10, null);
                    }
                }
            }
            cc.n nVar2 = ag.g0.f588c;
            xa.k.a(24872155611136L);
            shortcutManager.setDynamicShortcuts(arrayList);
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        e2.f761a.getClass();
        for (ng.e eVar : i0.l(e2.f765e, null, false, 50)) {
            if (!xc.n.J(eVar.f29045c)) {
                List<String> list = fh.b.f22903a;
                String strA = fh.b.a(eVar.f29049g);
                if (strA != null) {
                    eVar.b("ext", strA);
                }
            }
        }
        try {
            e2.f761a.getClass();
            List listL = i0.l(e2.f765e, (ng.c) ng.b.f29012a.getValue(), false, 62);
            ArrayList arrayList = new ArrayList();
            for (Object obj : listL) {
                if (((ng.e) obj).a("ext") == null) {
                    arrayList.add(obj);
                }
            }
            a(dc.s.s0(arrayList, 10));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
