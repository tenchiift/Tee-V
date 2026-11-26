package ha;

import android.R;
import android.util.TypedValue;
import android.view.View;
import android.widget.Toolbar;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.opendevice.open.BaseSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ View f23864a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Toolbar f23865b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ BaseSettingActivity f23866c;

    public a(BaseSettingActivity baseSettingActivity, View view, Toolbar toolbar) {
        this.f23866c = baseSettingActivity;
        this.f23864a = view;
        this.f23865b = toolbar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        BaseSettingActivity baseSettingActivity = this.f23866c;
        try {
            TypedValue typedValue = new TypedValue();
            int iMax = Math.max(this.f23864a.getHeight(), baseSettingActivity.getTheme().resolveAttribute(R.attr.actionBarSize, typedValue, true) ? TypedValue.complexToDimensionPixelSize(typedValue.data, baseSettingActivity.getResources().getDisplayMetrics()) : 0);
            if (iMax > 0) {
                this.f23865b.setMinimumHeight(iMax);
            }
        } catch (Throwable unused) {
            lw.c("BaseSettingActivity", "set toolBar min height error.");
        }
    }
}
