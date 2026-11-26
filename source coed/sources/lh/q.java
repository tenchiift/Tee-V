package lh;

import ah.z0;
import android.app.Activity;
import android.net.Uri;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.applovin.impl.v8;
import java.util.Iterator;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;
import vh.f1;

/* JADX INFO: loaded from: classes4.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f27954a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Float f27955b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Float f27956c;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r4v6, types: [android.view.View, android.widget.ImageView] */
    /* JADX WARN: Type inference failed for: r4v7, types: [android.view.View] */
    /* JADX WARN: Type inference failed for: r6v5, types: [h3.g$a] */
    /* JADX WARN: Type inference failed for: r9v0, types: [android.view.ViewGroup, android.widget.FrameLayout] */
    public static void a(FrameLayout frameLayout, Activity activity) {
        View view;
        ?? imageView;
        int i10 = 0;
        while (true) {
            if (!(i10 < frameLayout.getChildCount())) {
                view = null;
                break;
            }
            int i11 = i10 + 1;
            view = frameLayout.getChildAt(i10);
            if (view == null) {
                throw new IndexOutOfBoundsException();
            }
            if (kotlin.jvm.internal.l.a(view.getTag(), "MBRN")) {
                break;
            } else {
                i10 = i11;
            }
        }
        if (view == null) {
            view = new View(activity);
            view.setBackgroundColor(1090501512);
            view.setTag("MBRN");
            frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        }
        int i12 = 0;
        while (true) {
            if (!(i12 < frameLayout.getChildCount())) {
                imageView = 0;
                break;
            }
            int i13 = i12 + 1;
            imageView = frameLayout.getChildAt(i12);
            if (imageView == 0) {
                throw new IndexOutOfBoundsException();
            }
            if (kotlin.jvm.internal.l.a(imageView.getTag(), "MBRN2")) {
                break;
            } else {
                i12 = i13;
            }
        }
        if (imageView == 0) {
            imageView = new ImageView(activity);
            imageView.setAlpha(1.0f);
            imageView.setTag("MBRN2");
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
            Uri uriA = f1.a("grain2");
            y2.d dVarA = y2.a.a(imageView.getContext());
            ?? aVar = new h3.g.a(imageView.getContext());
            aVar.f23766c = uriA;
            aVar.d(imageView);
            aVar.b(true);
            dVarA.a(aVar.a());
        }
        if (f27954a) {
            view.setVisibility(0);
            imageView.setVisibility(0);
            if (activity instanceof PlayerActivity) {
                PlayerLayerOverlayView playerLayerOverlayView = ((PlayerActivity) activity).f33406t;
                (playerLayerOverlayView != null ? playerLayerOverlayView : null).getCurrent_time_overlay().setAlpha(0.24705882f);
                return;
            }
            return;
        }
        view.setVisibility(8);
        imageView.setVisibility(8);
        if (activity instanceof PlayerActivity) {
            PlayerLayerOverlayView playerLayerOverlayView2 = ((PlayerActivity) activity).f33406t;
            (playerLayerOverlayView2 != null ? playerLayerOverlayView2 : null).getCurrent_time_overlay().setAlpha(0.7f);
        }
    }

    public static void b(Activity activity, FrameLayout frameLayout, float f10) {
        View view;
        int i10 = 0;
        while (true) {
            if (!(i10 < frameLayout.getChildCount())) {
                view = null;
                break;
            }
            int i11 = i10 + 1;
            view = frameLayout.getChildAt(i10);
            if (view == null) {
                throw new IndexOutOfBoundsException();
            }
            if (kotlin.jvm.internal.l.a(view.getTag(), "MBR")) {
                break;
            } else {
                i10 = i11;
            }
        }
        if (view == null) {
            view = new View(activity);
            view.setBackgroundColor(-16777216);
            view.setTag("MBR");
            frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        }
        view.setAlpha(f10);
        if (f27954a) {
            a(frameLayout, activity);
        }
    }

    public static void c(Activity activity, FrameLayout frameLayout, int i10) {
        float f10 = 1.0f - (i10 / SnappyFramed.STREAM_IDENTIFIER_FLAG);
        f27955b = Float.valueOf(f10);
        b(activity, frameLayout, f10);
    }

    public static void d(final Activity activity, final FrameLayout frameLayout, final pc.a aVar) {
        View childAt;
        int iFloatValue;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_bright), aVar, 4);
        int i10 = 0;
        while (true) {
            if (i10 >= frameLayout.getChildCount()) {
                childAt = null;
                break;
            }
            int i11 = i10 + 1;
            childAt = frameLayout.getChildAt(i10);
            if (childAt == null) {
                throw new IndexOutOfBoundsException();
            }
            if (kotlin.jvm.internal.l.a(childAt.getTag(), "MBR")) {
                break;
            } else {
                i10 = i11;
            }
        }
        if (childAt == null) {
            iFloatValue = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        } else {
            Float f10 = f27955b;
            iFloatValue = (int) ((1.0f - (f10 != null ? f10.floatValue() : childAt.getAlpha())) * SnappyFramed.STREAM_IDENTIFIER_FLAG);
        }
        int i12 = (iFloatValue / 15) * 15;
        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.night_mode);
        boolean z10 = f27954a;
        Boolean boolValueOf = Boolean.valueOf(z10);
        z0 z0Var = new z0(3, activity, frameLayout);
        int i13 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        sh.h.d(hVar, string, null, null, false, true, null, null, null, null, null, boolValueOf, z10, null, null, false, z0Var, 62446);
        Iterator it = uc.j.u(uc.j.s(SnappyFramed.STREAM_IDENTIFIER_FLAG, 20), 15).iterator();
        while (((uc.e) it).f34761c) {
            final int iNextInt = ((uc.e) it).nextInt();
            sh.h.d(hVar, v8.c((iNextInt * 100) / i13, "%"), null, null, false, false, null, null, null, null, null, Boolean.valueOf(iNextInt == i12), iNextInt == i12, null, null, false, new pc.a() { // from class: lh.p
                @Override // pc.a
                public final Object invoke() {
                    Activity activity2 = activity;
                    FrameLayout frameLayout2 = frameLayout;
                    q.c(activity2, frameLayout2, iNextInt);
                    q.d(activity2, frameLayout2, aVar);
                    return cc.r.f5602a;
                }
            }, 62462);
            i13 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        }
        hVar.g(activity);
    }
}
