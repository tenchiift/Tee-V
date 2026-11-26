package com.huawei.openalliance.ad.feedback;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.FeedbackInfo;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bg;
import com.huawei.openalliance.ad.utils.p;
import com.huawei.openalliance.ad.utils.z;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class FeedbackView extends PPSBaseDialogContentView implements d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private LinearLayout f13405h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private LinearLayout f13406i;
    private FlowLayoutView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private FlowLayoutView f13407k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ViewStub f13408l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private com.huawei.openalliance.ad.compliance.a f13409m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f13410n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f13411o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private com.huawei.openalliance.ad.feedback.b f13412p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private a f13413q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private c f13414r;

    public static class a extends b {
        private com.huawei.openalliance.ad.compliance.a I;

        public a(Context context) {
            super(context);
        }

        public void Code(com.huawei.openalliance.ad.compliance.a aVar) {
            this.I = aVar;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            com.huawei.openalliance.ad.compliance.a aVar;
            com.huawei.openalliance.ad.feedback.b bVar = this.Code;
            if (bVar == null) {
                return;
            }
            boolean Z = bVar.Z();
            ex.Code("FeedbackView", "click to complain:%s", Boolean.valueOf(Z));
            if (!Z || (aVar = this.I) == null) {
                return;
            }
            aVar.Code(3, this.Code.I());
        }
    }

    public static abstract class b implements View.OnClickListener {
        protected com.huawei.openalliance.ad.feedback.b Code;
        protected final Context V;

        public b(Context context) {
            this.V = context;
        }

        public void Code(com.huawei.openalliance.ad.feedback.b bVar) {
            this.Code = bVar;
        }
    }

    public static class c extends b {
        public c(Context context) {
            super(context);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            com.huawei.openalliance.ad.feedback.b bVar = this.Code;
            if (bVar == null) {
                return;
            }
            boolean zCode = bVar.Code(this.V);
            ex.Code("FeedbackView", "click to why this ad:%s", Boolean.valueOf(zCode));
            if (zCode) {
                Context context = this.V;
                if (context instanceof Activity) {
                    ((Activity) context).finish();
                }
            }
        }
    }

    public FeedbackView(Context context) {
        super(context);
        this.f13410n = true;
        this.f13411o = true;
    }

    public FeedbackView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f13410n = true;
        this.f13411o = true;
    }

    public FeedbackView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f13410n = true;
        this.f13411o = true;
    }

    @SuppressLint({"NewApi"})
    public FeedbackView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f13410n = true;
        this.f13411o = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, FeedbackInfo feedbackInfo) {
        com.huawei.openalliance.ad.compliance.a aVar = this.f13409m;
        if (aVar != null) {
            aVar.Code(i10, feedbackInfo);
        }
    }

    private void Code(FlowLayoutView flowLayoutView, List<FeedbackInfo> list, final int i10) {
        flowLayoutView.removeAllViews();
        if (ad.Code(list)) {
            ex.V("FeedbackView", "feedbackInfoList is null");
            return;
        }
        ex.V("FeedbackView", "initFlowLayout, feedType: %s, feedbackList.size: %s", Integer.valueOf(i10), Integer.valueOf(list.size()));
        for (final FeedbackInfo feedbackInfo : list) {
            if (feedbackInfo != null && !TextUtils.isEmpty(feedbackInfo.Code())) {
                String strCode = feedbackInfo.Code();
                View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.hiad_feedback_unlike_label_item, (ViewGroup) flowLayoutView, false);
                if (viewInflate instanceof TextView) {
                    TextView textView = (TextView) viewInflate;
                    textView.setText(strCode);
                    textView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.feedback.FeedbackView.1
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            try {
                                if (FeedbackView.this.f13410n) {
                                    FeedbackView.this.f13410n = false;
                                    view.setSelected(!view.isSelected());
                                    view.postDelayed(new Runnable() { // from class: com.huawei.openalliance.ad.feedback.FeedbackView.1.1
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            FeedbackView.this.f13410n = true;
                                            AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                                            FeedbackView.this.Code(i10, feedbackInfo);
                                        }
                                    }, 200L);
                                }
                            } catch (Throwable th2) {
                                ex.I("FeedbackView", "onClick error, %s", th2.getClass().getSimpleName());
                            }
                        }
                    });
                    flowLayoutView.addView(textView);
                }
            }
        }
        flowLayoutView.setDefaultDisplayMode(bb.I() ? -1 : 1);
    }

    private void Code(FeedbackInfo feedbackInfo) {
        View viewFindViewById = this.V.findViewById(R.id.complain_extra_area);
        View viewFindViewById2 = this.V.findViewById(R.id.dsa_extra_area);
        if (this.f13411o) {
            if (viewFindViewById != null) {
                if (feedbackInfo == null || !feedbackInfo.Z()) {
                    viewFindViewById.setVisibility(8);
                } else {
                    viewFindViewById.setVisibility(0);
                    ((TextView) this.V.findViewById(R.id.complain_tv)).setText(feedbackInfo.Code());
                    viewFindViewById.setOnClickListener(this.f13413q);
                }
            }
            if (viewFindViewById2 == null) {
                return;
            }
            if (!I()) {
                viewFindViewById2.setVisibility(8);
                return;
            }
        } else {
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(8);
            }
            if (viewFindViewById2 == null) {
                return;
            }
        }
        viewFindViewById2.setVisibility(0);
        viewFindViewById2.setOnClickListener(this.f13414r);
    }

    private boolean I() {
        com.huawei.openalliance.ad.feedback.b bVar = this.f13412p;
        return (bVar == null || !bVar.B() || ax.Code(this.f13412p.C())) ? false : true;
    }

    private void setArrowBitMap(ImageView imageView) {
        if (imageView != null) {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_feedback_right_arrow);
            if (bb.I()) {
                imageView.setImageBitmap(z.V(drawable));
            }
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code() {
        View view;
        try {
            this.f13411o = cl.Code(getContext()).V();
            ex.V("FeedbackView", "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s", Integer.valueOf(this.f20495b), Integer.valueOf(this.f20496c));
            if (V() && (view = this.I) != null) {
                view.setPadding(this.f20495b, 0, this.f20496c, 0);
                com.huawei.openalliance.ad.feedback.b bVar = this.f13412p;
                if (bVar != null) {
                    List<FeedbackInfo> listCode = bVar.Code();
                    List<FeedbackInfo> listV = this.f13412p.V();
                    FeedbackInfo feedbackInfoI = this.f13412p.I();
                    if (p.Code(listCode)) {
                        bg.Code((View) this.f13405h, true);
                        Code(this.j, listCode, 2);
                    } else {
                        bg.Code((View) this.f13405h, false);
                    }
                    if (p.Code(listV)) {
                        bg.Code((View) this.f13406i, true);
                        Code(this.f13407k, listV, 1);
                    } else {
                        bg.Code((View) this.f13406i, false);
                    }
                    Code(feedbackInfoI);
                }
                this.I.requestLayout();
                this.I.getViewTreeObserver().addOnGlobalLayoutListener(this.f20498e);
            }
        } catch (Throwable th2) {
            ex.I("FeedbackView", "adapterView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code(Context context) {
        try {
            View viewInflate = LayoutInflater.from(context).inflate(R.layout.hiad_feedback_view, this);
            this.V = viewInflate;
            this.f13405h = (LinearLayout) viewInflate.findViewById(R.id.feedback_positive_ll);
            this.f13406i = (LinearLayout) this.V.findViewById(R.id.feedback_negative_ll);
            this.I = this.V.findViewById(R.id.feedback_view_root);
            this.B = this.V.findViewById(R.id.feedback_scrollview);
            this.j = (FlowLayoutView) this.V.findViewById(R.id.feedback_positive_flv);
            this.f13407k = (FlowLayoutView) this.V.findViewById(R.id.feedback_negative_flv);
            this.f13408l = (ViewStub) this.V.findViewById(R.id.feedback_viewstub);
            this.f13412p = new com.huawei.openalliance.ad.feedback.b(this);
            this.f13413q = new a(getContext());
            this.f13414r = new c(getContext());
            this.f13413q.Code(this.f13412p);
            this.f13414r.Code(this.f13412p);
        } catch (Throwable th2) {
            ex.I("FeedbackView", "initView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void V(Context context) {
        boolean zV = cl.Code(context).V();
        this.f13411o = zV;
        ex.Code("FeedbackView", "isChinaRom = %s", Boolean.valueOf(zV));
        ViewStub viewStub = this.f13408l;
        if (viewStub == null) {
            return;
        }
        viewStub.setLayoutResource(R.layout.hiad_feedback_viewstub);
        this.f13408l.inflate();
        ImageView imageView = (ImageView) findViewById(R.id.right_arrow);
        ImageView imageView2 = (ImageView) this.V.findViewById(R.id.dsa_right_arrow);
        setArrowBitMap(imageView);
        setArrowBitMap(imageView2);
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void setAdContentData(AdContentData adContentData) {
        com.huawei.openalliance.ad.feedback.b bVar = this.f13412p;
        if (bVar != null) {
            bVar.Code(getContext(), adContentData);
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void setFeedbackListener(com.huawei.openalliance.ad.compliance.a aVar) {
        this.f13409m = aVar;
        a aVar2 = this.f13413q;
        if (aVar2 != null) {
            aVar2.Code(aVar);
        }
    }
}
