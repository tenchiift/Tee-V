package lh;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Intent;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27940a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27941b;

    public /* synthetic */ j(Object obj, int i10) {
        this.f27940a = i10;
        this.f27941b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f27940a;
        Object obj3 = this.f27941b;
        switch (i10) {
            case 0:
                vh.p.a aVar = (vh.p.a) obj3;
                Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(113838108180480L, strArr);
                ah.a.f(113855288049664L, strArr);
                Intent intent = new Intent(aVar.f35966d);
                String str = aVar.f35968f;
                if (str != null) {
                    intent.setComponent(ComponentName.unflattenFromString(str));
                }
                String str2 = aVar.f35967e;
                if (str2 != null) {
                    intent.addCategory(str2);
                }
                try {
                    activity.startActivity(intent);
                } catch (Exception e10) {
                    boolean z10 = m1.f35931a;
                    String message = e10.getMessage();
                    if (message == null) {
                        message = aw.f3do;
                    }
                    m1.B(activity, message, null);
                }
                break;
            default:
                int iIntValue = ((Integer) obj).intValue();
                ((TextView) obj3).setText((iIntValue + 1) + " / " + ((Integer) obj2).intValue());
                break;
        }
        return cc.r.f5602a;
    }
}
