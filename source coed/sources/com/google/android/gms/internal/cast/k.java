package com.google.android.gms.internal.cast;

import android.widget.ImageView;
import com.google.android.gms.cast.MediaInfo;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class k extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11042b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f11043c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f11044d;

    public k(ImageView imageView, ExpandedControllerActivity expandedControllerActivity) {
        this.f11042b = imageView;
        this.f11043c = expandedControllerActivity.getString(R.string.cast_closed_captions);
        this.f11044d = expandedControllerActivity.getString(R.string.cast_closed_captions_unavailable);
        imageView.setEnabled(false);
    }

    @Override // m7.a
    public final void b() {
        f();
    }

    @Override // m7.a
    public final void c() {
        this.f11042b.setEnabled(false);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        this.f11042b.setEnabled(true);
        f();
    }

    @Override // m7.a
    public final void e() {
        this.f11042b.setEnabled(false);
        this.f28250a = null;
    }

    public final void f() {
        MediaInfo mediaInfoF;
        List<MediaTrack> list;
        k7.d dVar = this.f28250a;
        ImageView imageView = this.f11042b;
        if (dVar != null && dVar.j() && (mediaInfoF = dVar.f()) != null && (list = mediaInfoF.f10402f) != null && !list.isEmpty()) {
            Iterator<MediaTrack> it = list.iterator();
            int i10 = 0;
            while (true) {
                if (it.hasNext()) {
                    int i11 = it.next().f10485b;
                    if (i11 == 2) {
                        i10++;
                        if (i10 > 1) {
                            break;
                        }
                    } else if (i11 == 1) {
                        break;
                    }
                }
            }
            if (!dVar.p()) {
                imageView.setEnabled(true);
                imageView.setContentDescription(this.f11043c);
                return;
            }
        }
        imageView.setEnabled(false);
        imageView.setContentDescription(this.f11044d);
    }
}
