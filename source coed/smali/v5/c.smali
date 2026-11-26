###### Class v5.c (v5.c)
.class public final Lv5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Lv5/d;

.field public final b:Ld7/x;

.field public c:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv5/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv5/d;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lv5/c;->a:Lv5/d;

    new-instance v0, Ld7/x;

    const/16 v1, 0x4000

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lv5/c;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 5

    const/4 p1, 0x0

    iput-boolean p1, p0, Lv5/c;->c:Z

    iget-object p1, p0, Lv5/c;->a:Lv5/d;

    invoke-virtual {p1}, Lv5/d;->b()V

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 5

    new-instance v0, Lv5/d0$c;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lv5/d0$c;-><init>(II)V

    iget-object v1, p0, Lv5/c;->a:Lv5/d;

    invoke-virtual {v1, p1, v0}, Lv5/d;->d(Ll5/j;Lv5/d0$c;)V

    invoke-interface {p1}, Ll5/j;->e()V

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    invoke-interface {p1, v0}, Ll5/j;->a(Ll5/u;)V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 16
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

    if-eq v4, v6, :cond_8f

    iput v2, v5, Ll5/e;->f:I

    invoke-virtual {v5, v3, v2}, Ll5/e;->o(IZ)Z

    move v1, v3

    :goto_24
    const/4 p1, 0x0

    :goto_25
    iget-object v4, v0, Ld7/x;->a:[B

    const/4 v6, 0x7

    invoke-virtual {v5, v4, v2, v6, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v4

    const v8, 0xac40

    const v9, 0xac41

    if-eq v4, v8, :cond_4b

    if-eq v4, v9, :cond_4b

    iput v2, v5, Ll5/e;->f:I

    add-int/lit8 v1, v1, 0x1

    sub-int p1, v1, v3

    const/16 v4, 0x2000

    if-lt p1, v4, :cond_47

    goto :goto_88

    :cond_47
    invoke-virtual {v5, v1, v2}, Ll5/e;->o(IZ)Z

    goto :goto_24

    :cond_4b
    const/4 v8, 0x1

    add-int/2addr p1, v8

    const/4 v10, 0x4

    if-lt p1, v10, :cond_51

    return v8

    :cond_51
    iget-object v8, v0, Ld7/x;->a:[B

    array-length v11, v8

    const/4 v12, -0x1

    if-ge v11, v6, :cond_59

    const/4 v11, -0x1

    goto :goto_86

    :cond_59
    const/4 v11, 0x2

    aget-byte v11, v8, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    aget-byte v13, v8, v7

    and-int/lit16 v13, v13, 0xff

    or-int/2addr v11, v13

    const v13, 0xffff

    if-ne v11, v13, :cond_80

    aget-byte v10, v8, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x10

    const/4 v11, 0x5

    aget-byte v11, v8, v11

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    or-int/2addr v10, v11

    const/4 v11, 0x6

    aget-byte v8, v8, v11

    and-int/lit16 v8, v8, 0xff

    or-int v11, v10, v8

    goto :goto_81

    :cond_80
    const/4 v6, 0x4

    :goto_81
    if-ne v4, v9, :cond_85

    add-int/lit8 v6, v6, 0x2

    :cond_85
    add-int/2addr v11, v6

    :goto_86
    if-ne v11, v12, :cond_89

    :goto_88
    return v2

    :cond_89
    add-int/lit8 v11, v11, -0x7

    invoke-virtual {v5, v11, v2}, Ll5/e;->o(IZ)Z

    goto :goto_25

    :cond_8f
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

    iget-object p2, p0, Lv5/c;->b:Ld7/x;

    iget-object v0, p2, Ld7/x;->a:[B

    const/16 v1, 0x4000

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2, v1}, Lc7/g;->read([BII)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_f

    return v0

    :cond_f
    invoke-virtual {p2, v2}, Ld7/x;->A(I)V

    invoke-virtual {p2, p1}, Ld7/x;->z(I)V

    iget-boolean p1, p0, Lv5/c;->c:Z

    iget-object v0, p0, Lv5/c;->a:Lv5/d;

    if-nez p1, :cond_24

    const-wide/16 v3, 0x0

    const/4 p1, 0x4

    invoke-virtual {v0, p1, v3, v4}, Lv5/d;->f(IJ)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/c;->c:Z

    :cond_24
    invoke-virtual {v0, p2}, Lv5/d;->c(Ld7/x;)V

    return v2
.end method

.method public final release()V
    .registers 1

    return-void
.end method
