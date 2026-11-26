###### Class qe.f (qe.f)
.class public final Lqe/f;
.super Lqe/b0;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "Compressed data is corrupt"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
