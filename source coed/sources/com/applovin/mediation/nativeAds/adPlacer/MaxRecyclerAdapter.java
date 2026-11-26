package com.applovin.mediation.nativeAds.adPlacer;

import android.app.Activity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import com.TryRoom;
import com.applovin.impl.g5;
import com.applovin.mediation.MaxAd;
import com.applovin.sdk.AppLovinSdkUtils;
import com.applovin.sdk.R;
import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public class MaxRecyclerAdapter extends RecyclerView.f<RecyclerView.d0> implements MaxAdPlacer.Listener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final MaxAdPlacer f9315a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final RecyclerView.f f9316b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final b f9317c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private RecyclerView f9318d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private g5 f9319e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private MaxAdPlacer.Listener f9320f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f9321g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private AdPositionBehavior f9322h;

    public enum AdPositionBehavior {
        DYNAMIC_EXCEPT_ON_APPEND,
        DYNAMIC,
        FIXED
    }

    public static class MaxAdRecyclerViewHolder extends RecyclerView.d0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final ViewGroup f9324a;

        public MaxAdRecyclerViewHolder(View view) {
            super(view);
            this.f9324a = (ViewGroup) view.findViewById(R.id.applovin_native_ad_view_container);
        }

        public ViewGroup getContainerView() {
            return this.f9324a;
        }
    }

    public class a implements g5.a {
        public a() {
        }

        @Override // com.applovin.impl.g5.a
        public void a(int i10, int i11) {
            MaxRecyclerAdapter.this.f9315a.updateFillablePositions(i10, Math.min(MaxRecyclerAdapter.this.f9321g + i11, MaxRecyclerAdapter.this.getItemCount() - 1));
        }
    }

    public class b extends RecyclerView.h {
        private b() {
        }

        public /* synthetic */ b(MaxRecyclerAdapter maxRecyclerAdapter, a aVar) {
            this();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public void onChanged() {
            MaxRecyclerAdapter.this.notifyDataSetChanged();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public void onItemRangeChanged(int i10, int i11) {
            int adjustedPosition = MaxRecyclerAdapter.this.f9315a.getAdjustedPosition(i10);
            MaxRecyclerAdapter.this.notifyItemRangeChanged(adjustedPosition, (MaxRecyclerAdapter.this.f9315a.getAdjustedPosition((i10 + i11) - 1) - adjustedPosition) + 1);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public void onItemRangeInserted(int i10, int i11) {
            boolean z10 = i10 + i11 >= MaxRecyclerAdapter.this.f9316b.getItemCount();
            if (MaxRecyclerAdapter.this.f9322h == AdPositionBehavior.FIXED || (MaxRecyclerAdapter.this.f9322h == AdPositionBehavior.DYNAMIC_EXCEPT_ON_APPEND && z10)) {
                MaxRecyclerAdapter.this.notifyDataSetChanged();
                return;
            }
            int adjustedPosition = MaxRecyclerAdapter.this.f9315a.getAdjustedPosition(i10);
            for (int i12 = 0; i12 < i11; i12++) {
                MaxRecyclerAdapter.this.f9315a.insertItem(adjustedPosition);
            }
            MaxRecyclerAdapter.this.notifyItemRangeInserted(adjustedPosition, i11);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public void onItemRangeMoved(int i10, int i11, int i12) {
            MaxRecyclerAdapter.this.notifyDataSetChanged();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.h
        public void onItemRangeRemoved(int i10, int i11) {
            int itemCount = MaxRecyclerAdapter.this.f9316b.getItemCount();
            boolean z10 = i10 + i11 >= itemCount;
            if (MaxRecyclerAdapter.this.f9322h == AdPositionBehavior.FIXED || (MaxRecyclerAdapter.this.f9322h == AdPositionBehavior.DYNAMIC_EXCEPT_ON_APPEND && z10)) {
                MaxRecyclerAdapter.this.notifyDataSetChanged();
                return;
            }
            int adjustedPosition = MaxRecyclerAdapter.this.f9315a.getAdjustedPosition(i10);
            int adjustedCount = MaxRecyclerAdapter.this.f9315a.getAdjustedCount(itemCount + i11);
            for (int i12 = 0; i12 < i11; i12++) {
                MaxRecyclerAdapter.this.f9315a.removeItem(adjustedPosition);
            }
            int adjustedCount2 = MaxRecyclerAdapter.this.f9315a.getAdjustedCount(itemCount);
            int size = adjustedCount - adjustedCount2;
            Collection<Integer> collectionClearTrailingAds = MaxRecyclerAdapter.this.f9315a.clearTrailingAds(adjustedCount2 - 1);
            if (!collectionClearTrailingAds.isEmpty()) {
                size += collectionClearTrailingAds.size();
            }
            MaxRecyclerAdapter.this.notifyItemRangeRemoved(adjustedPosition - (size - i11), size);
        }
    }

    public MaxRecyclerAdapter(MaxAdPlacerSettings maxAdPlacerSettings, RecyclerView.f fVar, Activity activity) {
        b bVar = new b(this, null);
        this.f9317c = bVar;
        this.f9321g = 8;
        this.f9322h = AdPositionBehavior.DYNAMIC_EXCEPT_ON_APPEND;
        MaxAdPlacer maxAdPlacer = new MaxAdPlacer(maxAdPlacerSettings, activity);
        this.f9315a = maxAdPlacer;
        maxAdPlacer.setListener(this);
        super.setHasStableIds(fVar.hasStableIds());
        this.f9316b = fVar;
        fVar.registerAdapterDataObserver(bVar);
    }

    public void destroy() {
        try {
            this.f9316b.unregisterAdapterDataObserver(this.f9317c);
        } catch (Exception unused) {
        }
        this.f9315a.destroy();
        g5 g5Var = this.f9319e;
        if (g5Var != null) {
            g5Var.a();
        }
    }

    public MaxAdPlacer getAdPlacer() {
        return this.f9315a;
    }

    public int getAdjustedPosition(int i10) {
        return this.f9315a.getAdjustedPosition(i10);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public int getItemCount() {
        return this.f9315a.getAdjustedCount(this.f9316b.getItemCount());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public long getItemId(int i10) {
        if (this.f9316b.hasStableIds()) {
            return this.f9315a.isFilledPosition(i10) ? this.f9315a.getAdItemId(i10) : this.f9316b.getItemId(this.f9315a.getOriginalPosition(i10));
        }
        return -1L;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public int getItemViewType(int i10) {
        if (this.f9315a.isAdPosition(i10)) {
            return -42;
        }
        return this.f9316b.getItemViewType(this.f9315a.getOriginalPosition(i10));
    }

    public int getOriginalPosition(int i10) {
        return this.f9315a.getOriginalPosition(i10);
    }

    public void loadAds() {
        MaxAdPlacer maxAdPlacer = this.f9315a;
        TryRoom.DianePie();
    }

    @Override // com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer.Listener
    public void onAdClicked(MaxAd maxAd) {
        if (this.f9320f != null) {
        }
    }

    @Override // com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer.Listener
    public void onAdLoaded(int i10) {
        notifyItemChanged(i10);
        if (this.f9320f != null) {
        }
    }

    @Override // com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer.Listener
    public void onAdRemoved(int i10) {
        MaxAdPlacer.Listener listener = this.f9320f;
        if (listener != null) {
            listener.onAdRemoved(i10);
        }
    }

    @Override // com.applovin.mediation.nativeAds.adPlacer.MaxAdPlacer.Listener
    public void onAdRevenuePaid(MaxAd maxAd) {
        if (this.f9320f != null) {
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onAttachedToRecyclerView(RecyclerView recyclerView) {
        super.onAttachedToRecyclerView(recyclerView);
        this.f9318d = recyclerView;
        g5 g5Var = new g5(recyclerView);
        this.f9319e = g5Var;
        g5Var.a(new a());
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
        this.f9319e.a(d0Var.itemView, i10);
        if (!this.f9315a.isAdPosition(i10)) {
            this.f9316b.onBindViewHolder(d0Var, this.f9315a.getOriginalPosition(i10));
            return;
        }
        AppLovinSdkUtils.Size adSize = this.f9315a.getAdSize(i10);
        ViewGroup containerView = ((MaxAdRecyclerViewHolder) d0Var).getContainerView();
        ViewGroup.LayoutParams layoutParams = containerView.getLayoutParams();
        if (adSize == AppLovinSdkUtils.Size.ZERO) {
            layoutParams.width = -2;
            layoutParams.height = -2;
            containerView.setLayoutParams(layoutParams);
        } else {
            layoutParams.width = adSize.getWidth() < 0 ? adSize.getWidth() : AppLovinSdkUtils.dpToPx(containerView.getContext(), adSize.getWidth());
            layoutParams.height = adSize.getHeight() < 0 ? adSize.getHeight() : AppLovinSdkUtils.dpToPx(containerView.getContext(), adSize.getHeight());
            containerView.setLayoutParams(layoutParams);
            MaxAdPlacer maxAdPlacer = this.f9315a;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
        if (i10 != -42) {
            return this.f9316b.onCreateViewHolder(viewGroup, i10);
        }
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.max_native_ad_recycler_view_item, viewGroup, false);
        ViewGroup.LayoutParams layoutParams = viewInflate.getLayoutParams();
        RecyclerView.o layoutManager = this.f9318d.getLayoutManager();
        if (layoutManager == null || !layoutManager.e()) {
            layoutParams.width = -1;
            layoutParams.height = -2;
        } else {
            layoutParams.width = -2;
            layoutParams.height = -1;
        }
        viewInflate.setLayoutParams(layoutParams);
        return new MaxAdRecyclerViewHolder(viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onDetachedFromRecyclerView(RecyclerView recyclerView) {
        super.onDetachedFromRecyclerView(recyclerView);
        this.f9318d = null;
        g5 g5Var = this.f9319e;
        if (g5Var != null) {
            g5Var.a();
            this.f9319e = null;
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public boolean onFailedToRecycleView(RecyclerView.d0 d0Var) {
        return d0Var instanceof MaxAdRecyclerViewHolder ? super.onFailedToRecycleView(d0Var) : this.f9316b.onFailedToRecycleView(d0Var);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onViewAttachedToWindow(RecyclerView.d0 d0Var) {
        if (d0Var instanceof MaxAdRecyclerViewHolder) {
            super.onViewAttachedToWindow(d0Var);
        } else {
            this.f9316b.onViewAttachedToWindow(d0Var);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onViewDetachedFromWindow(RecyclerView.d0 d0Var) {
        if (d0Var instanceof MaxAdRecyclerViewHolder) {
            super.onViewDetachedFromWindow(d0Var);
        } else {
            this.f9316b.onViewDetachedFromWindow(d0Var);
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void onViewRecycled(RecyclerView.d0 d0Var) {
        g5 g5Var = this.f9319e;
        if (g5Var != null) {
            g5Var.b(d0Var.itemView);
        }
        if (!(d0Var instanceof MaxAdRecyclerViewHolder)) {
            this.f9316b.onViewRecycled(d0Var);
            return;
        }
        if (this.f9315a.isFilledPosition(d0Var.getBindingAdapterPosition())) {
            ((MaxAdRecyclerViewHolder) d0Var).getContainerView().removeAllViews();
        }
        super.onViewRecycled(d0Var);
    }

    public void setAdPositionBehavior(AdPositionBehavior adPositionBehavior) {
        this.f9322h = adPositionBehavior;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public void setHasStableIds(boolean z10) {
        super.setHasStableIds(z10);
        this.f9316b.unregisterAdapterDataObserver(this.f9317c);
        this.f9316b.setHasStableIds(z10);
        this.f9316b.registerAdapterDataObserver(this.f9317c);
    }

    public void setListener(MaxAdPlacer.Listener listener) {
        this.f9320f = listener;
    }

    public void setLookAhead(int i10) {
        this.f9321g = i10;
    }
}
