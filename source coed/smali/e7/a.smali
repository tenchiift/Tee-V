###### Class e7.a (e7.a)
.class public final Le7/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:F

.field public final f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;IIIFLjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/a;->a:Ljava/util/ArrayList;

    iput p2, p0, Le7/a;->b:I

    iput p3, p0, Le7/a;->c:I

    iput p4, p0, Le7/a;->d:I

    iput p5, p0, Le7/a;->e:F

    iput-object p6, p0, Le7/a;->f:Ljava/lang/String;

    return-void
.end method

.method public static a(Ld7/x;)Le7/a;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x4

    :try_start_1
    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v1

    const/4 v2, 0x3

    and-int/2addr v1, v2

    add-int/lit8 v5, v1, 0x1

    if-eq v5, v2, :cond_93

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v1
    :try_end_17
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_17} :catch_99

    and-int/lit8 v1, v1, 0x1f

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1b
    sget-object v6, Ld7/c;->a:[B

    if-ge v3, v1, :cond_3a

    :try_start_1f
    invoke-virtual {p0}, Ld7/x;->v()I

    move-result v7

    iget v8, p0, Ld7/x;->b:I

    invoke-virtual {p0, v7}, Ld7/x;->B(I)V

    iget-object v9, p0, Ld7/x;->a:[B

    add-int/lit8 v10, v7, 0x4

    new-array v10, v10, [B

    invoke-static {v6, v2, v10, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v9, v8, v10, v0, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_3a
    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v3

    const/4 v7, 0x0

    :goto_3f
    if-ge v7, v3, :cond_5c

    invoke-virtual {p0}, Ld7/x;->v()I

    move-result v8

    iget v9, p0, Ld7/x;->b:I

    invoke-virtual {p0, v8}, Ld7/x;->B(I)V

    iget-object v10, p0, Ld7/x;->a:[B

    add-int/lit8 v11, v8, 0x4

    new-array v11, v11, [B

    invoke-static {v6, v2, v11, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v10, v9, v11, v0, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_3f

    :cond_5c
    if-lez v1, :cond_84

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length p0, p0

    invoke-static {v5, v0, p0}, Ld7/t;->c(I[BI)Ld7/t$b;

    move-result-object p0

    iget v0, p0, Ld7/t$b;->e:I

    iget v1, p0, Ld7/t$b;->f:I

    iget v2, p0, Ld7/t$b;->g:F

    iget v3, p0, Ld7/t$b;->a:I

    iget v6, p0, Ld7/t$b;->b:I

    iget p0, p0, Ld7/t$b;->c:I

    invoke-static {v3, v6, p0}, Ld7/c;->a(III)Ljava/lang/String;

    move-result-object p0

    move v6, v0

    move v7, v1

    move v8, v2

    :goto_82
    move-object v9, p0

    goto :goto_8d

    :cond_84
    const/4 v0, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 p0, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_82

    :goto_8d
    new-instance v3, Le7/a;

    invoke-direct/range {v3 .. v9}, Le7/a;-><init>(Ljava/util/ArrayList;IIIFLjava/lang/String;)V

    return-object v3

    :cond_93
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
    :try_end_99
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1f .. :try_end_99} :catch_99

    :catch_99
    move-exception v0

    move-object p0, v0

    const-string v0, "Error parsing AVC config"

    invoke-static {p0, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method
