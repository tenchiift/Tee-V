package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.TargetApi;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.yl;
import com.huawei.openalliance.ad.ppskit.yp;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public abstract class RewardMediaView extends AutoScaleSizeRelativeLayout implements yl, yp {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f19423e = "RewardMediaView";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f19424f = 1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f19425g = 100;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected com.huawei.openalliance.ad.ppskit.inter.data.c f19426a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected String f19427b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected boolean f19428c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f19429d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private VideoInfo f19430h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Set<nn> f19431i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f19432k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private long f19433l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private long f19434m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f19435n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f19436o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private long f19437p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private Handler f19438q;

    public RewardMediaView(Context context) {
        super(context);
        this.f19431i = new CopyOnWriteArraySet();
        this.j = 0;
        this.f19432k = 0L;
        this.f19433l = 0L;
        this.f19435n = false;
        this.f19436o = false;
        this.f19428c = false;
        this.f19429d = false;
        this.f19437p = 0L;
        this.f19438q = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.ppskit.views.RewardMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        RewardMediaView.this.j = (int) ((ay.d() - RewardMediaView.this.f19432k) - RewardMediaView.this.f19434m);
                        if (RewardMediaView.this.m()) {
                            RewardMediaView.this.k();
                            return;
                        }
                        RewardMediaView.this.i();
                        RewardMediaView.this.f19438q.removeMessages(1);
                        RewardMediaView.this.f19438q.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    lw.c(RewardMediaView.f19423e, "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    q.e("handleMessage ", RewardMediaView.f19423e, th2);
                }
            }
        };
    }

    public RewardMediaView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19431i = new CopyOnWriteArraySet();
        this.j = 0;
        this.f19432k = 0L;
        this.f19433l = 0L;
        this.f19435n = false;
        this.f19436o = false;
        this.f19428c = false;
        this.f19429d = false;
        this.f19437p = 0L;
        this.f19438q = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.ppskit.views.RewardMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        RewardMediaView.this.j = (int) ((ay.d() - RewardMediaView.this.f19432k) - RewardMediaView.this.f19434m);
                        if (RewardMediaView.this.m()) {
                            RewardMediaView.this.k();
                            return;
                        }
                        RewardMediaView.this.i();
                        RewardMediaView.this.f19438q.removeMessages(1);
                        RewardMediaView.this.f19438q.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    lw.c(RewardMediaView.f19423e, "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    q.e("handleMessage ", RewardMediaView.f19423e, th2);
                }
            }
        };
    }

    public RewardMediaView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19431i = new CopyOnWriteArraySet();
        this.j = 0;
        this.f19432k = 0L;
        this.f19433l = 0L;
        this.f19435n = false;
        this.f19436o = false;
        this.f19428c = false;
        this.f19429d = false;
        this.f19437p = 0L;
        this.f19438q = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.ppskit.views.RewardMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        RewardMediaView.this.j = (int) ((ay.d() - RewardMediaView.this.f19432k) - RewardMediaView.this.f19434m);
                        if (RewardMediaView.this.m()) {
                            RewardMediaView.this.k();
                            return;
                        }
                        RewardMediaView.this.i();
                        RewardMediaView.this.f19438q.removeMessages(1);
                        RewardMediaView.this.f19438q.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    lw.c(RewardMediaView.f19423e, "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    q.e("handleMessage ", RewardMediaView.f19423e, th2);
                }
            }
        };
    }

    @TargetApi(21)
    public RewardMediaView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19431i = new CopyOnWriteArraySet();
        this.j = 0;
        this.f19432k = 0L;
        this.f19433l = 0L;
        this.f19435n = false;
        this.f19436o = false;
        this.f19428c = false;
        this.f19429d = false;
        this.f19437p = 0L;
        this.f19438q = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.ppskit.views.RewardMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        RewardMediaView.this.j = (int) ((ay.d() - RewardMediaView.this.f19432k) - RewardMediaView.this.f19434m);
                        if (RewardMediaView.this.m()) {
                            RewardMediaView.this.k();
                            return;
                        }
                        RewardMediaView.this.i();
                        RewardMediaView.this.f19438q.removeMessages(1);
                        RewardMediaView.this.f19438q.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    lw.c(RewardMediaView.f19423e, "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    q.e("handleMessage ", RewardMediaView.f19423e, th2);
                }
            }
        };
    }

    private void g() {
        this.f19437p = 0L;
        this.j = 0;
        this.f19432k = 0L;
        this.f19433l = 0L;
        this.f19434m = 0L;
        this.f19435n = false;
        this.f19436o = false;
        this.f19429d = false;
        this.f19428c = false;
    }

    private void h() {
        if (this.f19435n) {
            return;
        }
        this.f19435n = true;
        Iterator<nn> it = this.f19431i.iterator();
        while (it.hasNext()) {
            it.next().a(this.f19427b, this.j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        if (this.f19437p <= 0 || this.f19436o) {
            return;
        }
        for (nn nnVar : this.f19431i) {
            String str = this.f19427b;
            int i10 = this.j;
            nnVar.a(str, (int) (((long) i10) / this.f19437p), i10);
        }
    }

    private void j() {
        Iterator<nn> it = this.f19431i.iterator();
        while (it.hasNext()) {
            it.next().b(this.f19427b, this.j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        this.f19435n = false;
        Iterator<nn> it = this.f19431i.iterator();
        while (it.hasNext()) {
            it.next().d(this.f19427b, this.j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean m() {
        return ((long) this.j) >= this.f19437p;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a() {
        this.f19438q.removeMessages(1);
        this.f19433l = ay.d();
        j();
    }

    public void a(int i10) {
        this.f19436o = true;
        lw.b(f19423e, "show error");
        Iterator<nn> it = this.f19431i.iterator();
        while (it.hasNext()) {
            it.next().a(this.f19427b, 0, i10, -1);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(long j) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(com.huawei.openalliance.ad.ppskit.inter.data.c cVar, ContentRecord contentRecord) {
        g();
        this.f19426a = cVar;
        VideoInfo videoInfoD = cVar.D();
        this.f19430h = videoInfoD;
        this.f19437p = videoInfoD.getVideoDuration();
        this.f19427b = this.f19430h.getVideoDownloadUrl();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(nn nnVar) {
        if (nnVar != null) {
            this.f19431i.add(nnVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(String str) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void a(boolean z10, boolean z11) {
        if (this.f19428c) {
            if (!this.f19429d) {
                f();
                return;
            }
            this.f19438q.removeMessages(1);
            this.f19438q.sendEmptyMessage(1);
            h();
            if (0 == this.f19432k) {
                this.f19432k = ay.d();
            }
            if (this.f19433l != 0) {
                this.f19434m = (ay.d() - this.f19433l) + this.f19434m;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b() {
    }

    public abstract void b(int i10);

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void b(nn nnVar) {
        if (nnVar != null) {
            this.f19431i.remove(nnVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public boolean c() {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void d() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public void e() {
    }

    public void f() {
        this.f19435n = false;
        a(-1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yl
    public com.huawei.openalliance.ad.ppskit.inter.data.c getRewardAd() {
        return this.f19426a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void l() {
        this.f19438q.removeMessages(1);
        this.f19431i.clear();
    }
}
