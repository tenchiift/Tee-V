package t0;

import android.os.Build;
import android.view.ScrollFeedbackProvider;
import androidx.core.widget.NestedScrollView;

/* JADX INFO: loaded from: classes.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f34018a;

    public static class a implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ScrollFeedbackProvider f34019a;

        public a(NestedScrollView nestedScrollView) {
            this.f34019a = ScrollFeedbackProvider.createProvider(nestedScrollView);
        }

        @Override // t0.y.c
        public final void onScrollLimit(int i10, int i11, int i12, boolean z10) {
            this.f34019a.onScrollLimit(i10, i11, i12, z10);
        }

        @Override // t0.y.c
        public final void onScrollProgress(int i10, int i11, int i12, int i13) {
            this.f34019a.onScrollProgress(i10, i11, i12, i13);
        }
    }

    public static class b implements c {
        @Override // t0.y.c
        public final void onScrollLimit(int i10, int i11, int i12, boolean z10) {
        }

        @Override // t0.y.c
        public final void onScrollProgress(int i10, int i11, int i12, int i13) {
        }
    }

    public interface c {
        void onScrollLimit(int i10, int i11, int i12, boolean z10);

        void onScrollProgress(int i10, int i11, int i12, int i13);
    }

    public y(NestedScrollView nestedScrollView) {
        if (Build.VERSION.SDK_INT >= 35) {
            this.f34018a = new a(nestedScrollView);
        } else {
            this.f34018a = new b();
        }
    }
}
