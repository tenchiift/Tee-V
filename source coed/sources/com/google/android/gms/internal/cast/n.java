package com.google.android.gms.internal.cast;

import android.graphics.Bitmap;
import android.net.Uri;
import android.view.View;
import android.widget.ImageView;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaMetadata;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import com.google.android.gms.cast.framework.media.ImageHints;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import com.google.android.gms.common.images.WebImage;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11082b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ImageHints f11083c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Bitmap f11084d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f11085e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final k7.a f11086f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final l7.b f11087g;

    public n(ImageView imageView, ExpandedControllerActivity expandedControllerActivity, ImageHints imageHints, View view) {
        this.f11082b = imageView;
        this.f11083c = imageHints;
        this.f11085e = view;
        j7.b bVarD = j7.b.d(expandedControllerActivity);
        if (bVarD != null) {
            t7.g.b("Must be called from the main thread.");
            CastMediaOptions castMediaOptions = bVarD.f25576e.f10519f;
            this.f11086f = castMediaOptions != null ? castMediaOptions.f() : null;
        } else {
            this.f11086f = null;
        }
        this.f11087g = new l7.b(expandedControllerActivity.getApplicationContext());
    }

    @Override // m7.a
    public final void b() {
        g();
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        this.f11087g.f27504e = new m(this);
        f();
        g();
    }

    @Override // m7.a
    public final void e() {
        l7.b bVar = this.f11087g;
        bVar.b();
        bVar.f27504e = null;
        f();
        this.f28250a = null;
    }

    public final void f() {
        ImageView imageView = this.f11082b;
        View view = this.f11085e;
        if (view != null) {
            view.setVisibility(0);
            imageView.setVisibility(4);
        }
        Bitmap bitmap = this.f11084d;
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0029  */
    public final void g() {
        MediaMetadata mediaMetadata;
        List<WebImage> list;
        Uri uri;
        k7.d dVar = this.f28250a;
        if (dVar == null || !dVar.j()) {
            f();
            return;
        }
        MediaInfo mediaInfoF = dVar.f();
        Uri uri2 = null;
        if (mediaInfoF != null) {
            if (this.f11086f != null) {
                MediaMetadata mediaMetadata2 = mediaInfoF.f10400d;
                int i10 = this.f11083c.f10546a;
                WebImage webImageA = k7.a.a(mediaMetadata2);
                if (webImageA == null || (uri = webImageA.f10805b) == null) {
                    mediaMetadata = mediaInfoF.f10400d;
                    if (mediaMetadata != null && (list = mediaMetadata.f10435a) != null && list.size() > 0) {
                        uri2 = list.get(0).f10805b;
                    }
                } else {
                    uri2 = uri;
                }
            } else {
                mediaMetadata = mediaInfoF.f10400d;
                if (mediaMetadata != null) {
                    uri2 = list.get(0).f10805b;
                }
            }
        }
        if (uri2 == null) {
            f();
        } else {
            this.f11087g.a(uri2);
        }
    }
}
