###### Class qe.i (qe.i)
.class public final Lqe/i;
.super Ljava/lang/Object;

# interfaces
.implements Lqe/l;
.implements Lqe/k;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>([B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    const/4 v0, 0x0

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    add-int/2addr p1, v1

    iput p1, p0, Lqe/i;->a:I

    return-void

    :cond_10
    new-instance p1, Lqe/y;

    const-string v0, "Unsupported Delta filter properties"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final b()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d(Ljava/io/InputStream;Lqe/a;)Ljava/io/InputStream;
    .registers 4

    new-instance p2, Lqe/j;

    iget v0, p0, Lqe/i;->a:I

    invoke-direct {p2, p1, v0}, Lqe/j;-><init>(Ljava/io/InputStream;I)V

    return-object p2
.end method

.method public final e()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final f()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
