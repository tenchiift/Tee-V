package ha;

import android.R;
import android.util.TypedValue;
import android.view.View;
import android.widget.Toolbar;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.opendevice.open.BaseWebActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ View f23867a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Toolbar f23868b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ BaseWebActivity f23869c;

    public b(BaseWebActivity baseWebActivity, View view, Toolbar toolbar) {
        this.f23869c = baseWebActivity;
        this.f23867a = view;
        this.f23868b = toolbar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        BaseWebActivity baseWebActivity = this.f23869c;
        try {
            TypedValue typedValue = new TypedValue();
            int iMax = Math.max(this.f23867a.getHeight(), baseWebActivity.getTheme().resolveAttribute(R.attr.actionBarSize, typedValue, true) ? TypedValue.complexToDimensionPixelSize(typedValue.data, baseWebActivity.getResources().getDisplayMetrics()) : 0);
            if (iMax > 0) {
                this.f23868b.setMinimumHeight(iMax);
            }
        } catch (Throwable unused) {
            lw.c("BaseWebActivity", "set toolBar min height error.");
        }
    }
}
