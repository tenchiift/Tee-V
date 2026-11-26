package s8;

import android.view.View;
import com.google.android.material.bottomsheet.BottomSheetBehavior;

/* JADX INFO: loaded from: classes.dex */
public final class c implements u0.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32628a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ BottomSheetBehavior f32629b;

    public c(BottomSheetBehavior bottomSheetBehavior, int i10) {
        this.f32629b = bottomSheetBehavior;
        this.f32628a = i10;
    }

    @Override // u0.d
    public final boolean b(View view) {
        this.f32629b.E(this.f32628a);
        return true;
    }
}
