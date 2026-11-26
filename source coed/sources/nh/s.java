package nh;

import ag.g0;
import android.app.Activity;
import android.content.Intent;
import android.os.Parcelable;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LocalChannelInfo;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class s implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Activity f29175a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f29176b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f29177c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ng.h f29178d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Bread f29179e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ long f29180f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ int f29181g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Map f29182h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f29183i;

    public s(Activity activity, int i10, ng.e eVar, ng.h hVar, Bread bread, long j, int i11, Map map, boolean z10) {
        this.f29175a = activity;
        this.f29176b = i10;
        this.f29177c = eVar;
        this.f29178d = hVar;
        this.f29179e = bread;
        this.f29180f = j;
        this.f29181g = i11;
        this.f29182h = map;
        this.f29183i = z10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        Activity activity = this.f29175a;
        try {
            Intent intent = new Intent(activity, (Class<?>) PlayerActivity.class);
            intent.putExtra("mode", this.f29176b == 0);
            intent.putExtra(LocalChannelInfo.KEY_CHANNEL, this.f29177c.f29043a);
            intent.putExtra("show", this.f29178d);
            intent.putExtra("bread", (Parcelable) this.f29179e);
            intent.putExtra("shift", (int) (this.f29180f / ((long) 1000)));
            intent.putExtra("flags", this.f29181g);
            Map map = this.f29182h;
            if (map != null) {
                for (Map.Entry entry : map.entrySet()) {
                    intent.putExtra((String) entry.getKey(), (String) entry.getValue());
                }
            }
            activity.startActivity(intent);
            if (this.f29183i) {
                activity.finish();
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
