###### Class com.google.android.exoplayer2.source.dash.b (com.google.android.exoplayer2.source.dash.b)
.class public final Lcom/google/android/exoplayer2/source/dash/b;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Lg6/b0$a;
.implements Li6/h$b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lg6/o;",
        "Lg6/b0$a<",
        "Li6/h<",
        "Lcom/google/android/exoplayer2/source/dash/a;",
        ">;>;",
        "Li6/h$b<",
        "Lcom/google/android/exoplayer2/source/dash/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final x:Ljava/util/regex/Pattern;

.field public static final y:Ljava/util/regex/Pattern;


# instance fields
.field public final a:I

.field public final b:Lcom/google/android/exoplayer2/source/dash/a$a;

.field public final c:Lc7/c0;

.field public final d:Lcom/google/android/exoplayer2/drm/e;

.field public final e:Lc7/w;

.field public final f:Lj6/a;

.field public final g:J

.field public final h:Lc7/y;

.field public final i:Lc7/m;

.field public final j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public final k:[Lcom/google/android/exoplayer2/source/dash/b$a;

.field public final l:La1/h;

.field public final m:Lcom/google/android/exoplayer2/source/dash/d;

.field public final n:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Li6/h<",
            "Lcom/google/android/exoplayer2/source/dash/a;",
            ">;",
            "Lcom/google/android/exoplayer2/source/dash/d$c;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Lg6/u$a;

.field public final p:Lcom/google/android/exoplayer2/drm/d$a;

.field public q:Lg6/o$a;

.field public r:[Li6/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Li6/h<",
            "Lcom/google/android/exoplayer2/source/dash/a;",
            ">;"
        }
    .end annotation
.end field

.field public s:[Lj6/f;

.field public t:Lcom/google/android/exoplayer2/ui/b;

.field public u:Lk6/c;

.field public v:I

.field public w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lk6/f;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "CC([1-4])=(.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/dash/b;->x:Ljava/util/regex/Pattern;

    const-string v0, "([1-4])=lang:(\\w+)(,.+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/dash/b;->y:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(ILk6/c;Lj6/a;ILcom/google/android/exoplayer2/source/dash/c$a;Lc7/c0;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;JLc7/y;Lc7/m;La1/h;Lcom/google/android/exoplayer2/source/dash/DashMediaSource$c;)V
    .registers 35

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p4

    move-object/from16 v3, p7

    move-object/from16 v4, p14

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move/from16 v5, p1

    iput v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->a:I

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/dash/b;->u:Lk6/c;

    move-object/from16 v5, p3

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->f:Lj6/a;

    iput v2, v0, Lcom/google/android/exoplayer2/source/dash/b;->v:I

    move-object/from16 v5, p5

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->b:Lcom/google/android/exoplayer2/source/dash/a$a;

    move-object/from16 v5, p6

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->c:Lc7/c0;

    iput-object v3, v0, Lcom/google/android/exoplayer2/source/dash/b;->d:Lcom/google/android/exoplayer2/drm/e;

    move-object/from16 v5, p8

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->p:Lcom/google/android/exoplayer2/drm/d$a;

    move-object/from16 v5, p9

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->e:Lc7/w;

    move-object/from16 v5, p10

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->o:Lg6/u$a;

    move-wide/from16 v5, p11

    iput-wide v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->g:J

    move-object/from16 v5, p13

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->h:Lc7/y;

    iput-object v4, v0, Lcom/google/android/exoplayer2/source/dash/b;->i:Lc7/m;

    move-object/from16 v5, p15

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->l:La1/h;

    new-instance v6, Lcom/google/android/exoplayer2/source/dash/d;

    move-object/from16 v7, p16

    invoke-direct {v6, v1, v7, v4}, Lcom/google/android/exoplayer2/source/dash/d;-><init>(Lk6/c;Lcom/google/android/exoplayer2/source/dash/d$b;Lc7/m;)V

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/b;->m:Lcom/google/android/exoplayer2/source/dash/d;

    const/4 v4, 0x0

    new-array v6, v4, [Li6/h;

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    new-array v6, v4, [Lj6/f;

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/b;->s:[Lj6/f;

    new-instance v6, Ljava/util/IdentityHashMap;

    invoke-direct {v6}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v6, v0, Lcom/google/android/exoplayer2/source/dash/b;->n:Ljava/util/IdentityHashMap;

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {v5, v6}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object v5, v0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v1, v2}, Lk6/c;->b(I)Lk6/g;

    move-result-object v1

    iget-object v2, v1, Lk6/g;->d:Ljava/util/List;

    iput-object v2, v0, Lcom/google/android/exoplayer2/source/dash/b;->w:Ljava/util/List;

    iget-object v1, v1, Lk6/g;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Landroid/util/SparseIntArray;

    invoke-direct {v6, v5}, Landroid/util/SparseIntArray;-><init>(I)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v5}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v8, Landroid/util/SparseArray;

    invoke-direct {v8, v5}, Landroid/util/SparseArray;-><init>(I)V

    const/4 v9, 0x0

    :goto_80
    if-ge v9, v5, :cond_a2

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lk6/a;

    iget v10, v10, Lk6/a;->a:I

    invoke-virtual {v6, v10, v9}, Landroid/util/SparseIntArray;->put(II)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8, v9, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_80

    :cond_a2
    const/4 v9, 0x0

    :goto_a3
    const/4 v10, -0x1

    if-ge v9, v5, :cond_112

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lk6/a;

    iget-object v12, v11, Lk6/a;->e:Ljava/util/List;

    iget-object v11, v11, Lk6/a;->f:Ljava/util/List;

    const-string v13, "http://dashif.org/guidelines/trickmode"

    invoke-static {v13, v12}, Lcom/google/android/exoplayer2/source/dash/b;->b(Ljava/lang/String;Ljava/util/List;)Lk6/e;

    move-result-object v12

    if-nez v12, :cond_bc

    invoke-static {v13, v11}, Lcom/google/android/exoplayer2/source/dash/b;->b(Ljava/lang/String;Ljava/util/List;)Lk6/e;

    move-result-object v12

    :cond_bc
    if-eqz v12, :cond_cc

    :try_start_be
    iget-object v12, v12, Lk6/e;->b:Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v6, v12, v10}, Landroid/util/SparseIntArray;->get(II)I

    move-result v12
    :try_end_c8
    .catch Ljava/lang/NumberFormatException; {:try_start_be .. :try_end_c8} :catch_cb

    if-eq v12, v10, :cond_cc

    goto :goto_cd

    :catch_cb
    nop

    :cond_cc
    move v12, v9

    :goto_cd
    if-ne v12, v9, :cond_f8

    const-string v13, "urn:mpeg:dash:adaptation-set-switching:2016"

    invoke-static {v13, v11}, Lcom/google/android/exoplayer2/source/dash/b;->b(Ljava/lang/String;Ljava/util/List;)Lk6/e;

    move-result-object v11

    if-eqz v11, :cond_f8

    iget-object v11, v11, Lk6/e;->b:Ljava/lang/String;

    sget v13, Ld7/j0;->a:I

    const-string v13, ","

    invoke-virtual {v11, v13, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v11

    array-length v13, v11

    const/4 v14, 0x0

    :goto_e3
    if-ge v14, v13, :cond_f8

    aget-object v15, v11, v14

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v6, v15, v10}, Landroid/util/SparseIntArray;->get(II)I

    move-result v15

    if-eq v15, v10, :cond_f5

    invoke-static {v12, v15}, Ljava/lang/Math;->min(II)I

    move-result v12

    :cond_f5
    add-int/lit8 v14, v14, 0x1

    goto :goto_e3

    :cond_f8
    if-eq v12, v9, :cond_10f

    invoke-virtual {v8, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-virtual {v8, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v8, v9, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_10f
    add-int/lit8 v9, v9, 0x1

    goto :goto_a3

    :cond_112
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v6, v5, [[I

    const/4 v8, 0x0

    :goto_119
    if-ge v8, v5, :cond_12d

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Collection;

    invoke-static {v9}, Ls9/a;->b(Ljava/util/Collection;)[I

    move-result-object v9

    aput-object v9, v6, v8

    invoke-static {v9}, Ljava/util/Arrays;->sort([I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_119

    :cond_12d
    new-array v7, v5, [Z

    new-array v8, v5, [[Lcom/google/android/exoplayer2/Format;

    const/4 v9, 0x0

    const/4 v11, 0x0

    :goto_133
    if-ge v9, v5, :cond_218

    aget-object v13, v6, v9

    array-length v14, v13

    const/4 v15, 0x0

    :goto_139
    if-ge v15, v14, :cond_169

    const/16 p1, 0x1

    aget v12, v13, v15

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lk6/a;

    iget-object v12, v12, Lk6/a;->c:Ljava/util/List;

    const/4 v10, 0x0

    :goto_148
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v4

    if-ge v10, v4, :cond_164

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lk6/j;

    iget-object v4, v4, Lk6/j;->d:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_161

    aput-boolean p1, v7, v9

    add-int/lit8 v11, v11, 0x1

    goto :goto_169

    :cond_161
    add-int/lit8 v10, v10, 0x1

    goto :goto_148

    :cond_164
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    const/4 v10, -0x1

    goto :goto_139

    :cond_169
    :goto_169
    aget-object v4, v6, v9

    array-length v10, v4

    const/4 v12, 0x0

    :goto_16d
    if-ge v12, v10, :cond_1ff

    aget v13, v4, v12

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lk6/a;

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lk6/a;

    iget-object v13, v13, Lk6/a;->d:Ljava/util/List;

    move-object/from16 p1, v4

    const/4 v15, 0x0

    :goto_182
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v4

    if-ge v15, v4, :cond_1f5

    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lk6/e;

    move-object/from16 p4, v6

    const-string v6, "urn:scte:dash:cc:cea-608:2015"

    move-object/from16 p5, v7

    iget-object v7, v4, Lk6/e;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c0

    new-instance v6, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v6}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v7, "application/cea-608"

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v14, Lk6/a;->a:I

    const-string v12, ":cea608"

    invoke-static {v7, v10, v12}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sget-object v6, Lcom/google/android/exoplayer2/source/dash/b;->x:Ljava/util/regex/Pattern;

    invoke-static {v4, v6, v7}, Lcom/google/android/exoplayer2/source/dash/b;->j(Lk6/e;Ljava/util/regex/Pattern;Lcom/google/android/exoplayer2/Format;)[Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    goto :goto_207

    :cond_1c0
    const-string v6, "urn:scte:dash:cc:cea-708:2015"

    iget-object v7, v4, Lk6/e;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1ee

    new-instance v6, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v6}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v7, "application/cea-708"

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget v10, v14, Lk6/a;->a:I

    const-string v12, ":cea708"

    invoke-static {v7, v10, v12}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sget-object v6, Lcom/google/android/exoplayer2/source/dash/b;->y:Ljava/util/regex/Pattern;

    invoke-static {v4, v6, v7}, Lcom/google/android/exoplayer2/source/dash/b;->j(Lk6/e;Ljava/util/regex/Pattern;Lcom/google/android/exoplayer2/Format;)[Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    goto :goto_207

    :cond_1ee
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    goto :goto_182

    :cond_1f5
    move-object/from16 p4, v6

    move-object/from16 p5, v7

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, p1

    goto/16 :goto_16d

    :cond_1ff
    move-object/from16 p4, v6

    move-object/from16 p5, v7

    const/4 v4, 0x0

    new-array v6, v4, [Lcom/google/android/exoplayer2/Format;

    move-object v4, v6

    :goto_207
    aput-object v4, v8, v9

    array-length v4, v4

    if-eqz v4, :cond_20e

    add-int/lit8 v11, v11, 0x1

    :cond_20e
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    const/4 v4, 0x0

    const/4 v10, -0x1

    goto/16 :goto_133

    :cond_218
    move-object/from16 p4, v6

    move-object/from16 p5, v7

    const/16 p1, 0x1

    add-int/2addr v11, v5

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v4, v11

    new-array v6, v4, [Lcom/google/android/exoplayer2/source/TrackGroup;

    new-array v4, v4, [Lcom/google/android/exoplayer2/source/dash/b$a;

    const/4 v7, 0x0

    const/4 v9, 0x0

    :goto_22a
    const-string v10, "application/x-emsg"

    if-ge v9, v5, :cond_345

    aget-object v11, p4, v9

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    array-length v13, v11

    const/4 v14, 0x0

    :goto_237
    if-ge v14, v13, :cond_249

    aget v15, v11, v14

    invoke-interface {v1, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lk6/a;

    iget-object v15, v15, Lk6/a;->c:Ljava/util/List;

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_237

    :cond_249
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    new-array v14, v13, [Lcom/google/android/exoplayer2/Format;

    const/4 v15, 0x0

    :goto_250
    if-ge v15, v13, :cond_278

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move/from16 p6, v5

    move-object/from16 v5, v16

    check-cast v5, Lk6/j;

    iget-object v5, v5, Lk6/j;->a:Lcom/google/android/exoplayer2/Format;

    move/from16 p12, v7

    invoke-interface {v3, v5}, Lcom/google/android/exoplayer2/drm/e;->c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v5

    iput-object v7, v5, Lcom/google/android/exoplayer2/Format$b;->D:Ljava/lang/Class;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aput-object v7, v14, v15

    add-int/lit8 v15, v15, 0x1

    move/from16 v5, p6

    move/from16 v7, p12

    goto :goto_250

    :cond_278
    move/from16 p6, v5

    move/from16 p12, v7

    const/4 v5, 0x0

    aget v7, v11, v5

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk6/a;

    add-int/lit8 v7, p12, 0x1

    aget-boolean v12, p5, v9

    if-eqz v12, :cond_28e

    add-int/lit8 v12, p12, 0x2

    goto :goto_290

    :cond_28e
    move v12, v7

    const/4 v7, -0x1

    :goto_290
    aget-object v13, v8, v9

    array-length v13, v13

    if-eqz v13, :cond_298

    add-int/lit8 v13, v12, 0x1

    goto :goto_29a

    :cond_298
    move v13, v12

    const/4 v12, -0x1

    :goto_29a
    new-instance v15, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v15, v14}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v15, v6, p12

    iget v14, v5, Lk6/a;->b:I

    new-instance v15, Lcom/google/android/exoplayer2/source/dash/b$a;

    const/16 v16, 0x0

    const/16 v17, -0x1

    move/from16 p13, v7

    move-object/from16 p11, v11

    move/from16 p14, v12

    move/from16 p9, v14

    move-object/from16 p8, v15

    const/16 p10, 0x0

    const/16 p15, -0x1

    invoke-direct/range {p8 .. p15}, Lcom/google/android/exoplayer2/source/dash/b$a;-><init>(II[IIIII)V

    move/from16 v7, p12

    move/from16 v12, p13

    move/from16 v14, p14

    aput-object v15, v4, v7

    const/4 v15, -0x1

    if-eq v12, v15, :cond_30e

    new-instance v15, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v15}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    move-object/from16 v16, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v5, Lk6/a;->a:I

    const-string v3, ":emsg"

    invoke-static {v1, v5, v3}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v15, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v10, v15, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v15}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v3, Lcom/google/android/exoplayer2/source/TrackGroup;

    const/4 v5, 0x1

    new-array v10, v5, [Lcom/google/android/exoplayer2/Format;

    const/4 v5, 0x0

    aput-object v1, v10, v5

    invoke-direct {v3, v10}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v3, v6, v12

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/b$a;

    const/4 v3, -0x1

    const/4 v5, -0x1

    const/4 v10, 0x5

    const/4 v15, 0x1

    const/16 v17, -0x1

    move-object/from16 p8, v1

    move/from16 p12, v7

    move-object/from16 p11, v11

    const/16 p9, 0x5

    const/16 p10, 0x1

    const/16 p13, -0x1

    const/16 p14, -0x1

    const/16 p15, -0x1

    invoke-direct/range {p8 .. p15}, Lcom/google/android/exoplayer2/source/dash/b$a;-><init>(II[IIIII)V

    aput-object v1, v4, v12

    const/4 v15, -0x1

    goto :goto_310

    :cond_30e
    move-object/from16 v16, v1

    :goto_310
    if-eq v14, v15, :cond_338

    new-instance v1, Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v3, v8, v9

    invoke-direct {v1, v3}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v1, v6, v14

    new-instance v1, Lcom/google/android/exoplayer2/source/dash/b$a;

    const/4 v3, -0x1

    const/4 v5, -0x1

    const/4 v10, 0x3

    const/4 v12, 0x1

    const/16 v17, -0x1

    move-object/from16 p8, v1

    move/from16 p12, v7

    move-object/from16 p11, v11

    const/16 p9, 0x3

    const/16 p10, 0x1

    const/16 p13, -0x1

    const/16 p14, -0x1

    const/16 p15, -0x1

    invoke-direct/range {p8 .. p15}, Lcom/google/android/exoplayer2/source/dash/b$a;-><init>(II[IIIII)V

    aput-object v1, v4, v14

    :cond_338
    add-int/lit8 v9, v9, 0x1

    move/from16 v5, p6

    move-object/from16 v3, p7

    move v7, v13

    move-object/from16 v1, v16

    const/16 p1, 0x1

    goto/16 :goto_22a

    :cond_345
    const/4 v1, 0x0

    :goto_346
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_396

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk6/f;

    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-virtual {v3}, Lk6/f;->a()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v10, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v5, Lcom/google/android/exoplayer2/source/TrackGroup;

    const/4 v8, 0x1

    new-array v9, v8, [Lcom/google/android/exoplayer2/Format;

    const/4 v11, 0x0

    aput-object v3, v9, v11

    invoke-direct {v5, v9}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v5, v6, v7

    add-int/lit8 v3, v7, 0x1

    new-instance v5, Lcom/google/android/exoplayer2/source/dash/b$a;

    new-array v9, v11, [I

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, 0x5

    const/4 v15, 0x2

    const/16 v16, -0x1

    move/from16 p14, v1

    move-object/from16 p7, v5

    move-object/from16 p10, v9

    const/16 p8, 0x5

    const/16 p9, 0x2

    const/16 p11, -0x1

    const/16 p12, -0x1

    const/16 p13, -0x1

    invoke-direct/range {p7 .. p14}, Lcom/google/android/exoplayer2/source/dash/b$a;-><init>(II[IIIII)V

    aput-object v5, v4, v7

    add-int/lit8 v1, v1, 0x1

    move v7, v3

    goto :goto_346

    :cond_396
    new-instance v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v1, v6}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    invoke-static {v1, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v2, v0, Lcom/google/android/exoplayer2/source/dash/b;->j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, [Lcom/google/android/exoplayer2/source/dash/b$a;

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/dash/b;->k:[Lcom/google/android/exoplayer2/source/dash/b$a;

    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/util/List;)Lk6/e;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_19

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/e;

    iget-object v2, v1, Lk6/e;->a:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    return-object v1

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public static j(Lk6/e;Ljava/util/regex/Pattern;Lcom/google/android/exoplayer2/Format;)[Lcom/google/android/exoplayer2/Format;
    .registers 12

    iget-object p0, p0, Lk6/e;->b:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_b

    new-array p0, v1, [Lcom/google/android/exoplayer2/Format;

    aput-object p2, p0, v0

    return-object p0

    :cond_b
    sget v2, Ld7/j0;->a:I

    const/4 v2, -0x1

    const-string v3, ";"

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    new-array v2, v2, [Lcom/google/android/exoplayer2/Format;

    const/4 v3, 0x0

    :goto_18
    array-length v4, p0

    if-ge v3, v4, :cond_63

    aget-object v4, p0, v3

    invoke-virtual {p1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_2c

    new-array p0, v1, [Lcom/google/android/exoplayer2/Format;

    aput-object p2, p0, v0

    return-object p0

    :cond_2c
    invoke-virtual {v4, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p2}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p2, Lcom/google/android/exoplayer2/Format;->a:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput v5, v6, Lcom/google/android/exoplayer2/Format$b;->C:I

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_63
    return-object v2
.end method


# virtual methods
.method public final a(Lg6/b0;)V
    .registers 2

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/b;->q:Lg6/o$a;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final c(J)J
    .registers 9

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_f

    aget-object v4, v0, v3

    invoke-virtual {v4, p1, p2}, Li6/h;->A(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_f
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->s:[Lj6/f;

    array-length v1, v0

    :goto_12
    if-ge v2, v1, :cond_34

    aget-object v3, v0, v2

    iget-object v4, v3, Lj6/f;->c:[J

    const/4 v5, 0x1

    invoke-static {v4, p1, p2, v5}, Ld7/j0;->b([JJZ)I

    move-result v4

    iput v4, v3, Lj6/f;->g:I

    iget-boolean v5, v3, Lj6/f;->d:Z

    if-eqz v5, :cond_2a

    iget-object v5, v3, Lj6/f;->c:[J

    array-length v5, v5

    if-ne v4, v5, :cond_2a

    move-wide v4, p1

    goto :goto_2f

    :cond_2a
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    :goto_2f
    iput-wide v4, v3, Lj6/f;->h:J

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_34
    return-wide p1
.end method

.method public final d(I[I)I
    .registers 7

    aget p1, p2, p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_6

    goto :goto_1e

    :cond_6
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/dash/b;->k:[Lcom/google/android/exoplayer2/source/dash/b$a;

    aget-object p1, v1, p1

    iget p1, p1, Lcom/google/android/exoplayer2/source/dash/b$a;->e:I

    const/4 v2, 0x0

    :goto_d
    array-length v3, p2

    if-ge v2, v3, :cond_1e

    aget v3, p2, v2

    if-ne v3, p1, :cond_1b

    aget-object v3, v1, v3

    iget v3, v3, Lcom/google/android/exoplayer2/source/dash/b$a;->c:I

    if-nez v3, :cond_1b

    return v2

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1e
    :goto_1e
    return v0
.end method

.method public final f(JLc5/m1;)J
    .registers 10

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_17

    aget-object v3, v0, v2

    iget v4, v3, Li6/h;->a:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_14

    iget-object v0, v3, Li6/h;->e:Li6/i;

    invoke-interface {v0, p1, p2, p3}, Li6/i;->f(JLc5/m1;)J

    move-result-wide p1

    return-wide p1

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_17
    return-wide p1
.end method

.method public final g()J
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final h(Lg6/o$a;J)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/b;->q:Lg6/o$a;

    invoke-interface {p1, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void
.end method

.method public final i()J
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->i()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->isLoading()Z

    move-result v0

    return v0
.end method

.method public final k()J
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 41

    move-object/from16 v5, p0

    move-object/from16 v13, p1

    array-length v0, v13

    new-array v15, v0, [I

    const/16 v16, 0x0

    const/4 v0, 0x0

    :goto_a
    array-length v1, v13

    const/4 v2, -0x1

    if-ge v0, v1, :cond_24

    aget-object v1, v13, v0

    if-eqz v1, :cond_1f

    iget-object v2, v5, Lcom/google/android/exoplayer2/source/dash/b;->j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-interface {v1}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v1

    aput v1, v15, v0

    goto :goto_21

    :cond_1f
    aput v2, v15, v0

    :goto_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_24
    const/4 v0, 0x0

    :goto_25
    array-length v1, v13

    const/16 v17, 0x0

    if-ge v0, v1, :cond_58

    aget-object v1, v13, v0

    if-eqz v1, :cond_32

    aget-boolean v1, p2, v0

    if-nez v1, :cond_55

    :cond_32
    aget-object v1, p3, v0

    instance-of v3, v1, Li6/h;

    if-eqz v3, :cond_3e

    check-cast v1, Li6/h;

    invoke-virtual {v1, v5}, Li6/h;->z(Lcom/google/android/exoplayer2/source/dash/b;)V

    goto :goto_53

    :cond_3e
    instance-of v3, v1, Li6/h$a;

    if-eqz v3, :cond_53

    check-cast v1, Li6/h$a;

    iget-object v3, v1, Li6/h$a;->e:Li6/h;

    iget-object v4, v3, Li6/h;->d:[Z

    iget v1, v1, Li6/h$a;->c:I

    aget-boolean v4, v4, v1

    invoke-static {v4}, Ld7/a;->d(Z)V

    iget-object v3, v3, Li6/h;->d:[Z

    aput-boolean v16, v3, v1

    :cond_53
    :goto_53
    aput-object v17, p3, v0

    :cond_55
    add-int/lit8 v0, v0, 0x1

    goto :goto_25

    :cond_58
    const/4 v0, 0x0

    :goto_59
    array-length v1, v13

    const/4 v3, 0x1

    if-ge v0, v1, :cond_a1

    aget-object v1, p3, v0

    instance-of v4, v1, Lg6/h;

    if-nez v4, :cond_67

    instance-of v1, v1, Li6/h$a;

    if-eqz v1, :cond_9e

    :cond_67
    invoke-virtual {v5, v0, v15}, Lcom/google/android/exoplayer2/source/dash/b;->d(I[I)I

    move-result v1

    if-ne v1, v2, :cond_72

    aget-object v1, p3, v0

    instance-of v1, v1, Lg6/h;

    goto :goto_83

    :cond_72
    aget-object v4, p3, v0

    instance-of v6, v4, Li6/h$a;

    if-eqz v6, :cond_81

    check-cast v4, Li6/h$a;

    iget-object v4, v4, Li6/h$a;->a:Li6/h;

    aget-object v1, p3, v1

    if-ne v4, v1, :cond_81

    goto :goto_82

    :cond_81
    const/4 v3, 0x0

    :goto_82
    move v1, v3

    :goto_83
    if-nez v1, :cond_9e

    aget-object v1, p3, v0

    instance-of v3, v1, Li6/h$a;

    if-eqz v3, :cond_9c

    check-cast v1, Li6/h$a;

    iget-object v3, v1, Li6/h$a;->e:Li6/h;

    iget-object v4, v3, Li6/h;->d:[Z

    iget v1, v1, Li6/h$a;->c:I

    aget-boolean v4, v4, v1

    invoke-static {v4}, Ld7/a;->d(Z)V

    iget-object v3, v3, Li6/h;->d:[Z

    aput-boolean v16, v3, v1

    :cond_9c
    aput-object v17, p3, v0

    :cond_9e
    add-int/lit8 v0, v0, 0x1

    goto :goto_59

    :cond_a1
    const/4 v0, 0x0

    :goto_a2
    array-length v1, v13

    if-ge v0, v1, :cond_1d1

    aget-object v24, v13, v0

    if-nez v24, :cond_b2

    move-wide/from16 v7, p5

    move/from16 v33, v0

    move-object/from16 v18, v15

    const/4 v15, 0x1

    goto/16 :goto_1c9

    :cond_b2
    aget-object v1, p3, v0

    if-nez v1, :cond_1b3

    aput-boolean v3, p4, v0

    aget v1, v15, v0

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/dash/b;->k:[Lcom/google/android/exoplayer2/source/dash/b$a;

    aget-object v1, v4, v1

    iget v4, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->c:I

    if-nez v4, :cond_189

    iget v4, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->f:I

    if-eq v4, v2, :cond_c9

    const/16 v28, 0x1

    goto :goto_cb

    :cond_c9
    const/16 v28, 0x0

    :goto_cb
    if-eqz v28, :cond_d5

    iget-object v6, v5, Lcom/google/android/exoplayer2/source/dash/b;->j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v4, v6, v4

    const/4 v6, 0x1

    goto :goto_d8

    :cond_d5
    move-object/from16 v4, v17

    const/4 v6, 0x0

    :goto_d8
    iget v7, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->g:I

    if-eq v7, v2, :cond_de

    const/4 v8, 0x1

    goto :goto_df

    :cond_de
    const/4 v8, 0x0

    :goto_df
    if-eqz v8, :cond_ec

    iget-object v9, v5, Lcom/google/android/exoplayer2/source/dash/b;->j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v9, v9, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v7, v9, v7

    iget v9, v7, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    add-int/2addr v6, v9

    :goto_ea
    const/4 v9, 0x1

    goto :goto_ef

    :cond_ec
    move-object/from16 v7, v17

    goto :goto_ea

    :goto_ef
    new-array v3, v6, [Lcom/google/android/exoplayer2/Format;

    new-array v6, v6, [I

    if-eqz v28, :cond_100

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v4, v4, v16

    aput-object v4, v3, v16

    const/4 v4, 0x5

    aput v4, v6, v16

    const/4 v4, 0x1

    goto :goto_101

    :cond_100
    const/4 v4, 0x0

    :goto_101
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    if-eqz v8, :cond_11d

    const/4 v8, 0x0

    :goto_109
    iget v11, v7, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-ge v8, v11, :cond_11d

    iget-object v11, v7, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v11, v11, v8

    aput-object v11, v3, v4

    const/4 v12, 0x3

    aput v12, v6, v4

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v4, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_109

    :cond_11d
    iget-object v4, v5, Lcom/google/android/exoplayer2/source/dash/b;->u:Lk6/c;

    iget-boolean v4, v4, Lk6/c;->d:Z

    if-eqz v4, :cond_131

    if-eqz v28, :cond_131

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/dash/b;->m:Lcom/google/android/exoplayer2/source/dash/d;

    new-instance v7, Lcom/google/android/exoplayer2/source/dash/d$c;

    iget-object v8, v4, Lcom/google/android/exoplayer2/source/dash/d;->a:Lc7/m;

    invoke-direct {v7, v4, v8}, Lcom/google/android/exoplayer2/source/dash/d$c;-><init>(Lcom/google/android/exoplayer2/source/dash/d;Lc7/m;)V

    move-object/from16 v30, v7

    goto :goto_133

    :cond_131
    move-object/from16 v30, v17

    :goto_133
    iget-object v4, v5, Lcom/google/android/exoplayer2/source/dash/b;->b:Lcom/google/android/exoplayer2/source/dash/a$a;

    iget-object v7, v5, Lcom/google/android/exoplayer2/source/dash/b;->h:Lc7/y;

    iget-object v8, v5, Lcom/google/android/exoplayer2/source/dash/b;->u:Lk6/c;

    iget-object v11, v5, Lcom/google/android/exoplayer2/source/dash/b;->f:Lj6/a;

    iget v12, v5, Lcom/google/android/exoplayer2/source/dash/b;->v:I

    iget-object v2, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->a:[I

    iget v9, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->b:I

    move-object/from16 v23, v2

    move-object/from16 v32, v3

    iget-wide v2, v5, Lcom/google/android/exoplayer2/source/dash/b;->g:J

    move/from16 v33, v0

    iget-object v0, v5, Lcom/google/android/exoplayer2/source/dash/b;->c:Lc7/c0;

    move-object/from16 v31, v0

    move-wide/from16 v26, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move/from16 v25, v9

    move-object/from16 v29, v10

    move-object/from16 v21, v11

    move/from16 v22, v12

    invoke-interface/range {v18 .. v31}, Lcom/google/android/exoplayer2/source/dash/a$a;->a(Lc7/y;Lk6/c;Lj6/a;I[ILcom/google/android/exoplayer2/trackselection/b;IJZLjava/util/ArrayList;Lcom/google/android/exoplayer2/source/dash/d$c;Lc7/c0;)Lcom/google/android/exoplayer2/source/dash/c;

    move-result-object v4

    new-instance v0, Li6/h;

    iget v1, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->b:I

    move-object v2, v6

    iget-object v6, v5, Lcom/google/android/exoplayer2/source/dash/b;->i:Lc7/m;

    iget-object v9, v5, Lcom/google/android/exoplayer2/source/dash/b;->d:Lcom/google/android/exoplayer2/drm/e;

    iget-object v10, v5, Lcom/google/android/exoplayer2/source/dash/b;->p:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v11, v5, Lcom/google/android/exoplayer2/source/dash/b;->e:Lc7/w;

    iget-object v12, v5, Lcom/google/android/exoplayer2/source/dash/b;->o:Lg6/u$a;

    move-wide/from16 v7, p5

    move-object/from16 v18, v15

    move-object/from16 v14, v30

    move-object/from16 v3, v32

    const/4 v15, 0x1

    invoke-direct/range {v0 .. v12}, Li6/h;-><init>(I[I[Lcom/google/android/exoplayer2/Format;Li6/i;Lg6/b0$a;Lc7/m;JLcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;)V

    monitor-enter p0

    :try_start_17d
    iget-object v1, v5, Lcom/google/android/exoplayer2/source/dash/b;->n:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, v0, v14}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p0
    :try_end_183
    .catchall {:try_start_17d .. :try_end_183} :catchall_186

    aput-object v0, p3, v33

    goto :goto_1c9

    :catchall_186
    move-exception v0

    :try_start_187
    monitor-exit p0
    :try_end_188
    .catchall {:try_start_187 .. :try_end_188} :catchall_186

    throw v0

    :cond_189
    move-wide/from16 v7, p5

    move/from16 v33, v0

    move-object/from16 v18, v15

    move-object/from16 v0, v24

    const/4 v15, 0x1

    const/4 v2, 0x2

    if-ne v4, v2, :cond_1c9

    iget-object v2, v5, Lcom/google/android/exoplayer2/source/dash/b;->w:Ljava/util/List;

    iget v1, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->d:I

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/f;

    invoke-interface {v0}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v0

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v0, v0, v16

    new-instance v2, Lj6/f;

    iget-object v3, v5, Lcom/google/android/exoplayer2/source/dash/b;->u:Lk6/c;

    iget-boolean v3, v3, Lk6/c;->d:Z

    invoke-direct {v2, v1, v0, v3}, Lj6/f;-><init>(Lk6/f;Lcom/google/android/exoplayer2/Format;Z)V

    aput-object v2, p3, v33

    goto :goto_1c9

    :cond_1b3
    move-wide/from16 v7, p5

    move/from16 v33, v0

    move-object/from16 v18, v15

    move-object/from16 v0, v24

    const/4 v15, 0x1

    instance-of v2, v1, Li6/h;

    if-eqz v2, :cond_1c9

    check-cast v1, Li6/h;

    iget-object v1, v1, Li6/h;->e:Li6/i;

    check-cast v1, Lcom/google/android/exoplayer2/source/dash/a;

    invoke-interface {v1, v0}, Lcom/google/android/exoplayer2/source/dash/a;->b(Lcom/google/android/exoplayer2/trackselection/b;)V

    :cond_1c9
    :goto_1c9
    add-int/lit8 v0, v33, 0x1

    move-object/from16 v15, v18

    const/4 v2, -0x1

    const/4 v3, 0x1

    goto/16 :goto_a2

    :cond_1d1
    move-wide/from16 v7, p5

    move-object/from16 v18, v15

    const/4 v15, 0x1

    const/4 v0, 0x0

    :goto_1d7
    array-length v1, v13

    if-ge v0, v1, :cond_239

    aget-object v1, p3, v0

    if-nez v1, :cond_231

    aget-object v1, v13, v0

    if-eqz v1, :cond_231

    aget v1, v18, v0

    iget-object v2, v5, Lcom/google/android/exoplayer2/source/dash/b;->k:[Lcom/google/android/exoplayer2/source/dash/b$a;

    aget-object v1, v2, v1

    iget v2, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->c:I

    if-ne v2, v15, :cond_231

    move-object/from16 v2, v18

    invoke-virtual {v5, v0, v2}, Lcom/google/android/exoplayer2/source/dash/b;->d(I[I)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1fd

    new-instance v1, Lg6/h;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    aput-object v1, p3, v0

    goto :goto_234

    :cond_1fd
    aget-object v3, p3, v3

    check-cast v3, Li6/h;

    iget v1, v1, Lcom/google/android/exoplayer2/source/dash/b$a;->b:I

    iget-object v6, v3, Li6/h;->d:[Z

    iget-object v9, v3, Li6/h;->n:[Lg6/z;

    const/4 v10, 0x0

    :goto_208
    array-length v11, v9

    if-ge v10, v11, :cond_22b

    iget-object v11, v3, Li6/h;->b:[I

    aget v11, v11, v10

    if-ne v11, v1, :cond_228

    aget-boolean v1, v6, v10

    xor-int/2addr v1, v15

    invoke-static {v1}, Ld7/a;->d(Z)V

    aput-boolean v15, v6, v10

    aget-object v1, v9, v10

    invoke-virtual {v1, v7, v8, v15}, Lg6/z;->E(JZ)Z

    new-instance v1, Li6/h$a;

    aget-object v6, v9, v10

    invoke-direct {v1, v3, v3, v6, v10}, Li6/h$a;-><init>(Li6/h;Li6/h;Lg6/z;I)V

    aput-object v1, p3, v0

    goto :goto_234

    :cond_228
    add-int/lit8 v10, v10, 0x1

    goto :goto_208

    :cond_22b
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :cond_231
    move-object/from16 v2, v18

    const/4 v4, -0x1

    :goto_234
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v18, v2

    goto :goto_1d7

    :cond_239
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v14, p3

    array-length v2, v14

    const/4 v3, 0x0

    :goto_247
    if-ge v3, v2, :cond_261

    aget-object v4, v14, v3

    instance-of v6, v4, Li6/h;

    if-eqz v6, :cond_255

    check-cast v4, Li6/h;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25e

    :cond_255
    instance-of v6, v4, Lj6/f;

    if-eqz v6, :cond_25e

    check-cast v4, Lj6/f;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_25e
    :goto_25e
    add-int/lit8 v3, v3, 0x1

    goto :goto_247

    :cond_261
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Li6/h;

    iput-object v2, v5, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lj6/f;

    iput-object v0, v5, Lcom/google/android/exoplayer2/source/dash/b;->s:[Lj6/f;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v0, v5, Lcom/google/android/exoplayer2/source/dash/b;->l:La1/h;

    iget-object v1, v5, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {v0, v1}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object v0, v5, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    return-wide v7
.end method

.method public final n()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->h:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void
.end method

.method public final o(J)Z
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->o(J)Z

    move-result p1

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->j:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final s(JZ)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->r:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-virtual {v3, p1, p2, p3}, Li6/h;->s(JZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public final t(J)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/b;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->t(J)V

    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.b.a (com.google.android.exoplayer2.source.dash.b$a)
.class public final Lcom/google/android/exoplayer2/source/dash/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:[I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I


# direct methods
.method public constructor <init>(II[IIIII)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->b:I

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->a:[I

    iput p2, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->c:I

    iput p4, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->e:I

    iput p5, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->f:I

    iput p6, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->g:I

    iput p7, p0, Lcom/google/android/exoplayer2/source/dash/b$a;->d:I

    return-void
.end method
