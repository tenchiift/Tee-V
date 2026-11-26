package com.huawei.openalliance.ad.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.Toast;
import com.huawei.hms.ads.AdFeedbackListener;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.dh;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jh;
import com.huawei.hms.ads.nativead.R;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.constant.ba;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.feedback.FeedbackView;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.p;
import java.lang.ref.WeakReference;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class FeedbackActivity extends a implements com.huawei.openalliance.ad.compliance.a {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static WeakReference<Context> f13094p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f13096r;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static Map<Integer, AdFeedbackListener> f13092n = new HashMap();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static Map<Integer, AdFeedbackListener> f13093o = new HashMap();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static SecureRandom f13095q = new SecureRandom();

    private static void Code(int i10) {
        f13092n.remove(Integer.valueOf(i10));
        f13093o.remove(Integer.valueOf(i10));
    }

    private void Code(int i10, List<FeedbackInfo> list) {
        Toast.makeText(getApplicationContext(), R.string.hiad_feedback_reduce_such_content, 0).show();
        jh.Code(this, this.f13103b, list, 1);
        cz.Code(this, this.f13103b, 1 == i10 ? "2" : "4");
        AdFeedbackListener adFeedbackListener = f13092n.get(Integer.valueOf(this.f13096r));
        AdFeedbackListener adFeedbackListener2 = f13093o.get(Integer.valueOf(this.f13096r));
        ex.V("FeedbackActivity", "neg, innerListener: %s, listener: %s", Boolean.valueOf(adFeedbackListener != null), Boolean.valueOf(adFeedbackListener2 != null));
        if (adFeedbackListener != null) {
        }
        if (adFeedbackListener2 != null) {
        }
    }

    public static void Code(Context context, com.huawei.openalliance.ad.feedback.a aVar) {
        if (aVar == null) {
            return;
        }
        if (p.Code()) {
            ex.V("FeedbackActivity", "fast click");
            return;
        }
        m mVarCode = dh.Code();
        if (mVarCode == null) {
            ex.V("FeedbackActivity", "nativeAd is null");
            return;
        }
        AdFeedbackListener adFeedbackListenerV = aVar.V();
        AdFeedbackListener adFeedbackListenerI = aVar.I();
        AdContentData adContentDataM = mVarCode.m();
        if (adContentDataM == null || aVar.Code() == null || !p.Code(adContentDataM.aB()) || adFeedbackListenerV == null) {
            ex.Z("FeedbackActivity", "startFeedbackActivity fail: invalid parameter.");
            Code(adFeedbackListenerI);
            return;
        }
        int iNextInt = f13095q.nextInt(NetworkUtil.UNAVAILABLE);
        f13092n.put(Integer.valueOf(iNextInt), adFeedbackListenerV);
        f13093o.put(Integer.valueOf(iNextInt), adFeedbackListenerI);
        try {
            View viewCode = aVar.Code();
            int[] iArr = new int[2];
            f13094p = new WeakReference<>(viewCode.getContext());
            viewCode.getLocationInWindow(iArr);
            ex.V("FeedbackActivity", "startFeedbackActivity, anchorView.getLocationInWindow [x,y]= %d, %d", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
            int[] iArr2 = new int[2];
            viewCode.getLocationOnScreen(iArr2);
            int[] iArr3 = {viewCode.getMeasuredWidth(), viewCode.getMeasuredHeight()};
            viewCode.getViewTreeObserver().addOnGlobalLayoutListener(new a.ViewTreeObserverOnGlobalLayoutListenerC0137a(viewCode, context, iArr2));
            Intent intent = new Intent(context, (Class<?>) FeedbackActivity.class);
            intent.putExtra("anchor_location", iArr);
            intent.putExtra("anchor_size", iArr3);
            intent.setFlags(65536);
            intent.putExtra(ba.aH, iNextInt);
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            intent.setClipData(w.cH);
            context.startActivity(intent);
        } catch (Throwable th2) {
            ex.I("FeedbackActivity", "startFeedbackActivity error: %s", th2.getClass().getSimpleName());
            Code(adFeedbackListenerI);
            Code(iNextInt);
        }
    }

    private static void Code(AdFeedbackListener adFeedbackListener) {
        if (adFeedbackListener != null) {
            adFeedbackListener.onAdFeedbackShowFailed();
        }
    }

    private void Code(List<FeedbackInfo> list) {
        Toast.makeText(getApplicationContext(), R.string.hiad_feedback_had_feedback, 0).show();
        jh.Code(this, this.f13103b, list, 2);
        cz.Code(this, this.f13103b, "1");
        AdFeedbackListener adFeedbackListener = f13092n.get(Integer.valueOf(this.f13096r));
        AdFeedbackListener adFeedbackListener2 = f13093o.get(Integer.valueOf(this.f13096r));
        ex.V("FeedbackActivity", "pos, innerListener: %s, listener: %s", Boolean.valueOf(adFeedbackListener != null), Boolean.valueOf(adFeedbackListener2 != null));
        if (adFeedbackListener != null) {
        }
        if (adFeedbackListener2 != null) {
        }
    }

    private void S() {
        this.f13110i.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.activity.FeedbackActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                try {
                    FeedbackActivity feedbackActivity = FeedbackActivity.this;
                    cz.Code(feedbackActivity, feedbackActivity.f13103b, "3");
                } catch (Throwable th2) {
                    ex.I("FeedbackActivity", "onClick error: %s", th2.getClass().getSimpleName());
                }
                FeedbackActivity.this.finish();
            }
        });
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public boolean B() {
        SafeIntent safeIntent = new SafeIntent(getIntent());
        m mVarCode = dh.Code();
        this.f13096r = safeIntent.getIntExtra(ba.aH, 0);
        if (mVarCode == null) {
            return false;
        }
        this.f13103b = mVarCode.m();
        return super.B();
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public void Code() {
        this.f13110i = (RelativeLayout) findViewById(R.id.feedback_activity_root);
        this.j = findViewById(R.id.margin_view);
        this.f13111k = findViewById(R.id.feedback_anchor_view);
        this.f13104c = (FeedbackView) findViewById(R.id.top_feedback_view);
        this.f13107f = (ImageView) findViewById(R.id.top_feedback_iv);
        this.f13105d = (FeedbackView) findViewById(R.id.bottom_feedback_view);
        this.f13108g = (ImageView) findViewById(R.id.bottom_feedback_iv);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002d A[Catch: all -> 0x0027, TRY_LEAVE, TryCatch #0 {all -> 0x0027, blocks: (B:3:0x0011, B:9:0x0021, B:12:0x0029, B:13:0x002d), top: B:19:0x0011 }] */
    @Override // com.huawei.openalliance.ad.compliance.a
    public void Code(int i10, FeedbackInfo feedbackInfo) {
        ex.V("FeedbackActivity", "action type: %s", Integer.valueOf(i10));
        try {
            ArrayList arrayList = new ArrayList();
            arrayList.add(feedbackInfo);
            if (i10 == 1) {
                Code(i10, arrayList);
            } else if (i10 == 2) {
                Code(arrayList);
            } else if (i10 != 3) {
                ex.Code("FeedbackActivity", "invalid feedback type");
            } else {
                Code(i10, arrayList);
            }
        } catch (Throwable th2) {
            ex.I("FeedbackActivity", "itemClickAction error: %s", th2.getClass().getSimpleName());
        }
        finish();
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public void I() {
        C();
        this.f13106e.Code(this.L, this.f13102a);
        this.f13106e.setAdContentData(this.f13103b);
        this.f13106e.setFeedbackListener(this);
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public int V() {
        return R.layout.hiad_activity_feedback;
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public void Z() {
        Code(f13093o.get(Integer.valueOf(this.f13096r)));
    }

    @Override // com.huawei.openalliance.ad.activity.a, com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
            S();
            cz.Code(this, this.f13103b, "0");
            bb.Code(this, f13094p.get());
            ex.V("FeedbackActivity", "onCreate: %s, instance: %s", Integer.valueOf(hashCode()), Integer.valueOf(this.f13096r));
        } catch (Throwable th2) {
            ex.I("FeedbackActivity", "onCreate error: %s", th2.getClass().getSimpleName());
            Code(f13093o.get(Integer.valueOf(this.f13096r)));
            finish();
        }
    }

    @Override // com.huawei.openalliance.ad.activity.a, com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        dh.Code(null);
        ex.V("FeedbackActivity", "onDestroy %s, instance: %s", Integer.valueOf(hashCode()), Integer.valueOf(this.f13096r));
        Code(this.f13096r);
    }
}
