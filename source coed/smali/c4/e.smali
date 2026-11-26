###### Class c4.e (c4.e)
.class public final Lc4/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Landroid/media/MediaCodecInfo$CodecCapabilities;

.field public final c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/e;->a:Ljava/lang/String;

    iput-object p2, p0, Lc4/e;->b:Landroid/media/MediaCodecInfo$CodecCapabilities;

    if-eqz p2, :cond_19

    sget p1, Lb5/r;->a:I

    const/16 v0, 0x13

    if-lt p1, v0, :cond_19

    const-string p1, "adaptive-playback"

    invoke-virtual {p2, p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    iput-boolean p1, p0, Lc4/e;->c:Z

    return-void
.end method
