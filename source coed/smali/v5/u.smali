###### Class v5.u (v5.u)
.class public final Lv5/u;
.super Ll5/a;


# direct methods
.method public static d(I[B)I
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

###### Class v5.u.a (v5.u$a)
.class public final Lv5/u$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/a$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ld7/g0;

.field public final b:Ld7/x;


# direct methods
.method public constructor <init>(Ld7/g0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/u$a;->a:Ld7/g0;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/u$a;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;J)Ll5/a$e;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    invoke-interface/range {p1 .. p1}, Ll5/i;->getLength()J

    move-result-wide v1

    sub-long/2addr v1, v5

    const-wide/16 v3, 0x4e20

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    iget-object v1, v0, Lv5/u$a;->b:Ld7/x;

    invoke-virtual {v1, v2}, Ld7/x;->x(I)V

    iget-object v3, v1, Ld7/x;->a:[B

    const/4 v4, 0x0

    move-object/from16 v7, p1

    invoke-interface {v7, v4, v3, v2}, Ll5/i;->f(I[BI)V

    const/4 v2, -0x1

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v10, v3

    const/4 v7, -0x1

    :goto_27
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    const/4 v9, 0x4

    if-lt v8, v9, :cond_11c

    iget-object v8, v1, Ld7/x;->a:[B

    iget v12, v1, Ld7/x;->b:I

    invoke-static {v12, v8}, Lv5/u;->d(I[B)I

    move-result v8

    const/4 v12, 0x1

    const/16 v13, 0x1ba

    if-eq v8, v13, :cond_3f

    invoke-virtual {v1, v12}, Ld7/x;->B(I)V

    goto :goto_27

    :cond_3f
    invoke-virtual {v1, v9}, Ld7/x;->B(I)V

    invoke-static {v1}, Lv5/v;->c(Ld7/x;)J

    move-result-wide v14

    cmp-long v2, v14, v3

    if-eqz v2, :cond_8e

    iget-object v2, v0, Lv5/u$a;->a:Ld7/g0;

    invoke-virtual {v2, v14, v15}, Ld7/g0;->b(J)J

    move-result-wide v14

    cmp-long v2, v14, p2

    if-lez v2, :cond_6f

    cmp-long v1, v10, v3

    if-nez v1, :cond_60

    new-instance v1, Ll5/a$e;

    const/4 v2, -0x1

    move-wide v3, v14

    invoke-direct/range {v1 .. v6}, Ll5/a$e;-><init>(IJJ)V

    return-object v1

    :cond_60
    int-to-long v1, v7

    add-long v11, v5, v1

    new-instance v7, Ll5/a$e;

    const/4 v8, 0x0

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v7 .. v12}, Ll5/a$e;-><init>(IJJ)V

    return-object v7

    :cond_6f
    move-wide v7, v14

    const-wide/32 v10, 0x186a0

    add-long v14, v7, v10

    cmp-long v2, v14, p2

    if-lez v2, :cond_8a

    iget v1, v1, Ld7/x;->b:I

    int-to-long v1, v1

    add-long v11, v5, v1

    new-instance v7, Ll5/a$e;

    const/4 v8, 0x0

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v7 .. v12}, Ll5/a$e;-><init>(IJJ)V

    return-object v7

    :cond_8a
    iget v2, v1, Ld7/x;->b:I

    move-wide v10, v7

    move v7, v2

    :cond_8e
    iget v2, v1, Ld7/x;->c:I

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    const/16 v14, 0xa

    if-ge v8, v14, :cond_9d

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    goto/16 :goto_118

    :cond_9d
    const/16 v8, 0x9

    invoke-virtual {v1, v8}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v8

    and-int/lit8 v8, v8, 0x7

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v14

    if-ge v14, v8, :cond_b2

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    goto :goto_118

    :cond_b2
    invoke-virtual {v1, v8}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    if-ge v8, v9, :cond_bf

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    goto :goto_118

    :cond_bf
    iget-object v8, v1, Ld7/x;->a:[B

    iget v14, v1, Ld7/x;->b:I

    invoke-static {v14, v8}, Lv5/u;->d(I[B)I

    move-result v8

    const/16 v14, 0x1bb

    if-ne v8, v14, :cond_df

    invoke-virtual {v1, v9}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v14

    if-ge v14, v8, :cond_dc

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    goto :goto_118

    :cond_dc
    invoke-virtual {v1, v8}, Ld7/x;->B(I)V

    :cond_df
    :goto_df
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    if-lt v8, v9, :cond_118

    iget-object v8, v1, Ld7/x;->a:[B

    iget v14, v1, Ld7/x;->b:I

    invoke-static {v14, v8}, Lv5/u;->d(I[B)I

    move-result v8

    if-eq v8, v13, :cond_118

    const/16 v14, 0x1b9

    if-ne v8, v14, :cond_f4

    goto :goto_118

    :cond_f4
    ushr-int/lit8 v8, v8, 0x8

    if-eq v8, v12, :cond_f9

    goto :goto_118

    :cond_f9
    invoke-virtual {v1, v9}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v8

    const/4 v14, 0x2

    if-ge v8, v14, :cond_107

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    goto :goto_118

    :cond_107
    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v8

    iget v14, v1, Ld7/x;->c:I

    iget v15, v1, Ld7/x;->b:I

    add-int/2addr v15, v8

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {v1, v8}, Ld7/x;->A(I)V

    goto :goto_df

    :cond_118
    :goto_118
    iget v2, v1, Ld7/x;->b:I

    goto/16 :goto_27

    :cond_11c
    cmp-long v1, v10, v3

    if-eqz v1, :cond_12a

    int-to-long v1, v2

    add-long v12, v5, v1

    new-instance v8, Ll5/a$e;

    const/4 v9, -0x2

    invoke-direct/range {v8 .. v13}, Ll5/a$e;-><init>(IJJ)V

    return-object v8

    :cond_12a
    sget-object v1, Ll5/a$e;->d:Ll5/a$e;

    return-object v1
.end method

.method public final b()V
    .registers 4

    sget-object v0, Ld7/j0;->f:[B

    iget-object v1, p0, Lv5/u$a;->b:Ld7/x;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, v0

    invoke-virtual {v1, v2, v0}, Ld7/x;->y(I[B)V

    return-void
.end method
