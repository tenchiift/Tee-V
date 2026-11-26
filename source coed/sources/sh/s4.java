package sh;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.speech.RecognitionListener;
import android.util.Property;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.widget.ImageView;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.OutlineTextView;

/* JADX INFO: loaded from: classes4.dex */
public final class s4 implements RecognitionListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q4 f33282a;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ q4 f33283a;

        public a(q4 q4Var) {
            this.f33283a = q4Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                q4.b(this.f33283a);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ q4 f33284a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ ArrayList f33285b;

        public b(q4 q4Var, ArrayList arrayList) {
            this.f33284a = q4Var;
            this.f33285b = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f33284a.f33203b.invoke(this.f33285b);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public s4(q4 q4Var) {
        this.f33282a = q4Var;
    }

    @Override // android.speech.RecognitionListener
    public final void onBeginningOfSpeech() {
        cc.n nVar = ag.g0.f588c;
    }

    @Override // android.speech.RecognitionListener
    public final void onBufferReceived(byte[] bArr) {
        cc.n nVar = ag.g0.f588c;
    }

    @Override // android.speech.RecognitionListener
    public final void onEndOfSpeech() {
        cc.n nVar = ag.g0.f588c;
    }

    @Override // android.speech.RecognitionListener
    public final void onError(int i10) {
        String str;
        cc.n nVar = ag.g0.f588c;
        q4 q4Var = this.f33282a;
        if (i10 == 7) {
            q4Var.e();
            Integer num = 16;
            long jLongValue = num.longValue();
            a aVar = new a(q4Var);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(aVar);
                return;
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                return;
            }
        }
        q4Var.e();
        boolean z10 = vh.m1.f35931a;
        Activity activity = q4Var.f33202a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred);
        if (i10 == 1 || i10 == 2) {
            str = "network";
        } else {
            str = (i10 == 6 || i10 == 8) ? "recognizer" : null;
        }
        vh.m1.B(activity, dc.s.h0(dc.k.v(new Object[]{string, str, Integer.valueOf(i10)}), ". ", null, null, null, 62), null);
        androidx.appcompat.app.w wVar = q4Var.f33204c;
        if (wVar != null) {
            wVar.dismiss();
        }
    }

    @Override // android.speech.RecognitionListener
    public final void onEvent(int i10, Bundle bundle) {
    }

    @Override // android.speech.RecognitionListener
    public final void onPartialResults(Bundle bundle) {
        ArrayList<String> stringArrayList = bundle.getStringArrayList("results_recognition");
        cc.n nVar = ag.g0.f588c;
        if (stringArrayList == null || stringArrayList.size() == 0) {
            return;
        }
        ((OutlineTextView) this.f33282a.f33208g.getValue()).setText(dc.s.h0(dc.s.Z(stringArrayList), null, null, null, null, 63));
    }

    @Override // android.speech.RecognitionListener
    public final void onReadyForSpeech(Bundle bundle) {
        cc.n nVar = ag.g0.f588c;
        q4 q4Var = this.f33282a;
        AnimatorSet animatorSet = q4Var.f33206e;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(q4Var.c(), (Property<ImageView, Float>) View.SCALE_X, 1.0f, 1.15f, 1.0f);
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(q4Var.c(), (Property<ImageView, Float>) View.SCALE_Y, 1.0f, 1.15f, 1.0f);
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(q4Var.c(), (Property<ImageView, Float>) View.ALPHA, 0.7f, 1.0f, 0.7f);
        AnimatorSet animatorSet2 = new AnimatorSet();
        animatorSet2.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
        animatorSet2.setDuration(1200L);
        animatorSet2.setInterpolator(new AccelerateDecelerateInterpolator());
        animatorSet2.addListener(new n9.b(q4Var, 1));
        animatorSet2.start();
        q4Var.f33206e = animatorSet2;
        Drawable background = q4Var.c().getBackground();
        GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
        if (gradientDrawable != null) {
            gradientDrawable.setColor(1711328256);
        }
    }

    @Override // android.speech.RecognitionListener
    public final void onResults(Bundle bundle) {
        ArrayList<String> stringArrayList = bundle.getStringArrayList("results_recognition");
        cc.n nVar = ag.g0.f588c;
        q4 q4Var = this.f33282a;
        if (stringArrayList != null) {
            ((OutlineTextView) q4Var.f33208g.getValue()).setText(dc.s.h0(stringArrayList, null, null, null, null, 63));
            Integer num = 32;
            long jLongValue = num.longValue();
            b bVar = new b(q4Var, stringArrayList);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(bVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, jLongValue);
            }
        }
        q4Var.e();
        androidx.appcompat.app.w wVar = q4Var.f33204c;
        if (wVar != null) {
            wVar.dismiss();
        }
    }

    @Override // android.speech.RecognitionListener
    public final void onRmsChanged(float f10) {
        cc.n nVar = ag.g0.f588c;
        float f11 = f10 >= 0.0f ? f10 / 15.0f : 0.0f;
        if (f11 > 0.5f) {
            f11 = 0.5f;
        }
        float f12 = f11 + 1.0f;
        q4 q4Var = this.f33282a;
        q4Var.c().setScaleX(f12);
        q4Var.c().setScaleY(f12);
    }
}
