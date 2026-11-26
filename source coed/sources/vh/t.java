package vh;

import ah.e2;
import ah.r2;
import ah.z4;
import android.app.Activity;
import android.net.Uri;
import android.os.Build;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import kg.g3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class t {

    public static final class a implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ File f35999a;

        public a(File file) {
            this.f35999a = file;
        }

        @Override // pc.a
        public final Object invoke() {
            g3.a.c(g3.f26686i, g3.f26667e1, this.f35999a.getPath());
            e2 e2Var = e2.f761a;
            ah.s sVar = new ah.s(0);
            e2Var.getClass();
            e2.e(500, sVar);
            return cc.r.f5602a;
        }
    }

    public static final class b implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ kg.k f36000a;

        public b(kg.k kVar) {
            this.f36000a = kVar;
        }

        @Override // pc.a
        public final Object invoke() {
            pc.a<cc.r> aVar = this.f36000a.j;
            if (aVar != null) {
                aVar.invoke();
            }
            return cc.r.f5602a;
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f36001a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ArrayList f36002b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ kg.k f36003c;

        public c(WeakReference weakReference, ArrayList arrayList, kg.k kVar) {
            this.f36001a = weakReference;
            this.f36002b = arrayList;
            this.f36003c = kVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity;
            ArrayList arrayList = this.f36002b;
            try {
                WeakReference weakReference = this.f36001a;
                if (weakReference != null && ((activity = (Activity) weakReference.get()) == null || activity.isFinishing())) {
                    return;
                }
                boolean zIsEmpty = arrayList.isEmpty();
                kg.k kVar = this.f36003c;
                if (zIsEmpty) {
                    boolean z10 = m1.f35931a;
                    Activity activity2 = kVar.f26826a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
                    return;
                }
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ch_icons_dir), new b(kVar), 4);
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    File file = (File) arrayList.get(i10);
                    sh.h.d(hVar, file.getName(), file.getPath(), null, false, false, null, null, null, null, null, null, false, null, null, false, new a(file), 65532);
                }
                hVar.g(kVar.f26826a);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ kg.k f36004a;

        public d(kg.k kVar) {
            this.f36004a = kVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                t.b(this.f36004a);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static void a(kg.k kVar) {
        Activity activity = kVar.f26826a;
        if (Build.VERSION.SDK_INT < 29) {
            String[] strArr = {"android.permission.READ_EXTERNAL_STORAGE"};
            if (j0.a.a(activity, strArr[0]) != 0) {
                boolean z10 = m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                a3.c.e(R.string.error_require_file_permission_grant_and_try_again, activity, null);
                h0.a.f(activity, strArr, 1001);
                return;
            }
        }
        e2.f(e2.f761a, new z4(5, new sh.x(kVar.f26826a), kVar));
    }

    public static void b(kg.k kVar) {
        String strY = g3.f26667e1.y(true);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ch_icons_dir), new kg.c1(kVar, 1), 4);
        Activity activity = kVar.f26826a;
        if (strY == null || strY.length() == 0 || strY.equals("app-scoped")) {
            strY = "App Storage";
        } else {
            int iOrdinal = y.c(strY).ordinal();
            if (iOrdinal != 0) {
                if (iOrdinal != 1) {
                    if (iOrdinal != 2) {
                        throw new cc.h();
                    }
                    strY = "App Storage";
                } else {
                    try {
                        Uri uri = Uri.parse(strY);
                        String strB = c1.a.a(activity, uri).b();
                        if (strB == null) {
                            strB = y.a(uri);
                        }
                        strY = strB;
                    } catch (Exception unused) {
                        strY = y.a(Uri.parse(strY));
                    }
                }
            }
        }
        sh.h.h(hVar, strY, null, 2);
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.app_internal_storage), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3.f26667e1.y(true), "app-scoped")), false, null, null, false, new kg.s(kVar, 2), 64510);
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 29) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.load_from_downloads_folder), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new r2(kVar, 18), 65534);
        }
        if (i10 < 30) {
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_dirs_on_device), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new kg.u(kVar, 1), 65534);
        }
        hVar.g(kVar.f26826a);
    }
}
