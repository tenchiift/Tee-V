package n7;

import android.os.Looper;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import com.google.android.gms.internal.cast.i0;
import ha.w;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public final class g extends TimerTask {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k7.d f28921a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ExpandedControllerActivity f28922b;

    public g(ExpandedControllerActivity expandedControllerActivity, k7.d dVar) {
        this.f28922b = expandedControllerActivity;
        this.f28921a = dVar;
    }

    @Override // java.util.TimerTask, java.lang.Runnable
    public final void run() {
        new i0(Looper.getMainLooper()).post(new w(this, 1));
    }
}
