###### Class c4.d (c4.d)
.class public final Lc4/d;
.super Ljava/lang/Object;


# instance fields
.field public a:[B

.field public b:[I

.field public c:[I

.field public final d:Landroid/media/MediaCodec$CryptoInfo;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lb5/r;->a:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_f

    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iput-object v0, p0, Lc4/d;->d:Landroid/media/MediaCodec$CryptoInfo;

    return-void
.end method
