package com.huawei.openalliance.ad.ppskit.views.dialog;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.ppskit.views.PPSLabelView;
import com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSTransparencyDialog extends PPSBaseDialog {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f19603q = "PPSTransparencyDialog";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final float f19604r = 16.0f;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final float f19605s = 6.0f;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.views.dsa.a f19606t;

    public class a implements com.huawei.openalliance.ad.ppskit.views.dsa.a {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.dsa.a
        public void a() {
            lw.b(PPSTransparencyDialog.f19603q, "onDsaJump");
            PPSTransparencyDialog.this.d();
            if (PPSTransparencyDialog.this.f19606t != null) {
                PPSTransparencyDialog.this.f19606t.a();
            }
        }
    }

    public PPSTransparencyDialog(Context context) {
        super(context);
    }

    public PPSTransparencyDialog(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSTransparencyDialog(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    public PPSTransparencyDialog(Context context, int[] iArr, int[] iArr2) {
        super(context, iArr, iArr2);
    }

    public PPSTransparencyDialog(Context context, int[] iArr, int[] iArr2, int i10) {
        super(context, iArr, iArr2, i10);
    }

    public PPSTransparencyDialog(Context context, int[] iArr, int[] iArr2, Boolean bool) {
        super(context, iArr, iArr2, bool);
    }

    private void k() {
        a aVar = new a();
        PPSBaseDialogContentView pPSBaseDialogContentView = this.j;
        if (pPSBaseDialogContentView instanceof DomesticDsaView) {
            ((DomesticDsaView) pPSBaseDialogContentView).setDsaJumpListener(aVar);
        }
        PPSBaseDialogContentView pPSBaseDialogContentView2 = this.f19591i;
        if (pPSBaseDialogContentView2 instanceof DomesticDsaView) {
            ((DomesticDsaView) pPSBaseDialogContentView2).setDsaJumpListener(aVar);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog
    public void a() {
        this.f19588f = (RelativeLayout) findViewById(R.id.haid_transparency_dialog_root);
        this.f19589g = findViewById(R.id.margin_view);
        this.f19590h = findViewById(R.id.anchor_view);
        this.f19591i = (PPSBaseDialogContentView) findViewById(R.id.top_dsa_view);
        this.f19593l = (ImageView) findViewById(R.id.top_dsa_iv);
        this.j = (PPSBaseDialogContentView) findViewById(R.id.bottom_dsa_view);
        this.f19594m = (ImageView) findViewById(R.id.bottom_dsa_iv);
        k();
    }

    public void a(boolean z10, PPSLabelView.c cVar, com.huawei.openalliance.ad.ppskit.views.dsa.a aVar) {
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f19592k;
        if (pPSBaseDialogContentView instanceof DomesticDsaView) {
            ((DomesticDsaView) pPSBaseDialogContentView).a(z10, cVar);
        }
        this.f19606t = aVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog
    public void e() {
        this.f19585c = 16.0f;
        super.e();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog
    public void f() {
        ImageView imageView;
        float f10;
        if (!g()) {
            d();
            return;
        }
        int iA = ay.a(this.f19596o, 36.0f);
        int i10 = this.f19587e;
        int i11 = (this.f19586d - i10) - iA;
        int iA2 = ((this.f19583a[0] + this.f19584b[0]) - ay.a(this.f19596o, 6.0f)) - (iA / 2);
        if (iA2 >= i10) {
            i10 = iA2;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (dh.c()) {
            imageView = this.f19595n;
            f10 = -i11;
        } else {
            imageView = this.f19595n;
            f10 = i11;
        }
        imageView.setX(f10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dialog.PPSBaseDialog
    public int getLayoutId() {
        if (h()) {
            return R.layout.hiad_transparency_dialog_core_splash;
        }
        return ah.z(getContext()) ? R.layout.hiad_transparency_dialog_core_tv : R.layout.hiad_transparency_dialog_core;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f19603q, "onDetachedFromWindow");
        d();
    }
}
