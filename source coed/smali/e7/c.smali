###### Class e7.c (e7.c)
.class public final Le7/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field public final b:I

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/List;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/c;->a:Ljava/util/List;

    iput p2, p0, Le7/c;->b:I

    iput-object p3, p0, Le7/c;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Ld7/x;)Le7/c;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, 0x15

    :try_start_4
    invoke-virtual {v0, v1}, Ld7/x;->B(I)V

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v2

    iget v3, v0, Ld7/x;->b:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_16
    const/4 v7, 0x1

    if-ge v5, v2, :cond_33

    invoke-virtual {v0, v7}, Ld7/x;->B(I)V

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v7

    const/4 v8, 0x0

    :goto_21
    if-ge v8, v7, :cond_30

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v9

    add-int/lit8 v10, v9, 0x4

    add-int/2addr v6, v10

    invoke-virtual {v0, v9}, Ld7/x;->B(I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_21

    :cond_30
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    :cond_33
    invoke-virtual {v0, v3}, Ld7/x;->A(I)V

    new-array v3, v6, [B

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_3b
    if-ge v8, v2, :cond_79

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v11

    and-int/lit8 v11, v11, 0x7f

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v12

    const/4 v13, 0x0

    :goto_48
    if-ge v13, v12, :cond_76

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v14

    sget-object v15, Ld7/t;->a:[B

    const/4 v5, 0x4

    invoke-static {v15, v4, v3, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v10, v10, 0x4

    iget-object v5, v0, Ld7/x;->a:[B

    iget v15, v0, Ld7/x;->b:I

    invoke-static {v5, v15, v3, v10, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v5, 0x21

    if-ne v11, v5, :cond_6f

    if-nez v13, :cond_6f

    new-instance v5, Lb5/l;

    add-int v9, v10, v14

    invoke-direct {v5, v3, v10, v9}, Lb5/l;-><init>([BII)V

    invoke-static {v5}, Ld7/c;->b(Lb5/l;)Ljava/lang/String;

    move-result-object v5

    move-object v9, v5

    :cond_6f
    add-int/2addr v10, v14

    invoke-virtual {v0, v14}, Ld7/x;->B(I)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_48

    :cond_76
    add-int/lit8 v8, v8, 0x1

    goto :goto_3b

    :cond_79
    if-nez v6, :cond_7d

    const/4 v5, 0x0

    goto :goto_81

    :cond_7d
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :goto_81
    new-instance v0, Le7/c;

    add-int/2addr v1, v7

    invoke-direct {v0, v5, v1, v9}, Le7/c;-><init>(Ljava/util/List;ILjava/lang/String;)V
    :try_end_87
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_87} :catch_88

    return-object v0

    :catch_88
    move-exception v0

    const-string v1, "Error parsing HEVC config"

    invoke-static {v0, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
.end method
