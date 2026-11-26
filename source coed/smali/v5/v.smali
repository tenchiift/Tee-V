###### Class v5.v (v5.v)
.class public final Lv5/v;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ld7/g0;

.field public final b:Ld7/x;

.field public c:Z

.field public d:Z

.field public e:Z

.field public f:J

.field public g:J

.field public h:J


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/g0;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ld7/g0;-><init>(J)V

    iput-object v0, p0, Lv5/v;->a:Ld7/g0;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/v;->f:J

    iput-wide v0, p0, Lv5/v;->g:J

    iput-wide v0, p0, Lv5/v;->h:J

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lv5/v;->b:Ld7/x;

    return-void
.end method

.method public static b(I[B)I
    .registers 4

    aget-byte v0, p1, p0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p0, p0, 0x3

    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static c(Ld7/x;)J
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Ld7/x;->b:I

    invoke-virtual {v0}, Ld7/x;->a()I

    move-result v2

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v5, 0x9

    if-ge v2, v5, :cond_12

    return-wide v3

    :cond_12
    new-array v2, v5, [B

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v2, v5}, Ld7/x;->c(I[BI)V

    invoke-virtual {v0, v1}, Ld7/x;->A(I)V

    aget-byte v0, v2, v6

    and-int/lit16 v1, v0, 0xc4

    const/16 v5, 0x44

    if-eq v1, v5, :cond_24

    goto :goto_78

    :cond_24
    const/4 v1, 0x2

    aget-byte v1, v2, v1

    and-int/lit8 v5, v1, 0x4

    const/4 v6, 0x4

    if-eq v5, v6, :cond_2d

    goto :goto_78

    :cond_2d
    aget-byte v5, v2, v6

    and-int/lit8 v7, v5, 0x4

    if-eq v7, v6, :cond_34

    goto :goto_78

    :cond_34
    const/4 v6, 0x5

    aget-byte v7, v2, v6

    const/4 v8, 0x1

    and-int/2addr v7, v8

    if-eq v7, v8, :cond_3c

    goto :goto_78

    :cond_3c
    const/16 v7, 0x8

    aget-byte v7, v2, v7

    const/4 v9, 0x3

    and-int/2addr v7, v9

    if-ne v7, v9, :cond_78

    int-to-long v3, v0

    const-wide/16 v10, 0x38

    and-long/2addr v10, v3

    shr-long/2addr v10, v9

    const/16 v0, 0x1e

    shl-long/2addr v10, v0

    const-wide/16 v12, 0x3

    and-long/2addr v3, v12

    const/16 v0, 0x1c

    shl-long/2addr v3, v0

    or-long/2addr v3, v10

    aget-byte v0, v2, v8

    int-to-long v7, v0

    const-wide/16 v10, 0xff

    and-long/2addr v7, v10

    const/16 v0, 0x14

    shl-long/2addr v7, v0

    or-long/2addr v3, v7

    int-to-long v0, v1

    const-wide/16 v7, 0xf8

    and-long v14, v0, v7

    shr-long/2addr v14, v9

    const/16 v16, 0xf

    shl-long v14, v14, v16

    or-long/2addr v3, v14

    and-long/2addr v0, v12

    const/16 v12, 0xd

    shl-long/2addr v0, v12

    or-long/2addr v0, v3

    aget-byte v2, v2, v9

    int-to-long v2, v2

    and-long/2addr v2, v10

    shl-long/2addr v2, v6

    or-long/2addr v0, v2

    int-to-long v2, v5

    and-long/2addr v2, v7

    shr-long/2addr v2, v9

    or-long/2addr v0, v2

    return-wide v0

    :cond_78
    :goto_78
    return-wide v3
.end method


# virtual methods
.method public final a(Ll5/i;)V
    .registers 5

    sget-object v0, Ld7/j0;->f:[B

    iget-object v1, p0, Lv5/v;->b:Ld7/x;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, v0

    invoke-virtual {v1, v2, v0}, Ld7/x;->y(I[B)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lv5/v;->c:Z

    invoke-interface {p1}, Ll5/i;->d()V

    return-void
.end method
