###### Class f4.d (f4.d)
.class public final Lf4/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Landroid/content/Context;

.field public final c:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Lf4/d;->a:I

    iput-object p1, p0, Lf4/d;->b:Landroid/content/Context;

    iput-boolean p2, p0, Lf4/d;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Lg4/d;Lf4/b;)V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lg4/d;->b(I)Lg4/f;

    move-result-object v4

    const/4 v7, 0x0

    :goto_c
    iget-object v5, v4, Lg4/f;->b:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v7, v5, :cond_ff

    iget-object v5, v4, Lg4/f;->b:Ljava/util/List;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg4/a;

    iget v6, v5, Lg4/a;->a:I

    iget-object v5, v5, Lg4/a;->b:Ljava/util/List;

    iget v8, v0, Lf4/d;->a:I

    if-ne v6, v8, :cond_f4

    if-nez v8, :cond_e5

    iget-boolean v6, v0, Lf4/d;->c:Z

    if-eqz v6, :cond_32

    iget-object v6, v0, Lf4/d;->b:Landroid/content/Context;

    invoke-static {v6, v5, v3}, Le4/u;->a(Landroid/content/Context;Ljava/util/List;Z)[I

    move-result-object v5

    move-object v11, v5

    goto :goto_43

    :cond_32
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sget v6, Lb5/r;->a:I

    new-array v6, v5, [I

    const/4 v8, 0x0

    :goto_3b
    if-ge v8, v5, :cond_42

    aput v8, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3b

    :cond_42
    move-object v11, v6

    :goto_43
    array-length v12, v11

    const/4 v5, 0x1

    if-le v12, v5, :cond_d8

    iget-object v5, v2, Lf4/b;->d:Le4/p;

    const-string v6, "DashChunkSource"

    if-nez v5, :cond_54

    const-string v5, "Skipping adaptive track (missing format evaluator)"

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_d8

    :cond_54
    invoke-virtual {v1, v3}, Lg4/d;->b(I)Lg4/f;

    move-result-object v5

    iget-object v5, v5, Lg4/f;->b:Ljava/util/List;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg4/a;

    array-length v8, v11

    new-array v9, v8, [Le4/o;

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_67
    if-ge v13, v8, :cond_95

    iget-object v3, v5, Lg4/a;->b:Ljava/util/List;

    aget v0, v11, v13

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg4/h;

    iget-object v0, v0, Lg4/h;->a:Le4/o;

    iget v3, v0, Le4/o;->e:I

    if-eqz v10, :cond_7f

    if-le v3, v14, :cond_7c

    goto :goto_7f

    :cond_7c
    :goto_7c
    move-object/from16 v16, v4

    goto :goto_81

    :cond_7f
    :goto_7f
    move-object v10, v0

    goto :goto_7c

    :goto_81
    iget v4, v0, Le4/o;->d:I

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    aput-object v0, v9, v13

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, v16

    const/4 v3, 0x0

    goto :goto_67

    :cond_95
    move-object/from16 v16, v4

    new-instance v0, Le4/o$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v9, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    iget-boolean v0, v2, Lf4/b;->n:Z

    if-eqz v0, :cond_a6

    const-wide/16 v3, -0x1

    goto :goto_ac

    :cond_a6
    iget-wide v3, v1, Lg4/d;->b:J

    const-wide/16 v17, 0x3e8

    mul-long v3, v3, v17

    :goto_ac
    invoke-static {v10}, Lf4/b;->h(Le4/o;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b8

    const-string v0, "Skipped adaptive track (unknown media mime type)"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_da

    :cond_b8
    iget v5, v5, Lg4/a;->a:I

    invoke-static {v5, v10, v0, v3, v4}, Lf4/b;->i(ILe4/o;Ljava/lang/String;J)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    if-nez v0, :cond_c6

    const-string v0, "Skipped adaptive track (unknown media format)"

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_da

    :cond_c6
    iget-object v3, v2, Lf4/b;->h:Ljava/util/ArrayList;

    new-instance v5, Lf4/b$b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer/MediaFormat;->a()Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v6

    move-object v8, v9

    move v10, v14

    move v9, v15

    invoke-direct/range {v5 .. v10}, Lf4/b$b;-><init>(Lcom/google/android/exoplayer/MediaFormat;I[Le4/o;II)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_da

    :cond_d8
    :goto_d8
    move-object/from16 v16, v4

    :goto_da
    const/4 v0, 0x0

    :goto_db
    if-ge v0, v12, :cond_f6

    aget v3, v11, v0

    invoke-virtual {v2, v1, v7, v3}, Lf4/b;->g(Lg4/d;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_db

    :cond_e5
    move-object/from16 v16, v4

    const/4 v0, 0x0

    :goto_e8
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_f6

    invoke-virtual {v2, v1, v7, v0}, Lf4/b;->g(Lg4/d;II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e8

    :cond_f4
    move-object/from16 v16, v4

    :cond_f6
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v4, v16

    const/4 v3, 0x0

    goto/16 :goto_c

    :cond_ff
    return-void
.end method
