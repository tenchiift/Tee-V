###### Class x5.d (x5.d)
.class public Lx5/d;
.super Lf5/f;


# instance fields
.field public final a:Lx5/e;


# direct methods
.method public constructor <init>(Ljava/lang/IllegalStateException;Lx5/e;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Decoder failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_b

    const/4 v1, 0x0

    goto :goto_d

    :cond_b
    iget-object v1, p2, Lx5/e;->a:Ljava/lang/String;

    :goto_d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lf5/f;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p2, p0, Lx5/d;->a:Lx5/e;

    sget p2, Ld7/j0;->a:I

    const/16 v0, 0x15

    if-lt p2, v0, :cond_28

    instance-of p2, p1, Landroid/media/MediaCodec$CodecException;

    if-eqz p2, :cond_28

    check-cast p1, Landroid/media/MediaCodec$CodecException;

    invoke-virtual {p1}, Landroid/media/MediaCodec$CodecException;->getDiagnosticInfo()Ljava/lang/String;

    :cond_28
    return-void
.end method
