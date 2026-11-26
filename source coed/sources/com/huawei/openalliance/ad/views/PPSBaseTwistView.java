package com.huawei.openalliance.ad.views;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.ImageView;
import com.huawei.hms.ads.ed;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public class PPSBaseTwistView extends PPSBaseStyleView {
    protected ImageView F;

    public PPSBaseTwistView(Context context) {
        super(context);
    }

    public PPSBaseTwistView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSBaseTwistView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        if (this.F == null) {
            return;
        }
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setInterpolator(new ed(0.33f, 0.0f, 0.67f, 1.0f));
        ArrayList arrayList = new ArrayList(4);
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this.F, "rotation", 0.0f, -7.0f);
        objectAnimatorOfFloat.setDuration(150L);
        arrayList.add(objectAnimatorOfFloat);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(this.F, "rotation", -7.0f, 7.0f);
        objectAnimatorOfFloat2.setDuration(400L);
        arrayList.add(objectAnimatorOfFloat2);
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(this.F, "rotation", 7.0f, -4.5f);
        objectAnimatorOfFloat3.setDuration(350L);
        arrayList.add(objectAnimatorOfFloat3);
        ObjectAnimator objectAnimatorOfFloat4 = ObjectAnimator.ofFloat(this.F, "rotation", -4.5f, 2.0f);
        objectAnimatorOfFloat4.setDuration(350L);
        arrayList.add(objectAnimatorOfFloat4);
        ObjectAnimator objectAnimatorOfFloat5 = ObjectAnimator.ofFloat(this.F, "rotation", 2.0f, 0.0f);
        objectAnimatorOfFloat5.setDuration(250L);
        arrayList.add(objectAnimatorOfFloat5);
        this.F.invalidate();
        animatorSet.playSequentially(arrayList);
        animatorSet.start();
    }

    public String getViewTag() {
        return "PPSBaseStyleView";
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        ex.V(getViewTag(), "w=%s, h=%s, oldw=%s, oldh=%s", Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf(i13));
        this.F.post(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSBaseTwistView.1
            @Override // java.lang.Runnable
            public void run() {
                ex.V(PPSBaseTwistView.this.getViewTag(), "imageView %s %s", Integer.valueOf(PPSBaseTwistView.this.F.getWidth()), Integer.valueOf(PPSBaseTwistView.this.F.getHeight()));
                ImageView imageView = PPSBaseTwistView.this.F;
                imageView.setPivotX(imageView.getWidth() / 2.0f);
                ImageView imageView2 = PPSBaseTwistView.this.F;
                imageView2.setPivotY(w.V(PPSBaseTwistView.this.getContext(), 80.0f) + imageView2.getHeight());
                PPSBaseTwistView.this.V();
            }
        });
    }
}
