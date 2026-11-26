package u8;

import android.content.Context;
import android.graphics.PointF;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.o;
import com.google.android.material.carousel.CarouselLayoutManager;

/* JADX INFO: loaded from: classes.dex */
public final class c extends o {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ CarouselLayoutManager f34712q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(CarouselLayoutManager carouselLayoutManager, Context context) {
        super(context);
        this.f34712q = carouselLayoutManager;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y
    public final PointF a(int i10) {
        return this.f34712q.a(i10);
    }

    @Override // androidx.recyclerview.widget.o
    public final int h(int i10, View view) {
        CarouselLayoutManager carouselLayoutManager = this.f34712q;
        if (carouselLayoutManager.u == null || !carouselLayoutManager.c1()) {
            return 0;
        }
        int iL = RecyclerView.o.L(view);
        return (int) (carouselLayoutManager.f11523p - carouselLayoutManager.Z0(iL, carouselLayoutManager.Y0(iL)));
    }

    @Override // androidx.recyclerview.widget.o
    public final int i(int i10, View view) {
        CarouselLayoutManager carouselLayoutManager = this.f34712q;
        if (carouselLayoutManager.u == null || carouselLayoutManager.c1()) {
            return 0;
        }
        int iL = RecyclerView.o.L(view);
        return (int) (carouselLayoutManager.f11523p - carouselLayoutManager.Z0(iL, carouselLayoutManager.Y0(iL)));
    }
}
