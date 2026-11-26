###### Class qe.p (qe.p)
.class public final Lqe/p;
.super Lk7/c;


# instance fields
.field public final a:Lqe/r;

.field public final b:[B


# direct methods
.method public constructor <init>(Lqe/r;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v1, v0, [B

    iput-object v1, p0, Lqe/p;->b:[B

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, p1, Lqe/r;->d:I

    const/4 v3, 0x0

    if-nez v2, :cond_13

    aput-byte v3, v1, v3

    goto :goto_25

    :cond_13
    iget v2, p1, Lqe/r;->a:I

    const/16 v4, 0x1000

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int/2addr v2, v0

    invoke-static {v2}, Lwe/c;->e(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x17

    int-to-byte v0, v0

    aput-byte v0, v1, v3

    :goto_25
    invoke-virtual {p1}, Lqe/r;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lqe/r;

    iput-object p1, p0, Lqe/p;->a:Lqe/r;

    return-void
.end method
