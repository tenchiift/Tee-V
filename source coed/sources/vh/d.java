package vh;

import android.net.Uri;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes4.dex */
@ic.e(c = "studio.scillarium.ottnavigator.utils.AnimUtils$swapImagesOnLoaded$1", f = "AnimUtils.kt", l = {}, m = "invokeSuspend")
public final class d extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ImageView f35808a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Uri f35809b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.l<Uri, cc.r> f35810c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ ImageView f35811d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f35812e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ ag.a0 f35813f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ ImageView f35814g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ pc.l<Uri, cc.r> f35815h;

    public static final class a implements h3.g.b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ pc.l f35816b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Uri f35817c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ ImageView f35818d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final /* synthetic */ int f35819e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final /* synthetic */ ag.a0 f35820f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final /* synthetic */ ImageView f35821g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final /* synthetic */ ImageView f35822h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final /* synthetic */ pc.l f35823i;
        public final /* synthetic */ Uri j;

        public a(pc.l lVar, Uri uri, ImageView imageView, int i10, ag.a0 a0Var, ImageView imageView2, ImageView imageView3, pc.l lVar2, Uri uri2) {
            this.f35816b = lVar;
            this.f35817c = uri;
            this.f35818d = imageView;
            this.f35819e = i10;
            this.f35820f = a0Var;
            this.f35821g = imageView2;
            this.f35822h = imageView3;
            this.f35823i = lVar2;
            this.j = uri2;
        }

        @Override // h3.g.b
        public final void a() {
            pc.l lVar = this.f35816b;
            if (lVar != null) {
                lVar.invoke(this.f35817c);
            }
        }

        @Override // h3.g.b
        public final void onSuccess() {
            if (kotlin.jvm.internal.l.a(this.f35818d.getTag(), Integer.valueOf(this.f35819e))) {
                ImageView imageView = this.f35822h;
                ImageView imageView2 = this.f35821g;
                ag.a0 a0Var = this.f35820f;
                if (a0Var == null) {
                    imageView2.setAlpha(0.0f);
                    imageView.setAlpha(1.0f);
                } else {
                    long j = a0Var.f565a;
                    imageView2.setAlpha(1.0f);
                    imageView.setAlpha(0.0f);
                    imageView2.animate().alpha(0.0f).setDuration(j).start();
                    imageView.animate().alpha(1.0f).setDuration(j).start();
                }
                pc.l lVar = this.f35823i;
                if (lVar != null) {
                    lVar.invoke(this.j);
                }
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public d(ImageView imageView, Uri uri, pc.l<? super Uri, cc.r> lVar, ImageView imageView2, int i10, ag.a0 a0Var, ImageView imageView3, pc.l<? super Uri, cc.r> lVar2, gc.d<? super d> dVar) {
        super(2, dVar);
        this.f35808a = imageView;
        this.f35809b = uri;
        this.f35810c = lVar;
        this.f35811d = imageView2;
        this.f35812e = i10;
        this.f35813f = a0Var;
        this.f35814g = imageView3;
        this.f35815h = lVar2;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        return new d(this.f35808a, this.f35809b, this.f35810c, this.f35811d, this.f35812e, this.f35813f, this.f35814g, this.f35815h, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((d) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        cc.l.a(obj);
        ImageView imageView = this.f35808a;
        y2.d dVarA = y2.a.a(imageView.getContext());
        h3.g.a aVar = new h3.g.a(imageView.getContext());
        Uri uri = this.f35809b;
        aVar.f23766c = uri;
        aVar.d(imageView);
        aVar.b(false);
        aVar.f23768e = new a(this.f35810c, uri, this.f35811d, this.f35812e, this.f35813f, this.f35814g, imageView, this.f35815h, uri);
        dVarA.a(aVar.a());
        return cc.r.f5602a;
    }
}
