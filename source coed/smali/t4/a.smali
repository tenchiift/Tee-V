###### Class t4.a (t4.a)
.class public final Lt4/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Landroid/content/Context;

.field public final c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/a;->b:Landroid/content/Context;

    iput p3, p0, Lt4/a;->a:I

    iput-boolean p2, p0, Lt4/a;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Lt4/c;Lt4/b;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v2, Lt4/b;->j:Ljava/util/ArrayList;

    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_a
    iget-object v5, v1, Lt4/c;->c:[Lt4/c$b;

    iget-object v11, v1, Lt4/c;->c:[Lt4/c$b;

    array-length v6, v5

    if-ge v7, v6, :cond_c8

    aget-object v5, v5, v7

    iget-object v6, v5, Lt4/c$b;->c:[Lt4/c$c;

    iget v5, v5, Lt4/c$b;->a:I

    iget v8, v0, Lt4/a;->a:I

    if-ne v5, v8, :cond_c1

    const/4 v5, 0x1

    if-ne v8, v5, :cond_a6

    iget-boolean v8, v0, Lt4/a;->c:Z

    if-eqz v8, :cond_2e

    iget-object v8, v0, Lt4/a;->b:Landroid/content/Context;

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v8, v6, v4}, Le4/u;->a(Landroid/content/Context;Ljava/util/List;Z)[I

    move-result-object v6

    move-object v12, v6

    goto :goto_3c

    :cond_2e
    array-length v6, v6

    sget v8, Lb5/r;->a:I

    new-array v8, v6, [I

    const/4 v9, 0x0

    :goto_34
    if-ge v9, v6, :cond_3b

    aput v9, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_34

    :cond_3b
    move-object v12, v8

    :goto_3c
    array-length v13, v12

    if-le v13, v5, :cond_8a

    iget-object v5, v2, Lt4/b;->h:Le4/p;

    if-nez v5, :cond_44

    goto :goto_8a

    :cond_44
    aget-object v5, v11, v7

    array-length v6, v12

    new-array v8, v6, [Le4/o;

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v14, -0x1

    const/4 v15, 0x0

    :goto_4d
    if-ge v15, v6, :cond_74

    aget v4, v12, v15

    iget-object v0, v5, Lt4/c$b;->c:[Lt4/c$c;

    aget-object v0, v0, v4

    iget-object v0, v0, Lt4/c$c;->a:Le4/o;

    aput-object v0, v8, v15

    invoke-virtual {v2, v1, v7, v4}, Lt4/b;->g(Lt4/c;II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    iget v4, v0, Lcom/google/android/exoplayer/MediaFormat;->i:I

    if-eqz v9, :cond_63

    if-le v4, v14, :cond_64

    :cond_63
    move-object v9, v0

    :cond_64
    iget v0, v0, Lcom/google/android/exoplayer/MediaFormat;->h:I

    invoke-static {v10, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v14, v4}, Ljava/lang/Math;->max(II)I

    move-result v14

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    const/4 v4, 0x0

    goto :goto_4d

    :cond_74
    new-instance v0, Le4/o$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v8, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    invoke-virtual {v9}, Lcom/google/android/exoplayer/MediaFormat;->a()Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v6

    new-instance v5, Lt4/b$a;

    move v9, v10

    move v10, v14

    invoke-direct/range {v5 .. v10}, Lt4/b$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;I[Le4/o;II)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8a
    :goto_8a
    const/4 v0, 0x0

    :goto_8b
    if-ge v0, v13, :cond_c1

    aget v4, v12, v0

    invoke-virtual {v2, v1, v7, v4}, Lt4/b;->g(Lt4/c;II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v5

    aget-object v6, v11, v7

    iget-object v6, v6, Lt4/c$b;->c:[Lt4/c$c;

    aget-object v4, v6, v4

    iget-object v4, v4, Lt4/c$c;->a:Le4/o;

    new-instance v6, Lt4/b$a;

    invoke-direct {v6, v5, v7, v4}, Lt4/b$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;ILe4/o;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_8b

    :cond_a6
    const/4 v0, 0x0

    :goto_a7
    array-length v4, v6

    if-ge v0, v4, :cond_c1

    invoke-virtual {v2, v1, v7, v0}, Lt4/b;->g(Lt4/c;II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v4

    aget-object v5, v11, v7

    iget-object v5, v5, Lt4/c$b;->c:[Lt4/c$c;

    aget-object v5, v5, v0

    iget-object v5, v5, Lt4/c$c;->a:Le4/o;

    new-instance v8, Lt4/b$a;

    invoke-direct {v8, v4, v7, v5}, Lt4/b$a;-><init>(Lcom/google/android/exoplayer/MediaFormat;ILe4/o;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_a7

    :cond_c1
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    const/4 v4, 0x0

    goto/16 :goto_a

    :cond_c8
    return-void
.end method
