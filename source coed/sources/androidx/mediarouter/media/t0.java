package androidx.mediarouter.media;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.Handler;
import j$.util.Collection;
import j$.util.stream.Collectors;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.videolan.libvlc.interfaces.IMediaList;

/* JADX INFO: loaded from: classes.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f3514a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w.d f3515b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PackageManager f3517d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f3519f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList<q0> f3518e = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f3520g = new a();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b f3521h = new b();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Handler f3516c = new Handler();

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public final void onReceive(Context context, Intent intent) {
            t0.this.a();
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            t0.this.a();
        }
    }

    public t0(Context context, w.d dVar) {
        this.f3514a = context;
        this.f3515b = dVar;
        this.f3517d = context.getPackageManager();
    }

    public final void a() {
        w.d dVar;
        ArrayList<q0> arrayList;
        int i10;
        if (this.f3519f) {
            List arrayList2 = new ArrayList();
            int i11 = Build.VERSION.SDK_INT;
            PackageManager packageManager = this.f3517d;
            if (i11 >= 30) {
                arrayList2 = (List) Collection.EL.stream(packageManager.queryIntentServices(new Intent("android.media.MediaRoute2ProviderService"), 0)).map(new s0()).collect(Collectors.toList());
            }
            Iterator<ResolveInfo> it = packageManager.queryIntentServices(new Intent("android.media.MediaRouteProviderService"), 0).iterator();
            int i12 = 0;
            while (true) {
                boolean zHasNext = it.hasNext();
                dVar = this.f3515b;
                boolean z10 = true;
                arrayList = this.f3518e;
                if (!zHasNext) {
                    break;
                }
                ServiceInfo serviceInfo = it.next().serviceInfo;
                if (serviceInfo != null) {
                    w.d dVar2 = w.f3556d;
                    if ((dVar2 == null ? false : dVar2.f3564b) && arrayList2 != null && !arrayList2.isEmpty()) {
                        Iterator it2 = arrayList2.iterator();
                        while (true) {
                            if (it2.hasNext()) {
                                ServiceInfo serviceInfo2 = (ServiceInfo) it2.next();
                                if (!serviceInfo.packageName.equals(serviceInfo2.packageName) || !serviceInfo.name.equals(serviceInfo2.name)) {
                                }
                            }
                        }
                    }
                    String str = serviceInfo.packageName;
                    String str2 = serviceInfo.name;
                    int size = arrayList.size();
                    int i13 = 0;
                    while (true) {
                        if (i13 >= size) {
                            i13 = -1;
                            break;
                        }
                        ComponentName componentName = arrayList.get(i13).f3471i;
                        if (componentName.getPackageName().equals(str) && componentName.getClassName().equals(str2)) {
                            break;
                        } else {
                            i13++;
                        }
                    }
                    if (i13 < 0) {
                        q0 q0Var = new q0(this.f3514a, new ComponentName(serviceInfo.packageName, serviceInfo.name));
                        q0Var.f3477p = new r0(this, q0Var);
                        if (!q0Var.f3473l) {
                            if (q0.f3470q) {
                                q0Var.toString();
                            }
                            q0Var.f3473l = true;
                            q0Var.n();
                        }
                        i10 = i12 + 1;
                        arrayList.add(i12, q0Var);
                        dVar.a(q0Var);
                    } else if (i13 >= i12) {
                        q0 q0Var2 = arrayList.get(i13);
                        if (!q0Var2.f3473l) {
                            if (q0.f3470q) {
                                q0Var2.toString();
                            }
                            q0Var2.f3473l = true;
                            q0Var2.n();
                        }
                        if (q0Var2.f3475n == null) {
                            if (!q0Var2.f3473l || (q0Var2.f3444e == null && q0Var2.f3472k.isEmpty())) {
                                z10 = false;
                            }
                            if (z10) {
                                q0Var2.m();
                                q0Var2.j();
                            }
                        }
                        i10 = i12 + 1;
                        Collections.swap(arrayList, i13, i12);
                    }
                    i12 = i10;
                }
            }
            if (i12 < arrayList.size()) {
                for (int size2 = arrayList.size() - 1; size2 >= i12; size2--) {
                    q0 q0Var3 = arrayList.get(size2);
                    w.f fVarD = dVar.d(q0Var3);
                    if (fVarD != null) {
                        q0Var3.getClass();
                        w.b();
                        q0Var3.f3443d = null;
                        q0Var3.i(null);
                        dVar.l(fVarD, null);
                        if (w.f3555c) {
                            fVarD.toString();
                        }
                        dVar.f3572k.b(IMediaList.Event.ItemDeleted, fVarD);
                        dVar.f3569g.remove(fVarD);
                    }
                    arrayList.remove(q0Var3);
                    q0Var3.f3477p = null;
                    if (q0Var3.f3473l) {
                        if (q0.f3470q) {
                            q0Var3.toString();
                        }
                        q0Var3.f3473l = false;
                        q0Var3.n();
                    }
                }
            }
        }
    }
}
