###### Class c4.u (c4.u)
.class public final Lc4/u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/media/MediaCodec$CryptoException;

.field public final synthetic b:Lc4/w;


# direct methods
.method public constructor <init>(Lc4/w;Landroid/media/MediaCodec$CryptoException;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/u;->b:Lc4/w;

    iput-object p2, p0, Lc4/u;->a:Landroid/media/MediaCodec$CryptoException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lc4/u;->b:Lc4/w;

    iget-object v0, v0, Lc4/w;->n:Lc4/w$b;

    iget-object v1, p0, Lc4/u;->a:Landroid/media/MediaCodec$CryptoException;

    invoke-interface {v0, v1}, Lc4/w$b;->s(Landroid/media/MediaCodec$CryptoException;)V

    return-void
.end method
