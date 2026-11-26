package sh;

import android.R;
import android.animation.AnimatorSet;
import android.app.Activity;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.speech.SpeechRecognizer;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.ui.views.OutlineTextView;

/* JADX INFO: loaded from: classes4.dex */
public final class q4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f33202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.l<List<String>, cc.r> f33203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public androidx.appcompat.app.w f33204c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final cc.n f33205d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AnimatorSet f33206e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final cc.n f33207f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final cc.n f33208g;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                q4.a(q4.this);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public q4(Activity activity, pc.l<? super List<String>, cc.r> lVar) {
        this.f33202a = activity;
        this.f33203b = lVar;
        cc.n nVar = ag.g0.f588c;
        Integer num = 20;
        long jLongValue = num.longValue();
        a aVar = new a();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
        this.f33205d = new cc.n(new ah.q1(this, 10));
        this.f33207f = new cc.n(new gh.k(this, 12));
        this.f33208g = new cc.n(new ah.m2(this, 19));
    }

    public static final void a(final q4 q4Var) {
        Window window;
        Activity activity = q4Var.f33202a;
        Integer num = vh.k.f35911a;
        ArrayList arrayList = new ArrayList();
        String str = new String[]{"android.permission.RECORD_AUDIO"}[0];
        if (j0.a.a(activity, str) == -1) {
            arrayList.add(str);
        }
        if (!arrayList.isEmpty()) {
            h0.a.f(activity, (String[]) arrayList.toArray(new String[0]), Comparator.UNDECIDABLE);
            return;
        }
        androidx.appcompat.app.w wVar = new androidx.appcompat.app.w(activity, 0);
        if (kg.g3.f26665d4.l(true) && (window = wVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        Window window2 = wVar.getWindow();
        if (window2 != null) {
            window2.setBackgroundDrawableResource(R.color.transparent);
        }
        Window window3 = wVar.getWindow();
        if (window3 != null) {
            window3.setGravity(17);
        }
        wVar.requestWindowFeature(1);
        wVar.setCancelable(true);
        FrameLayout frameLayout = new FrameLayout(activity);
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        frameLayout.setClipChildren(false);
        frameLayout.setClipToPadding(false);
        ImageView imageViewC = q4Var.c();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 1);
        boolean z10 = vh.m1.f35931a;
        layoutParams.topMargin = vh.m1.m(64);
        cc.r rVar = cc.r.f5602a;
        frameLayout.addView(imageViewC, layoutParams);
        OutlineTextView outlineTextView = (OutlineTextView) q4Var.f33208g.getValue();
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 1);
        layoutParams2.topMargin = vh.m1.m(32);
        frameLayout.addView(outlineTextView, layoutParams2);
        wVar.setContentView(frameLayout);
        Window window4 = wVar.getWindow();
        if (window4 != null) {
            window4.setLayout(-1, -1);
        }
        wVar.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: sh.o4
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                q4 q4Var2 = this.f33072a;
                q4Var2.d().stopListening();
                q4Var2.d().cancel();
                q4Var2.d().setRecognitionListener(null);
            }
        });
        wVar.show();
        q4Var.f33204c = wVar;
        cc.n nVar = ag.g0.f588c;
        Integer num2 = 64;
        long jLongValue = num2.longValue();
        p4 p4Var = new p4(q4Var);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(p4Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(p4Var, jLongValue);
        }
    }

    public static final void b(q4 q4Var) {
        q4Var.d().setRecognitionListener(new s4(q4Var));
        Intent intent = new Intent("android.speech.action.RECOGNIZE_SPEECH");
        intent.putExtra("android.speech.extra.LANGUAGE_MODEL", "free_form");
        intent.putExtra("android.speech.extra.PARTIAL_RESULTS", true);
        cc.n nVar = ag.g0.f588c;
        Integer num = 160;
        long jLongValue = num.longValue();
        r4 r4Var = new r4(q4Var, intent);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(r4Var);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(r4Var, jLongValue);
        }
    }

    public final ImageView c() {
        return (ImageView) this.f33207f.getValue();
    }

    public final SpeechRecognizer d() {
        return (SpeechRecognizer) this.f33205d.getValue();
    }

    public final void e() {
        AnimatorSet animatorSet = this.f33206e;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        this.f33206e = null;
        c().setScaleX(1.0f);
        c().setScaleY(1.0f);
        c().setAlpha(1.0f);
        Drawable background = c().getBackground();
        GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
        if (gradientDrawable != null) {
            gradientDrawable.setColor(1157627903);
        }
        d().stopListening();
        d().cancel();
        d().setRecognitionListener(null);
    }
}
