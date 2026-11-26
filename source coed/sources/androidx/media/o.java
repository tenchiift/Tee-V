package androidx.media;

import android.media.VolumeProvider;
import androidx.mediarouter.media.a0;
import androidx.mediarouter.media.w;
import androidx.mediarouter.media.y;
import androidx.mediarouter.media.z;

/* JADX INFO: loaded from: classes.dex */
public final class o extends VolumeProvider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f3094a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(p pVar, int i10, int i11, int i12) {
        super(i10, i11, i12);
        this.f3094a = pVar;
    }

    @Override // android.media.VolumeProvider
    public final void onAdjustVolume(int i10) {
        a0 a0Var = (a0) this.f3094a;
        w.d.this.f3572k.post(new z(a0Var, i10));
    }

    @Override // android.media.VolumeProvider
    public final void onSetVolumeTo(int i10) {
        a0 a0Var = (a0) this.f3094a;
        w.d.this.f3572k.post(new y(a0Var, i10));
    }
}
