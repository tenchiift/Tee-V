###### Class v5.a0 (v5.a0)
.class public final Lv5/a0;
.super Ll5/a;

###### Class v5.a0.a (v5.a0$a)
.class public final Lv5/a0$a;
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

.field public final c:I


# direct methods
.method public constructor <init>(ILd7/g0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv5/a0$a;->c:I

    iput-object p2, p0, Lv5/a0$a;->a:Ld7/g0;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/a0$a;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;J)Ll5/a$e;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    const v1, 0x1b8a0

    int-to-long v1, v1

    invoke-interface/range {p1 .. p1}, Ll5/i;->getLength()J

    move-result-wide v3

    sub-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    iget-object v1, v0, Lv5/a0$a;->b:Ld7/x;

    invoke-virtual {v1, v2}, Ld7/x;->x(I)V

    iget-object v3, v1, Ld7/x;->a:[B

    const/4 v4, 0x0

    move-object/from16 v7, p1

    invoke-interface {v7, v4, v3, v2}, Ll5/i;->f(I[BI)V

    iget v2, v1, Ld7/x;->c:I

    const-wide/16 v3, -0x1

    move-wide v9, v3

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    :goto_2b
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v11

    const/16 v12, 0xbc

    if-lt v11, v12, :cond_9d

    iget-object v11, v1, Ld7/x;->a:[B

    iget v12, v1, Ld7/x;->b:I

    :goto_37
    if-ge v12, v2, :cond_47

    aget-byte v15, v11, v12

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v7, 0x47

    if-eq v15, v7, :cond_4c

    add-int/lit8 v12, v12, 0x1

    goto :goto_37

    :cond_47
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :cond_4c
    add-int/lit16 v7, v12, 0xbc

    if-le v7, v2, :cond_51

    goto :goto_a2

    :cond_51
    iget v3, v0, Lv5/a0$a;->c:I

    invoke-static {v1, v12, v3}, Lnc/f;->b(Ld7/x;II)J

    move-result-wide v3

    cmp-long v8, v3, v16

    if-eqz v8, :cond_98

    iget-object v8, v0, Lv5/a0$a;->a:Ld7/g0;

    invoke-virtual {v8, v3, v4}, Ld7/g0;->b(J)J

    move-result-wide v3

    cmp-long v8, v3, p2

    if-lez v8, :cond_7e

    cmp-long v1, v13, v16

    if-nez v1, :cond_70

    new-instance v1, Ll5/a$e;

    const/4 v2, -0x1

    invoke-direct/range {v1 .. v6}, Ll5/a$e;-><init>(IJJ)V

    return-object v1

    :cond_70
    add-long v15, v5, v9

    new-instance v11, Ll5/a$e;

    const/4 v12, 0x0

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v11 .. v16}, Ll5/a$e;-><init>(IJJ)V

    return-object v11

    :cond_7e
    const-wide/32 v8, 0x186a0

    add-long/2addr v8, v3

    cmp-long v10, v8, p2

    if-lez v10, :cond_95

    int-to-long v1, v12

    add-long v11, v5, v1

    new-instance v7, Ll5/a$e;

    const/4 v8, 0x0

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct/range {v7 .. v12}, Ll5/a$e;-><init>(IJJ)V

    return-object v7

    :cond_95
    int-to-long v8, v12

    move-wide v13, v3

    move-wide v9, v8

    :cond_98
    invoke-virtual {v1, v7}, Ld7/x;->A(I)V

    int-to-long v3, v7

    goto :goto_2b

    :cond_9d
    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :goto_a2
    cmp-long v1, v13, v16

    if-eqz v1, :cond_af

    add-long v15, v5, v3

    new-instance v11, Ll5/a$e;

    const/4 v12, -0x2

    invoke-direct/range {v11 .. v16}, Ll5/a$e;-><init>(IJJ)V

    return-object v11

    :cond_af
    sget-object v1, Ll5/a$e;->d:Ll5/a$e;

    return-object v1
.end method

.method public final b()V
    .registers 4

    sget-object v0, Ld7/j0;->f:[B

    iget-object v1, p0, Lv5/a0$a;->b:Ld7/x;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v2, v0

    invoke-virtual {v1, v2, v0}, Ld7/x;->y(I[B)V

    return-void
.end method
