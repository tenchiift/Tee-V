package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.Surface;
import android.view.TextureView;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.splash.R;

/* JADX INFO: loaded from: classes3.dex */
public class TextureGlVideoView extends BaseGlVideoView {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final int f20767q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private SurfaceTexture f20768r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20769s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Surface f20770t;

    public TextureGlVideoView(Context context) {
        super(context);
        this.f20767q = hashCode();
        this.f20769s = false;
    }

    public TextureGlVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20767q = hashCode();
        this.f20769s = false;
    }

    public TextureGlVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20767q = hashCode();
        this.f20769s = false;
    }

    private void i() {
        Surface surface = this.f20770t;
        if (surface != null) {
            surface.release();
            this.f20770t = null;
        }
        SurfaceTexture surfaceTexture = this.f20768r;
        if (surfaceTexture != null) {
            surfaceTexture.release();
            this.f20768r = null;
        }
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView
    public void Code(Context context) {
        LayoutInflater.from(context).inflate(R.layout.hiad_view_video, this);
        TextureView textureView = (TextureView) findViewById(R.id.hiad_id_video_texture_view);
        this.f20406b = textureView;
        textureView.setSurfaceTextureListener(this);
    }

    @Override // com.huawei.openalliance.ad.views.BaseGlVideoView
    public String getLogTag() {
        return "TextureGlVideoView" + this.f20767q;
    }

    public boolean h() {
        return this.f20769s;
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        ex.V(getLogTag(), "onAttachedToWindow");
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ex.V(getLogTag(), "onDetachedFromWindow");
        i();
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i10, int i11) {
        this.f20769s = true;
        i();
        this.f20768r = surfaceTexture;
        Surface surface = new Surface(surfaceTexture);
        this.f20770t = surface;
        Code(surface);
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        this.f20769s = false;
        i();
        return true;
    }

    @Override // com.huawei.openalliance.ad.views.BaseVideoView, android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i10, int i11) {
        V(i10, i11);
    }
}
