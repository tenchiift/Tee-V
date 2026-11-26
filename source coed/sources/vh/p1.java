package vh;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import java.util.ArrayList;
import java.util.List;
import jg.x1;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class p1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.x f35971a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ List f35972b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ PackageManager f35973c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ArrayList f35974d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Activity f35975e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ pc.a f35976f;

    public p1(sh.x xVar, List list, PackageManager packageManager, ArrayList arrayList, Activity activity, pc.a aVar) {
        this.f35971a = xVar;
        this.f35972b = list;
        this.f35973c = packageManager;
        this.f35974d = arrayList;
        this.f35975e = activity;
        this.f35976f = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ArrayList arrayList = this.f35974d;
        PackageManager packageManager = this.f35973c;
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ext_app_on_home), new o1(this.f35976f), 4);
            this.f35971a.b();
            for (ApplicationInfo applicationInfo : this.f35972b) {
                String str = applicationInfo.packageName;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                if (!kotlin.jvm.internal.l.a(str, studio.scillarium.ottnavigator.b.a.a().getPackageName())) {
                    Intent launchIntentForPackage = packageManager.getLaunchIntentForPackage(applicationInfo.packageName);
                    Intent leanbackLaunchIntentForPackage = packageManager.getLeanbackLaunchIntentForPackage(applicationInfo.packageName);
                    if (launchIntentForPackage != null || leanbackLaunchIntentForPackage != null) {
                        cc.n nVar = ag.g0.f588c;
                        sh.h.d(hVar, applicationInfo.loadLabel(packageManager).toString(), null, new n1(str, arrayList), false, false, null, null, null, null, null, Boolean.valueOf(arrayList.contains(str)), false, null, null, false, new x1(arrayList, str, 1), 64506);
                    }
                }
            }
            hVar.g(this.f35975e);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
