###### Class q7.s (q7.s)
.class public final Lq7/s;
.super Lq7/r;


# instance fields
.field public final b:[B


# direct methods
.method public constructor <init>([B)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x19

    invoke-static {p1, v0, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-direct {p0, v0}, Lq7/r;-><init>([B)V

    iput-object p1, p0, Lq7/s;->b:[B

    return-void
.end method


# virtual methods
.method public final t1()[B
    .registers 2

    iget-object v0, p0, Lq7/s;->b:[B

    return-object v0
.end method
