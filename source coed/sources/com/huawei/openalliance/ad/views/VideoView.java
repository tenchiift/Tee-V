package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.Surface;
import android.view.TextureView;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.ex;

/* JADX INFO: loaded from: classes3.dex */
public class VideoView extends BaseVideoView {
    private static final String Code = "VideoView";

    public VideoView(Context context) {
        super(context);
    }

    public VideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public VideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView
    public void B() {
        super.B();
        Surface surface = this.f20411g;
        if (surface != null) {
            surface.release();
        }
        this.f20411g = null;
        this.f20412h = null;
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView
    public void Code(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_view_video, this);
        TextureView textureView = (TextureView) findViewById(R.id.hiad_id_video_texture_view);
        this.f20406b = textureView;
        textureView.setSurfaceTextureListener(this);
    }

    public Bitmap getSurfaceBitmap() {
        return this.f20406b.getBitmap();
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        S();
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i10, int i11) {
        ex.V(Code, "onSurfaceTextureAvailable width: %d height: %d", Integer.valueOf(i10), Integer.valueOf(i11));
        this.f20408d = true;
        Surface surface = this.f20411g;
        if (surface == null || this.f20412h != surfaceTexture) {
            if (surface != null) {
                ex.V(Code, "release old surface when onSurfaceTextureAvailable");
                this.f20411g.release();
            }
            if (this.f20412h != null) {
                ex.V(Code, "release old SurfaceTexture when onSurfaceTextureAvailable");
                this.f20412h.release();
            }
            Surface surface2 = new Surface(surfaceTexture);
            this.f20411g = surface2;
            this.f20409e.Code(surface2);
            this.f20412h = surfaceTexture;
        }
        if (this.f20415l == null) {
            BaseVideoView.h hVar = new BaseVideoView.h(this.f20418o);
            this.f20415l = hVar;
            this.f20409e.Code(hVar);
        }
        if (this.f20407c) {
            Code(this.f20413i);
        }
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        ex.V(Code, "onSurfaceTextureDestroyed");
        this.f20408d = false;
        if (this.f20414k) {
            L();
        }
        d();
        if (this.f20411g != null) {
            ex.V(Code, "release old surface when onSurfaceTextureDestroyed");
            this.f20411g.release();
            this.f20411g = null;
        }
        if (this.f20412h == null) {
            return true;
        }
        ex.V(Code, "release old surfaceTexture when onSurfaceTextureDestroyed");
        this.f20412h.release();
        this.f20412h = null;
        return true;
    }
}
