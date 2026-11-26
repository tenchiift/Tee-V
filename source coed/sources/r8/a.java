package r8;

import com.google.android.material.bottomappbar.BottomAppBar;
import com.google.android.material.floatingactionbutton.FloatingActionButton;

/* JADX INFO: loaded from: classes.dex */
public final class a extends FloatingActionButton.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32116a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ BottomAppBar f32117b;

    /* JADX INFO: renamed from: r8.a$a, reason: collision with other inner class name */
    public class C0331a extends FloatingActionButton.a {
        @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.a
        public final void b() {
            int i10 = BottomAppBar.f11409i0;
        }
    }

    public a(BottomAppBar bottomAppBar, int i10) {
        this.f32117b = bottomAppBar;
        this.f32116a = i10;
    }

    @Override // com.google.android.material.floatingactionbutton.FloatingActionButton.a
    public final void a(FloatingActionButton floatingActionButton) {
        int i10 = BottomAppBar.f11409i0;
        floatingActionButton.setTranslationX(this.f32117b.B(this.f32116a));
        floatingActionButton.j(new C0331a(), true);
    }
}
