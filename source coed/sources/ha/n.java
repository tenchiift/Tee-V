package ha;

import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.opendevice.open.BaseSettingActivity;
import com.huawei.opendevice.open.SimplePrivacyActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public final class n extends ClickableSpan {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final BaseSettingActivity f23904a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Class<?> f23905b;

    public n(BaseSettingActivity baseSettingActivity) {
        this.f23904a = baseSettingActivity;
    }

    @Override // android.text.style.ClickableSpan
    public final void onClick(View view) {
        String str;
        BaseSettingActivity baseSettingActivity = this.f23904a;
        lw.b("ClickSpan", "onClick");
        if (this.f23905b == null) {
            lw.c("ClickSpan", "onClick activity is null");
            return;
        }
        try {
            Intent intent = new Intent(baseSettingActivity, this.f23905b);
            if (SimplePrivacyActivity.class == this.f23905b) {
                intent.setFlags(268435456);
                if (ay.b(baseSettingActivity)) {
                    intent.addFlags(32768);
                }
            }
            intent.setClipData(aw.ko);
            baseSettingActivity.startActivity(intent);
        } catch (ActivityNotFoundException unused) {
            str = "onClick startActivity ActivityNotFoundException";
            lw.d("ClickSpan", str);
        } catch (Exception unused2) {
            str = "onClick startActivity Exception";
            lw.d("ClickSpan", str);
        }
    }

    @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
    public final void updateDrawState(TextPaint textPaint) {
        super.updateDrawState(textPaint);
        BaseSettingActivity baseSettingActivity = this.f23904a;
        textPaint.setColor(baseSettingActivity.getResources().getColor(R.color.hiad_functional_blue));
        textPaint.setUnderlineText(ah.C(baseSettingActivity));
    }
}
