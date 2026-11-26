###### Class v5.a (v5.a)
.class public final Lv5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Lv5/b;

.field public final b:Ld7/x;

.field public c:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv5/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv5/b;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lv5/a;->a:Lv5/b;

    new-instance v0, Ld7/x;

    const/16 v1, 0xae2

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lv5/a;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 5

    const/4 p1, 0x0

    iput-boolean p1, p0, Lv5/a;->c:Z

    iget-object p1, p0, Lv5/a;->a:Lv5/b;

    invoke-virtual {p1}, Lv5/b;->b()V

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 5

    new-instance v0, Lv5/d0$c;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lv5/d0$c;-><init>(II)V

    iget-object v1, p0, Lv5/a;->a:Lv5/b;

    invoke-virtual {v1, p1, v0}, Lv5/b;->d(Ll5/j;Lv5/d0$c;)V

    invoke-interface {p1}, Ll5/j;->e()V

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ld7/x;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    iget-object v4, v0, Ld7/x;->a:[B

    move-object v5, p1

    check-cast v5, Ll5/e;

    invoke-virtual {v5, v4, v2, v1, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->s()I

    move-result v4

    const v6, 0x494433

    const/4 v7, 0x3

    if-eq v4, v6, :cond_80

    iput v2, v5, Ll5/e;->f:I

    invoke-virtual {v5, v3, v2}, Ll5/e;->o(IZ)Z

    move v4, v3

    :goto_24
    const/4 p1, 0x0

    :goto_25
    iget-object v6, v0, Ld7/x;->a:[B

    const/4 v8, 0x6

    invoke-virtual {v5, v6, v2, v8, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v6

    const/16 v9, 0xb77

    if-eq v6, v9, :cond_45

    iput v2, v5, Ll5/e;->f:I

    add-int/lit8 v4, v4, 0x1

    sub-int p1, v4, v3

    const/16 v6, 0x2000

    if-lt p1, v6, :cond_41

    goto :goto_79

    :cond_41
    invoke-virtual {v5, v4, v2}, Ll5/e;->o(IZ)Z

    goto :goto_24

    :cond_45
    const/4 v6, 0x1

    add-int/2addr p1, v6

    const/4 v9, 0x4

    if-lt p1, v9, :cond_4b

    return v6

    :cond_4b
    iget-object v10, v0, Ld7/x;->a:[B

    array-length v11, v10

    const/4 v12, -0x1

    if-ge v11, v8, :cond_53

    const/4 v9, -0x1

    goto :goto_77

    :cond_53
    const/4 v11, 0x5

    aget-byte v11, v10, v11

    and-int/lit16 v11, v11, 0xf8

    shr-int/2addr v11, v7

    if-le v11, v1, :cond_6b

    const/4 v8, 0x2

    aget-byte v9, v10, v8

    and-int/lit8 v9, v9, 0x7

    shl-int/lit8 v9, v9, 0x8

    aget-byte v10, v10, v7

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v9, v10

    add-int/2addr v9, v6

    mul-int/lit8 v9, v9, 0x2

    goto :goto_77

    :cond_6b
    aget-byte v6, v10, v9

    and-int/lit16 v9, v6, 0xc0

    shr-int/lit8 v8, v9, 0x6

    and-int/lit8 v6, v6, 0x3f

    invoke-static {v8, v6}, Le5/b;->a(II)I

    move-result v9

    :goto_77
    if-ne v9, v12, :cond_7a

    :goto_79
    return v2

    :cond_7a
    add-int/lit8 v9, v9, -0x6

    invoke-virtual {v5, v9, v2}, Ll5/e;->o(IZ)Z

    goto :goto_25

    :cond_80
    invoke-virtual {v0, v7}, Ld7/x;->B(I)V

    invoke-virtual {v0}, Ld7/x;->p()I

    move-result v4

    add-int/lit8 v6, v4, 0xa

    add-int/2addr v3, v6

    invoke-virtual {v5, v4, v2}, Ll5/e;->o(IZ)Z

    goto/16 :goto_9
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p2, p0, Lv5/a;->b:Ld7/x;

    iget-object v0, p2, Ld7/x;->a:[B

    const/16 v1, 0xae2

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lc7/g;->read([BII)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_f

    return v0

    :cond_f
    invoke-virtual {p2, v2}, Ld7/x;->A(I)V

    invoke-virtual {p2, p1}, Ld7/x;->z(I)V

    iget-boolean p1, p0, Lv5/a;->c:Z

    iget-object v0, p0, Lv5/a;->a:Lv5/b;

    if-nez p1, :cond_24

    const-wide/16 v3, 0x0

    const/4 p1, 0x4

    invoke-virtual {v0, p1, v3, v4}, Lv5/b;->f(IJ)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/a;->c:Z

    :cond_24
    invoke-virtual {v0, p2}, Lv5/b;->c(Ld7/x;)V

    return v2
.end method

.method public final release()V
    .registers 1

    return-void
.end method
