package androidx.fragment.app;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import androidx.activity.ComponentActivity;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.k;
import androidx.lifecycle.t;
import androidx.lifecycle.w0;
import androidx.lifecycle.x0;
import e.x;
import h0.r;
import h0.s;
import h0.u;
import j1.p;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import t0.i;
import t0.n;

/* JADX INFO: loaded from: classes.dex */
public class FragmentActivity extends ComponentActivity implements h0.a.c, h0.a.d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ int f2711f = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2714c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2715d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j1.g f2712a = new j1.g(new a());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t f2713b = new t(this);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2716e = true;

    public class a extends j1.h<FragmentActivity> implements j0.b, j0.c, r, s, x0, x, g.h, y1.e, j1.r, i {
        public a() {
            super(FragmentActivity.this);
        }

        @Override // j1.r
        public final void a() {
        }

        @Override // t0.i
        public final void addMenuProvider(n nVar) {
            FragmentActivity.this.addMenuProvider(nVar);
        }

        @Override // j0.b
        public final void addOnConfigurationChangedListener(s0.b<Configuration> bVar) {
            FragmentActivity.this.addOnConfigurationChangedListener(bVar);
        }

        @Override // h0.r
        public final void addOnMultiWindowModeChangedListener(s0.b<h0.i> bVar) {
            FragmentActivity.this.addOnMultiWindowModeChangedListener(bVar);
        }

        @Override // h0.s
        public final void addOnPictureInPictureModeChangedListener(s0.b<u> bVar) {
            FragmentActivity.this.addOnPictureInPictureModeChangedListener(bVar);
        }

        @Override // j0.c
        public final void addOnTrimMemoryListener(s0.b<Integer> bVar) {
            FragmentActivity.this.addOnTrimMemoryListener(bVar);
        }

        @Override // g.h
        public final g.d getActivityResultRegistry() {
            return FragmentActivity.this.getActivityResultRegistry();
        }

        @Override // androidx.lifecycle.r
        public final k getLifecycle() {
            return FragmentActivity.this.f2713b;
        }

        @Override // e.x
        public final e.u getOnBackPressedDispatcher() {
            return FragmentActivity.this.getOnBackPressedDispatcher();
        }

        @Override // y1.e
        public final y1.c getSavedStateRegistry() {
            return FragmentActivity.this.getSavedStateRegistry();
        }

        @Override // androidx.lifecycle.x0
        public final w0 getViewModelStore() {
            return FragmentActivity.this.getViewModelStore();
        }

        @Override // k7.c
        public final View n(int i10) {
            return FragmentActivity.this.findViewById(i10);
        }

        @Override // k7.c
        public final boolean q() {
            Window window = FragmentActivity.this.getWindow();
            return (window == null || window.peekDecorView() == null) ? false : true;
        }

        @Override // t0.i
        public final void removeMenuProvider(n nVar) {
            FragmentActivity.this.removeMenuProvider(nVar);
        }

        @Override // j0.b
        public final void removeOnConfigurationChangedListener(s0.b<Configuration> bVar) {
            FragmentActivity.this.removeOnConfigurationChangedListener(bVar);
        }

        @Override // h0.r
        public final void removeOnMultiWindowModeChangedListener(s0.b<h0.i> bVar) {
            FragmentActivity.this.removeOnMultiWindowModeChangedListener(bVar);
        }

        @Override // h0.s
        public final void removeOnPictureInPictureModeChangedListener(s0.b<u> bVar) {
            FragmentActivity.this.removeOnPictureInPictureModeChangedListener(bVar);
        }

        @Override // j0.c
        public final void removeOnTrimMemoryListener(s0.b<Integer> bVar) {
            FragmentActivity.this.removeOnTrimMemoryListener(bVar);
        }

        @Override // j1.h
        public final void s(PrintWriter printWriter, String[] strArr) {
            FragmentActivity.this.dump("  ", null, printWriter, strArr);
        }

        @Override // j1.h
        public final FragmentActivity t() {
            return FragmentActivity.this;
        }

        @Override // j1.h
        public final LayoutInflater u() {
            FragmentActivity fragmentActivity = FragmentActivity.this;
            return fragmentActivity.getLayoutInflater().cloneInContext(fragmentActivity);
        }

        @Override // j1.h
        public final void v() {
            FragmentActivity.this.invalidateMenu();
        }
    }

    public FragmentActivity() {
        getSavedStateRegistry().c("android:support:lifecycle", new y1.c.b() { // from class: j1.c
            @Override // y1.c.b
            public final Bundle a() {
                FragmentActivity fragmentActivity;
                int i10 = FragmentActivity.f2711f;
                do {
                    fragmentActivity = this.f25455a;
                } while (FragmentActivity.h(fragmentActivity.g()));
                fragmentActivity.f2713b.f(androidx.lifecycle.k.a.ON_STOP);
                return new Bundle();
            }
        });
        addOnConfigurationChangedListener(new s0.b() { // from class: j1.d
            @Override // s0.b
            public final void accept(Object obj) {
                this.f25456a.f2712a.a();
            }
        });
        addOnNewIntentListener(new s0.b() { // from class: j1.e
            @Override // s0.b
            public final void accept(Object obj) {
                this.f25457a.f2712a.a();
            }
        });
        addOnContextAvailableListener(new f.b() { // from class: j1.f
            @Override // f.b
            public final void a(ComponentActivity componentActivity) {
                FragmentActivity.a aVar = this.f25458a.f2712a.f25459a;
                aVar.f25463d.b(aVar, aVar, null);
            }
        });
    }

    public static boolean h(FragmentManager fragmentManager) {
        boolean zH = false;
        for (c cVar : fragmentManager.f2724c.f()) {
            if (cVar != null) {
                j1.h<?> hVar = cVar.u;
                if ((hVar == null ? null : hVar.t()) != null) {
                    zH |= h(cVar.i());
                }
                j1.t tVar = cVar.P;
                k.b bVar = k.b.f2958c;
                k.b bVar2 = k.b.f2959d;
                if (tVar != null) {
                    tVar.b();
                    if (tVar.f25487d.f2990d.a(bVar2)) {
                        t tVar2 = cVar.P.f25487d;
                        tVar2.e("setCurrentState");
                        tVar2.g(bVar);
                        zH = true;
                    }
                }
                if (cVar.O.f2990d.a(bVar2)) {
                    t tVar3 = cVar.O;
                    tVar3.e("setCurrentState");
                    tVar3.g(bVar);
                    zH = true;
                }
            }
        }
        return zH;
    }

    @Override // android.app.Activity
    public final void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.dump(str, fileDescriptor, printWriter, strArr);
        if (shouldDumpInternalState(strArr)) {
            printWriter.print(str);
            printWriter.print("Local FragmentActivity ");
            printWriter.print(Integer.toHexString(System.identityHashCode(this)));
            printWriter.println(" State:");
            String str2 = str + "  ";
            printWriter.print(str2);
            printWriter.print("mCreated=");
            printWriter.print(this.f2714c);
            printWriter.print(" mResumed=");
            printWriter.print(this.f2715d);
            printWriter.print(" mStopped=");
            printWriter.print(this.f2716e);
            if (getApplication() != null) {
                new n1.a(this, getViewModelStore()).s(str2, printWriter);
            }
            this.f2712a.f25459a.f25463d.w(str, fileDescriptor, printWriter, strArr);
        }
    }

    public final p g() {
        return this.f2712a.f25459a.f25463d;
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        this.f2712a.a();
        super.onActivityResult(i10, i11, intent);
    }

    @Override // androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f2713b.f(k.a.ON_CREATE);
        p pVar = this.f2712a.f25459a.f25463d;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(1);
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        View viewOnCreateView = this.f2712a.f25459a.f25463d.f2727f.onCreateView(view, str, context, attributeSet);
        return viewOnCreateView == null ? super.onCreateView(view, str, context, attributeSet) : viewOnCreateView;
    }

    @Override // android.app.Activity, android.view.LayoutInflater.Factory
    public final View onCreateView(String str, Context context, AttributeSet attributeSet) {
        View viewOnCreateView = this.f2712a.f25459a.f25463d.f2727f.onCreateView(null, str, context, attributeSet);
        return viewOnCreateView == null ? super.onCreateView(str, context, attributeSet) : viewOnCreateView;
    }

    @Override // android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.f2712a.f25459a.f25463d.l();
        this.f2713b.f(k.a.ON_DESTROY);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity, android.view.Window.Callback
    public boolean onMenuItemSelected(int i10, MenuItem menuItem) {
        if (super.onMenuItemSelected(i10, menuItem)) {
            return true;
        }
        if (i10 == 6) {
            return this.f2712a.f25459a.f25463d.j();
        }
        return false;
    }

    @Override // android.app.Activity
    public void onPause() {
        super.onPause();
        this.f2715d = false;
        this.f2712a.f25459a.f25463d.u(5);
        this.f2713b.f(k.a.ON_PAUSE);
    }

    @Override // android.app.Activity
    public void onPostResume() {
        super.onPostResume();
        this.f2713b.f(k.a.ON_RESUME);
        p pVar = this.f2712a.f25459a.f25463d;
        pVar.G = false;
        pVar.H = false;
        pVar.N.f25479i = false;
        pVar.u(7);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public final void onRequestPermissionsResult(int i10, String[] strArr, int[] iArr) {
        this.f2712a.a();
        super.onRequestPermissionsResult(i10, strArr, iArr);
    }

    @Override // android.app.Activity
    public void onResume() {
        j1.g gVar = this.f2712a;
        gVar.a();
        super.onResume();
        this.f2715d = true;
        gVar.f25459a.f25463d.A(true);
    }

    @Override // android.app.Activity
    public void onStart() {
        j1.g gVar = this.f2712a;
        gVar.a();
        a aVar = gVar.f25459a;
        super.onStart();
        this.f2716e = false;
        if (!this.f2714c) {
            this.f2714c = true;
            p pVar = aVar.f25463d;
            pVar.G = false;
            pVar.H = false;
            pVar.N.f25479i = false;
            pVar.u(4);
        }
        aVar.f25463d.A(true);
        this.f2713b.f(k.a.ON_START);
        p pVar2 = aVar.f25463d;
        pVar2.G = false;
        pVar2.H = false;
        pVar2.N.f25479i = false;
        pVar2.u(5);
    }

    @Override // android.app.Activity
    public final void onStateNotSaved() {
        this.f2712a.a();
    }

    @Override // android.app.Activity
    public void onStop() {
        super.onStop();
        this.f2716e = true;
        while (h(g())) {
        }
        p pVar = this.f2712a.f25459a.f25463d;
        pVar.H = true;
        pVar.N.f25479i = true;
        pVar.u(4);
        this.f2713b.f(k.a.ON_STOP);
    }
}
