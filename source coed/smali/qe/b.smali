###### Class qe.b (qe.b)
.class public final Lqe/b;
.super Ljava/lang/Object;

# interfaces
.implements Lqe/l;
.implements Lqe/k;


# instance fields
.field public final a:J

.field public final b:I


# direct methods
.method public constructor <init>(J[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lqe/b;->a:J

    array-length p1, p3

    const/4 p2, 0x0

    if-nez p1, :cond_c

    iput p2, p0, Lqe/b;->b:I

    return-void

    :cond_c
    array-length p1, p3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_21

    const/4 p1, 0x0

    :goto_11
    if-ge p2, v0, :cond_1e

    aget-byte v1, p3, p2

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v2, p2, 0x8

    shl-int/2addr v1, v2

    or-int/2addr p1, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_11

    :cond_1e
    iput p1, p0, Lqe/b;->b:I

    return-void

    :cond_21
    new-instance p1, Lqe/y;

    const-string p2, "Unsupported BCJ filter properties"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final b()I
    .registers 2

    sget v0, Lqe/v;->j:I

    const/4 v0, 0x5

    return v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d(Ljava/io/InputStream;Lqe/a;)Ljava/io/InputStream;
    .registers 8

    const-wide/16 v0, 0x4

    iget p2, p0, Lqe/b;->b:I

    iget-wide v2, p0, Lqe/b;->a:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_17

    new-instance v0, Lye/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    iput v1, v0, Lye/g;->b:I

    add-int/lit8 p2, p2, 0x5

    iput p2, v0, Lye/g;->a:I

    goto :goto_7e

    :cond_17
    const-wide/16 v0, 0x5

    cmp-long v4, v2, v0

    if-nez v4, :cond_25

    new-instance v0, Lc4/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lc4/c;->a:I

    goto :goto_7e

    :cond_25
    const-wide/16 v0, 0x6

    cmp-long v4, v2, v0

    if-nez v4, :cond_33

    new-instance v0, Lye/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lye/d;->a:I

    goto :goto_7e

    :cond_33
    const-wide/16 v0, 0x7

    cmp-long v4, v2, v0

    if-nez v4, :cond_43

    new-instance v0, Lye/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p2, p2, 0x8

    iput p2, v0, Lye/b;->a:I

    goto :goto_7e

    :cond_43
    const-wide/16 v0, 0x8

    cmp-long v4, v2, v0

    if-nez v4, :cond_53

    new-instance v0, Lye/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p2, p2, 0x4

    iput p2, v0, Lye/c;->a:I

    goto :goto_7e

    :cond_53
    const-wide/16 v0, 0x9

    cmp-long v4, v2, v0

    if-nez v4, :cond_61

    new-instance v0, Lye/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lye/e;->a:I

    goto :goto_7e

    :cond_61
    const-wide/16 v0, 0xa

    cmp-long v4, v2, v0

    if-nez v4, :cond_6f

    new-instance v0, Lye/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lye/a;->a:I

    goto :goto_7e

    :cond_6f
    const-wide/16 v0, 0xb

    cmp-long v4, v2, v0

    if-nez v4, :cond_7d

    new-instance v0, Lwe/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput p2, v0, Lwe/g;->a:I

    goto :goto_7e

    :cond_7d
    const/4 v0, 0x0

    :goto_7e
    new-instance p2, Lqe/v;

    invoke-direct {p2, p1, v0}, Lqe/v;-><init>(Ljava/io/InputStream;Lye/f;)V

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
