###### Class g6.j (g6.j)
.class public final Lg6/j;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i;


# instance fields
.field public final a:Lc7/i;

.field public final b:I

.field public final c:Lg6/w$a;

.field public final d:[B

.field public e:I


# direct methods
.method public constructor <init>(Lc7/i;ILg6/w$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    if-lez p2, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    invoke-static {v1}, Ld7/a;->b(Z)V

    iput-object p1, p0, Lg6/j;->a:Lc7/i;

    iput p2, p0, Lg6/j;->b:I

    iput-object p3, p0, Lg6/j;->c:Lg6/w$a;

    new-array p1, v0, [B

    iput-object p1, p0, Lg6/j;->d:[B

    iput p2, p0, Lg6/j;->e:I

    return-void
.end method


# virtual methods
.method public final c()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lg6/j;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lg6/j;->a:Lc7/i;

    invoke-interface {v0}, Lc7/i;->getUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public final h(Lc7/c0;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lg6/j;->a:Lc7/i;

    invoke-interface {v0, p1}, Lc7/i;->h(Lc7/c0;)V

    return-void
.end method

.method public final m(Lc7/l;)J
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final read([BII)I
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lg6/j;->e:I

    iget-object v1, p0, Lg6/j;->a:Lc7/i;

    const/4 v2, -0x1

    if-nez v0, :cond_6d

    iget-object v0, p0, Lg6/j;->d:[B

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v0, v3, v4}, Lc7/g;->read([BII)I

    move-result v5

    if-ne v5, v2, :cond_12

    goto :goto_26

    :cond_12
    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x4

    if-nez v0, :cond_1b

    goto :goto_69

    :cond_1b
    new-array v5, v0, [B

    move v6, v0

    :goto_1e
    if-lez v6, :cond_2a

    invoke-interface {v1, v5, v3, v6}, Lc7/g;->read([BII)I

    move-result v7

    if-ne v7, v2, :cond_27

    :goto_26
    return v2

    :cond_27
    add-int/2addr v3, v7

    sub-int/2addr v6, v7

    goto :goto_1e

    :cond_2a
    :goto_2a
    if-lez v0, :cond_35

    add-int/lit8 v3, v0, -0x1

    aget-byte v3, v5, v3

    if-nez v3, :cond_35

    add-int/lit8 v0, v0, -0x1

    goto :goto_2a

    :cond_35
    if-lez v0, :cond_69

    new-instance v3, Ld7/x;

    invoke-direct {v3, v5, v0}, Ld7/x;-><init>([BI)V

    iget-object v0, p0, Lg6/j;->c:Lg6/w$a;

    iget-boolean v5, v0, Lg6/w$a;->m:Z

    if-nez v5, :cond_46

    iget-wide v5, v0, Lg6/w$a;->i:J

    :goto_44
    move-wide v8, v5

    goto :goto_55

    :cond_46
    iget-object v5, v0, Lg6/w$a;->n:Lg6/w;

    sget-object v6, Lg6/w;->L:Ljava/util/Map;

    invoke-virtual {v5}, Lg6/w;->w()J

    move-result-wide v5

    iget-wide v7, v0, Lg6/w$a;->i:J

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    goto :goto_44

    :goto_55
    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v11

    iget-object v7, v0, Lg6/w$a;->l:Lg6/z;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7, v11, v3}, Lg6/z;->c(ILd7/x;)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v7 .. v13}, Ll5/w;->d(JIIILl5/w$a;)V

    iput-boolean v4, v0, Lg6/w$a;->m:Z

    :cond_69
    :goto_69
    iget v0, p0, Lg6/j;->b:I

    iput v0, p0, Lg6/j;->e:I

    :cond_6d
    iget v0, p0, Lg6/j;->e:I

    move/from16 v3, p3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    move/from16 v3, p2

    invoke-interface {v1, p1, v3, v0}, Lc7/g;->read([BII)I

    move-result p1

    if-eq p1, v2, :cond_82

    iget v0, p0, Lg6/j;->e:I

    sub-int/2addr v0, p1

    iput v0, p0, Lg6/j;->e:I

    :cond_82
    return p1
.end method
