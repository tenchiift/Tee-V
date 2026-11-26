###### Class f5.c (f5.c)
.class public final Lf5/c;
.super Ljava/lang/Object;


# instance fields
.field public a:[B

.field public b:[B

.field public c:[I

.field public d:[I

.field public e:I

.field public f:I

.field public g:I

.field public final h:Landroid/media/MediaCodec$CryptoInfo;

.field public final i:Lf5/c$a;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/media/MediaCodec$CryptoInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$CryptoInfo;-><init>()V

    iput-object v0, p0, Lf5/c;->h:Landroid/media/MediaCodec$CryptoInfo;

    sget v1, Ld7/j0;->a:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_16

    new-instance v1, Lf5/c$a;

    invoke-direct {v1, v0}, Lf5/c$a;-><init>(Landroid/media/MediaCodec$CryptoInfo;)V

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    iput-object v1, p0, Lf5/c;->i:Lf5/c$a;

    return-void
.end method

###### Class f5.c.a (f5.c$a)
.class public final Lf5/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/media/MediaCodec$CryptoInfo;

.field public final b:Landroid/media/MediaCodec$CryptoInfo$Pattern;


# direct methods
.method public constructor <init>(Landroid/media/MediaCodec$CryptoInfo;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf5/c$a;->a:Landroid/media/MediaCodec$CryptoInfo;

    invoke-static {}, Lf5/b;->a()Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object p1

    iput-object p1, p0, Lf5/c$a;->b:Landroid/media/MediaCodec$CryptoInfo$Pattern;

    return-void
.end method

.method public static a(Lf5/c$a;II)V
    .registers 4

    iget-object v0, p0, Lf5/c$a;->b:Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-virtual {v0, p1, p2}, Landroid/media/MediaCodec$CryptoInfo$Pattern;->set(II)V

    iget-object p1, p0, Lf5/c$a;->a:Landroid/media/MediaCodec$CryptoInfo;

    iget-object p0, p0, Lf5/c$a;->b:Landroid/media/MediaCodec$CryptoInfo$Pattern;

    invoke-virtual {p1, p0}, Landroid/media/MediaCodec$CryptoInfo;->setPattern(Landroid/media/MediaCodec$CryptoInfo$Pattern;)V

    return-void
.end method
