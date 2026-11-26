package studio.scillarium.ottnavigator.ui.views;

import ah.u;
import android.content.Context;
import android.graphics.PorterDuff;
import android.net.Uri;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import android.widget.ImageView;
import cc.r;
import h3.g;
import java.io.File;
import java.util.Iterator;
import ng.c;
import ng.e;
import og.i;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.R;
import vh.m1;
import wc.m;
import y2.d;

/* JADX INFO: loaded from: classes4.dex */
public final class ChannelIconView extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f33666e = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ImageView f33667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final IconView f33668b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f33669c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Integer f33670d;

    public static final class a implements g.b {
        public a() {
        }

        @Override // h3.g.b
        public final void a() {
            int i10 = ChannelIconView.f33666e;
            ChannelIconView.this.g();
        }

        @Override // h3.g.b
        public final void onSuccess() {
        }
    }

    public static final class b implements g.b {
        public b() {
        }

        @Override // h3.g.b
        public final void a() {
            int i10 = ChannelIconView.f33666e;
            ChannelIconView.this.g();
        }

        @Override // h3.g.b
        public final void onSuccess() {
        }
    }

    public ChannelIconView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        ImageView imageView = new ImageView(context);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.gravity = 17;
        r rVar = r.f5602a;
        addView(imageView, layoutParams);
        this.f33667a = imageView;
        IconView iconView = new IconView(context, null, 6);
        iconView.setAlpha(0.8f);
        if (isInEditMode()) {
            iconView.m470setIcongaSuzFI(new gg.a(82));
            iconView.setColorFilter(-1, PorterDuff.Mode.SRC_IN);
        } else {
            boolean z10 = m1.f35931a;
            iconView.setColorFilter(m1.c(R.attr.fg_normal, context), PorterDuff.Mode.SRC_IN);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
            layoutParams2.setMargins(0, m1.m(4), 0, m1.m(4));
            addView(iconView, layoutParams2);
        }
        this.f33668b = iconView;
    }

    public final void a(int i10) {
        this.f33669c = 0;
        e();
        IconView iconView = this.f33668b;
        iconView.setVisibility(0);
        Integer num = this.f33670d;
        if (num != null && i10 == num.intValue()) {
            return;
        }
        boolean z10 = m1.f35931a;
        m1.w(iconView, i10);
        this.f33670d = Integer.valueOf(i10);
    }

    public final void b(String str) {
        this.f33669c = 0;
        e();
        ImageView imageView = this.f33667a;
        imageView.setVisibility(0);
        d dVarA = y2.a.a(imageView.getContext());
        g.a aVar = new g.a(imageView.getContext());
        aVar.f23766c = str;
        aVar.d(imageView);
        aVar.b(true);
        dVarA.a(aVar.a());
    }

    public final void c(e eVar) {
        u.a aVarC = u.c(6, eVar);
        Uri uri = aVarC.f1034a;
        File file = aVarC.f1035b;
        int iHashCode = aVarC.hashCode();
        int i10 = this.f33669c;
        if (i10 == 0 || i10 != iHashCode) {
            this.f33669c = iHashCode;
            e();
            ImageView imageView = this.f33667a;
            if (file != null) {
                imageView.setVisibility(0);
                d dVarA = y2.a.a(imageView.getContext());
                g.a aVar = new g.a(imageView.getContext());
                aVar.f23766c = file;
                aVar.d(imageView);
                aVar.b(true);
                aVar.f23783v = 1;
                aVar.f23784w = 1;
                aVar.f23768e = new a();
                dVarA.a(aVar.a());
                return;
            }
            if (uri == null) {
                g();
                return;
            }
            imageView.setVisibility(0);
            d dVarA2 = y2.a.a(imageView.getContext());
            g.a aVar2 = new g.a(imageView.getContext());
            aVar2.f23766c = uri;
            aVar2.d(imageView);
            aVar2.b(true);
            aVar2.f23783v = 1;
            aVar2.f23784w = 1;
            aVar2.f23768e = new b();
            dVarA2.a(aVar2.a());
        }
    }

    public final void d(int i10) {
        this.f33669c = 0;
        e();
        IconView iconView = this.f33668b;
        iconView.setVisibility(0);
        iconView.m470setIcongaSuzFI(new gg.a(i10));
    }

    public final void e() {
        Iterator it = m.y(this.f33667a, this.f33668b).iterator();
        while (it.hasNext()) {
            ((ImageView) it.next()).setVisibility(8);
        }
    }

    public final void f(c cVar) {
        this.f33667a.setVisibility(8);
        IconView iconView = this.f33668b;
        iconView.setVisibility(0);
        i iVar = cVar.f29017a;
        iVar.getClass();
        boolean z10 = m1.f35931a;
        m1.w(iconView, iVar.f29994b);
    }

    public final void g() {
        this.f33667a.setVisibility(8);
        IconView iconView = this.f33668b;
        iconView.setVisibility(0);
        iconView.m470setIcongaSuzFI(new gg.a(15));
    }
}
