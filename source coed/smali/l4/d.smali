###### Class l4.d (l4.d)
.class public Ll4/d;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final w:I

.field public static final x:[B


# instance fields
.field public final b:I

.field public final c:Ll4/g;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ll4/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lb5/m;

.field public final f:Lb5/m;

.field public final g:Lb5/m;

.field public final h:Lb5/m;

.field public final i:[B

.field public final j:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ll4/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public k:I

.field public l:I

.field public m:J

.field public n:I

.field public o:Lb5/m;

.field public p:J

.field public q:Ll4/d$a;

.field public r:I

.field public s:I

.field public t:I

.field public u:Li4/f;

.field public v:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "seig"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/d;->w:I

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_12

    sput-object v0, Ll4/d;->x:[B

    return-void

    :array_12
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ll4/d;-><init>(ILl4/g;)V

    return-void
.end method

.method public constructor <init>(ILl4/g;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ll4/d;->c:Ll4/g;

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eqz p2, :cond_b

    const/4 p2, 0x4

    goto :goto_c

    :cond_b
    const/4 p2, 0x0

    :goto_c
    or-int/2addr p1, p2

    iput p1, p0, Ll4/d;->b:I

    new-instance p1, Lb5/m;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Ll4/d;->h:Lb5/m;

    new-instance p1, Lb5/m;

    sget-object v2, Lb5/k;->a:[B

    invoke-direct {p1, v2}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Ll4/d;->e:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1, v1}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Ll4/d;->f:Lb5/m;

    new-instance p1, Lb5/m;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Ll4/d;->g:Lb5/m;

    new-array p1, p2, [B

    iput-object p1, p0, Ll4/d;->i:[B

    new-instance p1, Ljava/util/Stack;

    invoke-direct {p1}, Ljava/util/Stack;-><init>()V

    iput-object p1, p0, Ll4/d;->j:Ljava/util/Stack;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ll4/d;->d:Landroid/util/SparseArray;

    iput v0, p0, Ll4/d;->k:I

    iput v0, p0, Ll4/d;->n:I

    return-void
.end method

.method public static a(Ljava/util/List;)Lh4/a$a;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ll4/a$b;",
            ">;)",
            "Lh4/a$a;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    :goto_7
    if-ge v2, v0, :cond_51

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll4/a$b;

    iget v5, v4, Ll4/a;->a:I

    sget v6, Ll4/a;->V:I

    if-ne v5, v6, :cond_4e

    if-nez v3, :cond_1c

    new-instance v3, Lh4/a$a;

    invoke-direct {v3}, Lh4/a$a;-><init>()V

    :cond_1c
    iget-object v4, v4, Ll4/a$b;->O0:Lb5/m;

    iget-object v4, v4, Lb5/m;->a:[B

    invoke-static {v4}, Lcd/f;->p([B)Landroid/util/Pair;

    move-result-object v5

    if-nez v5, :cond_28

    move-object v5, v1

    goto :goto_2c

    :cond_28
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/util/UUID;

    :goto_2c
    if-nez v5, :cond_36

    const-string v4, "FragmentedMp4Extractor"

    const-string v5, "Skipped pssh atom (failed to extract uuid)"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    :cond_36
    invoke-static {v4}, Lcd/f;->p([B)Landroid/util/Pair;

    move-result-object v5

    if-nez v5, :cond_3e

    move-object v5, v1

    goto :goto_42

    :cond_3e
    iget-object v5, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/util/UUID;

    :goto_42
    new-instance v6, Lh4/a$b;

    const-string v7, "video/mp4"

    invoke-direct {v6, v7, v4}, Lh4/a$b;-><init>(Ljava/lang/String;[B)V

    iget-object v4, v3, Lh4/a$a;->a:Ljava/util/HashMap;

    invoke-virtual {v4, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4e
    :goto_4e
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_51
    return-object v3
.end method

.method public static c(Lb5/m;ILl4/i;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    add-int/lit8 p1, p1, 0x8

    invoke-virtual {p0, p1}, Lb5/m;->w(I)V

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result p1

    sget v0, Ll4/a;->b:I

    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_64

    and-int/lit8 p1, p1, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    invoke-virtual {p0}, Lb5/m;->q()I

    move-result v2

    iget v3, p2, Ll4/i;->d:I

    if-ne v2, v3, :cond_4d

    iget-object v3, p2, Ll4/i;->j:[Z

    invoke-static {v3, v0, v2, p1}, Ljava/util/Arrays;->fill([ZIIZ)V

    invoke-virtual {p0}, Lb5/m;->a()I

    move-result p1

    iget-object v2, p2, Ll4/i;->l:Lb5/m;

    if-eqz v2, :cond_31

    iget v2, v2, Lb5/m;->c:I

    if-ge v2, p1, :cond_38

    :cond_31
    new-instance v2, Lb5/m;

    invoke-direct {v2, p1}, Lb5/m;-><init>(I)V

    iput-object v2, p2, Ll4/i;->l:Lb5/m;

    :cond_38
    iput p1, p2, Ll4/i;->k:I

    iput-boolean v1, p2, Ll4/i;->i:Z

    iput-boolean v1, p2, Ll4/i;->m:Z

    iget-object v1, p2, Ll4/i;->l:Lb5/m;

    iget-object v1, v1, Lb5/m;->a:[B

    invoke-virtual {p0, v0, v1, p1}, Lb5/m;->c(I[BI)V

    iget-object p0, p2, Ll4/i;->l:Lb5/m;

    invoke-virtual {p0, v0}, Lb5/m;->w(I)V

    iput-boolean v0, p2, Ll4/i;->m:Z

    return-void

    :cond_4d
    new-instance p0, Lc4/b0;

    const-string p1, "Length mismatch: "

    const-string v0, ", "

    invoke-static {v2, p1, v0}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p2, Ll4/i;->d:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_64
    new-instance p0, Lc4/b0;

    const-string p1, "Overriding TrackEncryptionBox parameters is unsupported."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final b()V
    .registers 6

    iget-object v0, p0, Ll4/d;->d:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v1, :cond_16

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll4/d$a;

    invoke-virtual {v4}, Ll4/d$a;->a()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_16
    iget-object v0, p0, Ll4/d;->j:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->clear()V

    iput v2, p0, Ll4/d;->k:I

    iput v2, p0, Ll4/d;->n:I

    return-void
.end method

.method public final d(J)V
    .registers 48
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    move-object/from16 v0, p0

    :cond_2
    :goto_2
    iget-object v1, v0, Ll4/d;->j:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_58f

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll4/a$a;

    iget-wide v4, v2, Ll4/a$a;->O0:J

    cmp-long v2, v4, p1

    if-nez v2, :cond_58f

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll4/a$a;

    iget v4, v2, Ll4/a;->a:I

    iget-object v5, v2, Ll4/a$a;->P0:Ljava/util/ArrayList;

    iget-object v6, v2, Ll4/a$a;->Q0:Ljava/util/ArrayList;

    sget v7, Ll4/a;->C:I

    const/4 v8, 0x1

    iget-object v10, v0, Ll4/d;->d:Landroid/util/SparseArray;

    if-ne v4, v7, :cond_156

    iget-object v1, v0, Ll4/d;->c:Ll4/g;

    if-nez v1, :cond_2f

    const/4 v1, 0x1

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :goto_30
    if-eqz v1, :cond_14e

    invoke-static {v5}, Ll4/d;->a(Ljava/util/List;)Lh4/a$a;

    move-result-object v1

    if-eqz v1, :cond_3d

    iget-object v4, v0, Ll4/d;->u:Li4/f;

    invoke-interface {v4, v1}, Li4/f;->f(Lh4/a;)V

    :cond_3d
    sget v1, Ll4/a;->N:I

    invoke-virtual {v2, v1}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v1

    new-instance v4, Landroid/util/SparseArray;

    invoke-direct {v4}, Landroid/util/SparseArray;-><init>()V

    iget-object v5, v1, Ll4/a$a;->P0:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const-wide/16 v11, -0x1

    const/4 v7, 0x0

    :goto_51
    if-ge v7, v5, :cond_b9

    iget-object v13, v1, Ll4/a$a;->P0:Ljava/util/ArrayList;

    invoke-virtual {v13, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ll4/a$b;

    iget v14, v13, Ll4/a;->a:I

    iget-object v13, v13, Ll4/a$b;->O0:Lb5/m;

    sget v15, Ll4/a;->z:I

    if-ne v14, v15, :cond_98

    const/16 v14, 0xc

    invoke-virtual {v13, v14}, Lb5/m;->w(I)V

    invoke-virtual {v13}, Lb5/m;->e()I

    move-result v14

    invoke-virtual {v13}, Lb5/m;->q()I

    move-result v15

    sub-int/2addr v15, v8

    invoke-virtual {v13}, Lb5/m;->q()I

    move-result v8

    invoke-virtual {v13}, Lb5/m;->q()I

    move-result v3

    invoke-virtual {v13}, Lb5/m;->e()I

    move-result v13

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v9, Ll4/c;

    invoke-direct {v9, v15, v8, v3, v13}, Ll4/c;-><init>(IIII)V

    invoke-static {v14, v9}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    iget-object v8, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v4, v8, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_b5

    :cond_98
    sget v3, Ll4/a;->O:I

    if-ne v14, v3, :cond_b5

    const/16 v3, 0x8

    invoke-virtual {v13, v3}, Lb5/m;->w(I)V

    invoke-virtual {v13}, Lb5/m;->e()I

    move-result v3

    invoke-static {v3}, Ll4/a;->b(I)I

    move-result v3

    if-nez v3, :cond_b0

    invoke-virtual {v13}, Lb5/m;->o()J

    move-result-wide v8

    goto :goto_b4

    :cond_b0
    invoke-virtual {v13}, Lb5/m;->r()J

    move-result-wide v8

    :goto_b4
    move-wide v11, v8

    :cond_b5
    :goto_b5
    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x1

    goto :goto_51

    :cond_b9
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_c3
    if-ge v5, v3, :cond_e6

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll4/a$a;

    iget v8, v7, Ll4/a;->a:I

    sget v9, Ll4/a;->E:I

    if-ne v8, v9, :cond_e3

    sget v8, Ll4/a;->D:I

    invoke-virtual {v2, v8}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v7, v8, v11, v12, v9}, Ll4/b;->d(Ll4/a$a;Ll4/a$b;JZ)Ll4/g;

    move-result-object v7

    if-eqz v7, :cond_e3

    iget v8, v7, Ll4/g;->a:I

    invoke-virtual {v1, v8, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_e3
    add-int/lit8 v5, v5, 0x1

    goto :goto_c3

    :cond_e6
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-nez v3, :cond_112

    const/4 v3, 0x0

    :goto_f1
    if-ge v3, v2, :cond_10c

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ll4/g;

    iget v5, v5, Ll4/g;->a:I

    new-instance v6, Ll4/d$a;

    iget-object v7, v0, Ll4/d;->u:Li4/f;

    invoke-interface {v7, v3}, Li4/f;->k(I)Li4/m;

    move-result-object v7

    invoke-direct {v6, v7}, Ll4/d$a;-><init>(Li4/m;)V

    invoke-virtual {v10, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_f1

    :cond_10c
    iget-object v3, v0, Ll4/d;->u:Li4/f;

    invoke-interface {v3}, Li4/f;->e()V

    goto :goto_11e

    :cond_112
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ne v3, v2, :cond_11a

    const/4 v8, 0x1

    goto :goto_11b

    :cond_11a
    const/4 v8, 0x0

    :goto_11b
    invoke-static {v8}, La1/h;->f(Z)V

    :goto_11e
    const/4 v3, 0x0

    :goto_11f
    if-ge v3, v2, :cond_2

    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ll4/g;

    iget v6, v5, Ll4/g;->a:I

    invoke-virtual {v10, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ll4/d$a;

    iget v7, v5, Ll4/g;->a:I

    invoke-virtual {v4, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll4/c;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v5, v6, Ll4/d$a;->c:Ll4/g;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v7, v6, Ll4/d$a;->d:Ll4/c;

    iget-object v7, v6, Ll4/d$a;->b:Li4/m;

    iget-object v5, v5, Ll4/g;->e:Lcom/google/android/exoplayer/MediaFormat;

    invoke-interface {v7, v5}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    invoke-virtual {v6}, Ll4/d$a;->a()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_11f

    :cond_14e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected moov box."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_156
    sget v3, Ll4/a;->L:I

    if-ne v4, v3, :cond_57c

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v9, 0x0

    :goto_15f
    if-ge v9, v1, :cond_56d

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll4/a$a;

    iget v3, v2, Ll4/a;->a:I

    sget v4, Ll4/a;->M:I

    if-ne v3, v4, :cond_55c

    sget v3, Ll4/a;->A:I

    iget-object v4, v2, Ll4/a$a;->Q0:Ljava/util/ArrayList;

    iget-object v7, v2, Ll4/a$a;->P0:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_179
    if-ge v11, v8, :cond_18a

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ll4/a$b;

    iget v13, v13, Ll4/a;->a:I

    if-ne v13, v3, :cond_187

    add-int/lit8 v12, v12, 0x1

    :cond_187
    add-int/lit8 v11, v11, 0x1

    goto :goto_179

    :cond_18a
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    :goto_18f
    if-ge v11, v8, :cond_1a0

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ll4/a$a;

    iget v13, v13, Ll4/a;->a:I

    if-ne v13, v3, :cond_19d

    add-int/lit8 v12, v12, 0x1

    :cond_19d
    add-int/lit8 v11, v11, 0x1

    goto :goto_18f

    :cond_1a0
    const/4 v11, 0x1

    if-ne v12, v11, :cond_554

    sget v3, Ll4/a;->y:I

    invoke-virtual {v2, v3}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v4

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v8

    iget v11, v0, Ll4/d;->b:I

    and-int/lit8 v12, v11, 0x4

    if-nez v12, :cond_1bf

    goto :goto_1c0

    :cond_1bf
    const/4 v8, 0x0

    :goto_1c0
    invoke-virtual {v10, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ll4/d$a;

    if-nez v8, :cond_1cc

    const/4 v8, 0x0

    move/from16 v18, v1

    goto :goto_21b

    :cond_1cc
    iget-object v12, v8, Ll4/d$a;->a:Ll4/i;

    and-int/lit8 v13, v4, 0x1

    if-eqz v13, :cond_1da

    invoke-virtual {v3}, Lb5/m;->r()J

    move-result-wide v13

    iput-wide v13, v12, Ll4/i;->b:J

    iput-wide v13, v12, Ll4/i;->c:J

    :cond_1da
    iget-object v13, v8, Ll4/d$a;->d:Ll4/c;

    and-int/lit8 v14, v4, 0x2

    if-eqz v14, :cond_1e9

    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v14

    const/16 v16, 0x1

    add-int/lit8 v14, v14, -0x1

    goto :goto_1eb

    :cond_1e9
    iget v14, v13, Ll4/c;->a:I

    :goto_1eb
    and-int/lit8 v15, v4, 0x8

    if-eqz v15, :cond_1f4

    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v15

    goto :goto_1f6

    :cond_1f4
    iget v15, v13, Ll4/c;->b:I

    :goto_1f6
    and-int/lit8 v18, v4, 0x10

    if-eqz v18, :cond_205

    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v18

    move/from16 v43, v18

    move/from16 v18, v1

    move/from16 v1, v43

    goto :goto_209

    :cond_205
    move/from16 v18, v1

    iget v1, v13, Ll4/c;->c:I

    :goto_209
    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_212

    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v3

    goto :goto_214

    :cond_212
    iget v3, v13, Ll4/c;->d:I

    :goto_214
    new-instance v4, Ll4/c;

    invoke-direct {v4, v14, v15, v1, v3}, Ll4/c;-><init>(IIII)V

    iput-object v4, v12, Ll4/i;->a:Ll4/c;

    :goto_21b
    if-nez v8, :cond_21f

    goto/16 :goto_55e

    :cond_21f
    iget-object v1, v8, Ll4/d$a;->a:Ll4/i;

    iget-wide v3, v1, Ll4/i;->o:J

    invoke-virtual {v8}, Ll4/d$a;->a()V

    sget v12, Ll4/a;->x:I

    invoke-virtual {v2, v12}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v13

    if-eqz v13, :cond_251

    and-int/lit8 v13, v11, 0x2

    if-nez v13, :cond_251

    invoke-virtual {v2, v12}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v4

    invoke-static {v4}, Ll4/a;->b(I)I

    move-result v4

    const/4 v12, 0x1

    if-ne v4, v12, :cond_24d

    invoke-virtual {v3}, Lb5/m;->r()J

    move-result-wide v3

    goto :goto_251

    :cond_24d
    invoke-virtual {v3}, Lb5/m;->o()J

    move-result-wide v3

    :cond_251
    :goto_251
    sget v12, Ll4/a;->A:I

    invoke-virtual {v2, v12}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v12

    iget-object v12, v12, Ll4/a$b;->O0:Lb5/m;

    const/16 v13, 0x8

    invoke-virtual {v12, v13}, Lb5/m;->w(I)V

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v13

    iget-object v14, v8, Ll4/d$a;->c:Ll4/g;

    iget-object v15, v1, Ll4/i;->a:Ll4/c;

    move-wide/from16 v19, v3

    invoke-virtual {v12}, Lb5/m;->q()I

    move-result v3

    and-int/lit8 v4, v13, 0x1

    move-object/from16 v21, v5

    if-eqz v4, :cond_27f

    iget-wide v4, v1, Ll4/i;->b:J

    move-wide/from16 v22, v4

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v4

    int-to-long v4, v4

    add-long v4, v22, v4

    iput-wide v4, v1, Ll4/i;->b:J

    :cond_27f
    and-int/lit8 v4, v13, 0x4

    if-eqz v4, :cond_285

    const/4 v4, 0x1

    goto :goto_286

    :cond_285
    const/4 v4, 0x0

    :goto_286
    iget v5, v15, Ll4/c;->d:I

    if-eqz v4, :cond_28e

    invoke-virtual {v12}, Lb5/m;->q()I

    move-result v5

    :cond_28e
    move/from16 v22, v4

    and-int/lit16 v4, v13, 0x100

    if-eqz v4, :cond_296

    const/4 v4, 0x1

    goto :goto_297

    :cond_296
    const/4 v4, 0x0

    :goto_297
    move/from16 v23, v4

    and-int/lit16 v4, v13, 0x200

    if-eqz v4, :cond_29f

    const/4 v4, 0x1

    goto :goto_2a0

    :cond_29f
    const/4 v4, 0x0

    :goto_2a0
    move/from16 v24, v4

    and-int/lit16 v4, v13, 0x400

    if-eqz v4, :cond_2a8

    const/4 v4, 0x1

    goto :goto_2a9

    :cond_2a8
    const/4 v4, 0x0

    :goto_2a9
    and-int/lit16 v13, v13, 0x800

    if-eqz v13, :cond_2b1

    const/4 v13, 0x1

    :goto_2ae
    move/from16 v25, v4

    goto :goto_2b3

    :cond_2b1
    const/4 v13, 0x0

    goto :goto_2ae

    :goto_2b3
    iget-object v4, v14, Ll4/g;->g:[J

    const-wide/16 v26, 0x0

    move/from16 v28, v5

    if-eqz v4, :cond_2d8

    array-length v5, v4

    move-object/from16 v29, v4

    const/4 v4, 0x1

    if-ne v5, v4, :cond_2d8

    const/16 v17, 0x0

    aget-wide v4, v29, v17

    cmp-long v29, v4, v26

    if-nez v29, :cond_2d8

    iget-object v4, v14, Ll4/g;->h:[J

    aget-wide v29, v4, v17

    const-wide/16 v31, 0x3e8

    iget-wide v4, v14, Ll4/g;->c:J

    move-wide/from16 v33, v4

    invoke-static/range {v29 .. v34}, Lb5/r;->m(JJJ)J

    move-result-wide v4

    goto :goto_2da

    :cond_2d8
    move-wide/from16 v4, v26

    :goto_2da
    iput v3, v1, Ll4/i;->d:I

    move-wide/from16 v29, v4

    iget-object v4, v1, Ll4/i;->e:[I

    if-eqz v4, :cond_2e5

    array-length v4, v4

    if-ge v4, v3, :cond_2fd

    :cond_2e5
    mul-int/lit8 v4, v3, 0x7d

    div-int/lit8 v4, v4, 0x64

    new-array v5, v4, [I

    iput-object v5, v1, Ll4/i;->e:[I

    new-array v5, v4, [I

    iput-object v5, v1, Ll4/i;->f:[I

    new-array v5, v4, [J

    iput-object v5, v1, Ll4/i;->g:[J

    new-array v5, v4, [Z

    iput-object v5, v1, Ll4/i;->h:[Z

    new-array v4, v4, [Z

    iput-object v4, v1, Ll4/i;->j:[Z

    :cond_2fd
    iget-object v4, v1, Ll4/i;->e:[I

    iget-object v5, v1, Ll4/i;->f:[I

    move-object/from16 v31, v4

    iget-object v4, v1, Ll4/i;->g:[J

    move-object/from16 v32, v4

    iget-object v4, v1, Ll4/i;->h:[Z

    move-object/from16 v40, v4

    move-object/from16 v39, v5

    iget-wide v4, v14, Ll4/g;->c:J

    iget v14, v14, Ll4/g;->b:I

    move-wide/from16 v37, v4

    sget v4, Ll4/g;->j:I

    if-ne v14, v4, :cond_31d

    and-int/lit8 v4, v11, 0x1

    if-eqz v4, :cond_31d

    const/4 v4, 0x1

    goto :goto_31e

    :cond_31d
    const/4 v4, 0x0

    :goto_31e
    move-wide/from16 v33, v19

    const/4 v5, 0x0

    :goto_321
    if-ge v5, v3, :cond_3a3

    if-eqz v23, :cond_32a

    invoke-virtual {v12}, Lb5/m;->q()I

    move-result v14

    goto :goto_32c

    :cond_32a
    iget v14, v15, Ll4/c;->b:I

    :goto_32c
    if-eqz v24, :cond_337

    invoke-virtual {v12}, Lb5/m;->q()I

    move-result v19

    move/from16 v11, v19

    const/16 v19, 0x10

    goto :goto_33b

    :cond_337
    const/16 v19, 0x10

    iget v11, v15, Ll4/c;->c:I

    :goto_33b
    if-nez v5, :cond_344

    if-eqz v22, :cond_344

    move/from16 v20, v3

    move/from16 v3, v28

    goto :goto_355

    :cond_344
    if-eqz v25, :cond_351

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v20

    move/from16 v43, v20

    move/from16 v20, v3

    move/from16 v3, v43

    goto :goto_355

    :cond_351
    move/from16 v20, v3

    iget v3, v15, Ll4/c;->d:I

    :goto_355
    if-eqz v13, :cond_368

    move/from16 v41, v3

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    move/from16 v42, v4

    int-to-long v3, v3

    div-long v3, v3, v37

    long-to-int v4, v3

    aput v4, v39, v5

    goto :goto_370

    :cond_368
    move/from16 v41, v3

    move/from16 v42, v4

    const/16 v17, 0x0

    aput v17, v39, v5

    :goto_370
    const-wide/16 v35, 0x3e8

    invoke-static/range {v33 .. v38}, Lb5/r;->m(JJJ)J

    move-result-wide v3

    move-wide/from16 v43, v33

    move-wide/from16 v33, v3

    move-wide/from16 v3, v43

    sub-long v33, v33, v29

    aput-wide v33, v32, v5

    aput v11, v31, v5

    shr-int/lit8 v11, v41, 0x10

    const/16 v16, 0x1

    and-int/lit8 v11, v11, 0x1

    if-nez v11, :cond_390

    if-eqz v42, :cond_38e

    if-nez v5, :cond_390

    :cond_38e
    const/4 v11, 0x1

    goto :goto_391

    :cond_390
    const/4 v11, 0x0

    :goto_391
    aput-boolean v11, v40, v5

    move/from16 v33, v5

    move-object v11, v6

    int-to-long v5, v14

    add-long/2addr v3, v5

    add-int/lit8 v5, v33, 0x1

    move-wide/from16 v33, v3

    move-object v6, v11

    move/from16 v3, v20

    move/from16 v4, v42

    goto/16 :goto_321

    :cond_3a3
    move-object v11, v6

    move-wide/from16 v3, v33

    const/16 v19, 0x10

    iput-wide v3, v1, Ll4/i;->o:J

    sget v3, Ll4/a;->d0:I

    invoke-virtual {v2, v3}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    if-eqz v3, :cond_42e

    iget-object v4, v8, Ll4/d$a;->c:Ll4/g;

    iget-object v4, v4, Ll4/g;->f:[Ll4/h;

    iget-object v5, v1, Ll4/i;->a:Ll4/c;

    iget v5, v5, Ll4/c;->a:I

    aget-object v4, v4, v5

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    iget v4, v4, Ll4/h;->a:I

    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v5

    const/4 v12, 0x1

    and-int/2addr v5, v12

    if-ne v5, v12, :cond_3d0

    invoke-virtual {v3, v13}, Lb5/m;->x(I)V

    :cond_3d0
    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v5

    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v6

    iget v8, v1, Ll4/i;->d:I

    if-ne v6, v8, :cond_417

    if-nez v5, :cond_3f3

    iget-object v5, v1, Ll4/i;->j:[Z

    const/4 v8, 0x0

    const/4 v12, 0x0

    :goto_3e2
    if-ge v8, v6, :cond_400

    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v13

    add-int/2addr v12, v13

    if-le v13, v4, :cond_3ed

    const/4 v13, 0x1

    goto :goto_3ee

    :cond_3ed
    const/4 v13, 0x0

    :goto_3ee
    aput-boolean v13, v5, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3e2

    :cond_3f3
    if-le v5, v4, :cond_3f7

    const/4 v3, 0x1

    goto :goto_3f8

    :cond_3f7
    const/4 v3, 0x0

    :goto_3f8
    mul-int v12, v5, v6

    iget-object v4, v1, Ll4/i;->j:[Z

    const/4 v5, 0x0

    invoke-static {v4, v5, v6, v3}, Ljava/util/Arrays;->fill([ZIIZ)V

    :cond_400
    iget-object v3, v1, Ll4/i;->l:Lb5/m;

    if-eqz v3, :cond_408

    iget v3, v3, Lb5/m;->c:I

    if-ge v3, v12, :cond_40f

    :cond_408
    new-instance v3, Lb5/m;

    invoke-direct {v3, v12}, Lb5/m;-><init>(I)V

    iput-object v3, v1, Ll4/i;->l:Lb5/m;

    :cond_40f
    iput v12, v1, Ll4/i;->k:I

    const/4 v12, 0x1

    iput-boolean v12, v1, Ll4/i;->i:Z

    iput-boolean v12, v1, Ll4/i;->m:Z

    goto :goto_42e

    :cond_417
    new-instance v2, Lc4/b0;

    const-string v3, "Length mismatch: "

    const-string v4, ", "

    invoke-static {v6, v3, v4}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v1, v1, Ll4/i;->d:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_42e
    :goto_42e
    sget v3, Ll4/a;->e0:I

    invoke-virtual {v2, v3}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    if-eqz v3, :cond_470

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v4

    and-int/lit8 v5, v4, 0x1

    const/4 v12, 0x1

    if-ne v5, v12, :cond_449

    invoke-virtual {v3, v13}, Lb5/m;->x(I)V

    :cond_449
    invoke-virtual {v3}, Lb5/m;->q()I

    move-result v5

    if-ne v5, v12, :cond_464

    invoke-static {v4}, Ll4/a;->b(I)I

    move-result v4

    iget-wide v5, v1, Ll4/i;->c:J

    if-nez v4, :cond_45c

    invoke-virtual {v3}, Lb5/m;->o()J

    move-result-wide v3

    goto :goto_460

    :cond_45c
    invoke-virtual {v3}, Lb5/m;->r()J

    move-result-wide v3

    :goto_460
    add-long/2addr v5, v3

    iput-wide v5, v1, Ll4/i;->c:J

    goto :goto_470

    :cond_464
    new-instance v1, Lc4/b0;

    const-string v2, "Unexpected saio entry count: "

    invoke-static {v5, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_470
    :goto_470
    sget v3, Ll4/a;->i0:I

    invoke-virtual {v2, v3}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    if-eqz v3, :cond_47e

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    const/4 v5, 0x0

    invoke-static {v3, v5, v1}, Ll4/d;->c(Lb5/m;ILl4/i;)V

    :cond_47e
    sget v3, Ll4/a;->f0:I

    invoke-virtual {v2, v3}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v3

    sget v4, Ll4/a;->g0:I

    invoke-virtual {v2, v4}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v2

    if-eqz v3, :cond_51d

    if-eqz v2, :cond_51d

    iget-object v3, v3, Ll4/a$b;->O0:Lb5/m;

    iget-object v2, v2, Ll4/a$b;->O0:Lb5/m;

    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v4

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v5

    sget v6, Ll4/d;->w:I

    if-eq v5, v6, :cond_4a5

    goto/16 :goto_51d

    :cond_4a5
    invoke-static {v4}, Ll4/a;->b(I)I

    move-result v4

    const/4 v5, 0x4

    const/4 v12, 0x1

    if-ne v4, v12, :cond_4b0

    invoke-virtual {v3, v5}, Lb5/m;->x(I)V

    :cond_4b0
    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v3

    if-ne v3, v12, :cond_515

    const/16 v13, 0x8

    invoke-virtual {v2, v13}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v4

    if-eq v4, v6, :cond_4c6

    goto :goto_51e

    :cond_4c6
    invoke-static {v3}, Ll4/a;->b(I)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v12, :cond_4de

    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v5

    cmp-long v3, v5, v26

    if-eqz v3, :cond_4d6

    goto :goto_4e3

    :cond_4d6
    new-instance v1, Lc4/b0;

    const-string v2, "Variable length decription in sgpd found (unsupported)"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4de
    if-lt v3, v4, :cond_4e3

    invoke-virtual {v2, v5}, Lb5/m;->x(I)V

    :cond_4e3
    :goto_4e3
    invoke-virtual {v2}, Lb5/m;->o()J

    move-result-wide v5

    const-wide/16 v12, 0x1

    cmp-long v3, v5, v12

    if-nez v3, :cond_50d

    invoke-virtual {v2, v4}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    const/4 v12, 0x1

    if-ne v3, v12, :cond_51e

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v3

    const/16 v4, 0x10

    new-array v5, v4, [B

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v5, v4}, Lb5/m;->c(I[BI)V

    iput-boolean v12, v1, Ll4/i;->i:Z

    new-instance v2, Ll4/h;

    invoke-direct {v2, v3, v5}, Ll4/h;-><init>(I[B)V

    iput-object v2, v1, Ll4/i;->n:Ll4/h;

    goto :goto_51e

    :cond_50d
    new-instance v1, Lc4/b0;

    const-string v2, "Entry count in sgpd != 1 (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_515
    new-instance v1, Lc4/b0;

    const-string v2, "Entry count in sbgp != 1 (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_51d
    :goto_51d
    const/4 v12, 0x1

    :cond_51e
    :goto_51e
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_523
    if-ge v3, v2, :cond_562

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll4/a$b;

    iget v5, v4, Ll4/a;->a:I

    sget v6, Ll4/a;->h0:I

    if-ne v5, v6, :cond_54d

    iget-object v4, v4, Ll4/a$b;->O0:Lb5/m;

    const/16 v13, 0x8

    invoke-virtual {v4, v13}, Lb5/m;->w(I)V

    iget-object v5, v0, Ll4/d;->i:[B

    const/4 v6, 0x0

    const/16 v8, 0x10

    invoke-virtual {v4, v6, v5, v8}, Lb5/m;->c(I[BI)V

    sget-object v6, Ll4/d;->x:[B

    invoke-static {v5, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-nez v5, :cond_549

    goto :goto_551

    :cond_549
    invoke-static {v4, v8, v1}, Ll4/d;->c(Lb5/m;ILl4/i;)V

    goto :goto_551

    :cond_54d
    const/16 v8, 0x10

    const/16 v13, 0x8

    :goto_551
    add-int/lit8 v3, v3, 0x1

    goto :goto_523

    :cond_554
    new-instance v1, Lc4/b0;

    const-string v2, "Trun count in traf != 1 (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_55c
    move/from16 v18, v1

    :goto_55e
    move-object/from16 v21, v5

    move-object v11, v6

    const/4 v12, 0x1

    :cond_562
    const/16 v13, 0x8

    add-int/lit8 v9, v9, 0x1

    move-object v6, v11

    move/from16 v1, v18

    move-object/from16 v5, v21

    goto/16 :goto_15f

    :cond_56d
    move-object/from16 v21, v5

    invoke-static/range {v21 .. v21}, Ll4/d;->a(Ljava/util/List;)Lh4/a$a;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v2, v0, Ll4/d;->u:Li4/f;

    invoke-interface {v2, v1}, Li4/f;->f(Lh4/a;)V

    goto/16 :goto_2

    :cond_57c
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll4/a$a;

    iget-object v1, v1, Ll4/a$a;->Q0:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_58f
    const/4 v5, 0x0

    iput v5, v0, Ll4/d;->k:I

    iput v5, v0, Ll4/d;->n:I

    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ll4/f;->a(Li4/b;Z)Z

    move-result p1

    return p1
.end method

.method public final f(Li4/f;)V
    .registers 6

    iput-object p1, p0, Ll4/d;->u:Li4/f;

    iget-object v0, p0, Ll4/d;->c:Ll4/g;

    if-eqz v0, :cond_2b

    new-instance v1, Ll4/d$a;

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Li4/f;->k(I)Li4/m;

    move-result-object p1

    invoke-direct {v1, p1}, Ll4/d$a;-><init>(Li4/m;)V

    new-instance v3, Ll4/c;

    invoke-direct {v3, v2, v2, v2, v2}, Ll4/c;-><init>(IIII)V

    iput-object v0, v1, Ll4/d$a;->c:Ll4/g;

    iput-object v3, v1, Ll4/d$a;->d:Ll4/c;

    iget-object v0, v0, Ll4/g;->e:Lcom/google/android/exoplayer/MediaFormat;

    invoke-interface {p1, v0}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    invoke-virtual {v1}, Ll4/d$a;->a()V

    iget-object p1, p0, Ll4/d;->d:Landroid/util/SparseArray;

    invoke-virtual {p1, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object p1, p0, Ll4/d;->u:Li4/f;

    invoke-interface {p1}, Li4/f;->e()V

    :cond_2b
    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_4
    iget v2, v0, Ll4/d;->k:I

    iget-object v3, v0, Ll4/d;->j:Ljava/util/Stack;

    const/16 v4, 0x8

    const/4 v5, -0x1

    iget-object v6, v0, Ll4/d;->d:Landroid/util/SparseArray;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_2c1

    const/4 v11, 0x4

    if-eq v2, v10, :cond_1ea

    const-wide v3, 0x7fffffffffffffffL

    const/4 v12, 0x3

    if-eq v2, v8, :cond_199

    if-ne v2, v12, :cond_e3

    iget-object v2, v0, Ll4/d;->q:Ll4/d$a;

    if-nez v2, :cond_7d

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_29
    if-ge v13, v2, :cond_49

    invoke-virtual {v6, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ll4/d$a;

    const/16 p2, 0x2

    iget v8, v15, Ll4/d$a;->e:I

    iget-object v12, v15, Ll4/d$a;->a:Ll4/i;

    iget v7, v12, Ll4/i;->d:I

    if-ne v8, v7, :cond_3c

    goto :goto_44

    :cond_3c
    iget-wide v7, v12, Ll4/i;->b:J

    cmp-long v12, v7, v3

    if-gez v12, :cond_44

    move-wide v3, v7

    move-object v14, v15

    :cond_44
    :goto_44
    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x2

    const/4 v12, 0x3

    goto :goto_29

    :cond_49
    const/16 p2, 0x2

    iput-object v14, v0, Ll4/d;->q:Ll4/d$a;

    if-nez v14, :cond_67

    iget-wide v2, v0, Ll4/d;->p:J

    iget-wide v4, v1, Li4/b;->c:J

    sub-long/2addr v2, v4

    long-to-int v3, v2

    if-ltz v3, :cond_5f

    invoke-virtual {v1, v3}, Li4/b;->f(I)V

    iput v9, v0, Ll4/d;->k:I

    iput v9, v0, Ll4/d;->n:I

    goto :goto_4

    :cond_5f
    new-instance v1, Lc4/b0;

    const-string v2, "Offset to end of mdat was negative."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_67
    iget-object v2, v14, Ll4/d$a;->a:Ll4/i;

    iget-wide v2, v2, Ll4/i;->b:J

    iget-wide v6, v1, Li4/b;->c:J

    sub-long/2addr v2, v6

    long-to-int v3, v2

    if-gez v3, :cond_79

    const-string v2, "FragmentedMp4Extractor"

    const-string v3, "Ignoring negative offset to sample data."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    :cond_79
    invoke-virtual {v1, v3}, Li4/b;->f(I)V

    goto :goto_7f

    :cond_7d
    const/16 p2, 0x2

    :goto_7f
    iget-object v2, v0, Ll4/d;->q:Ll4/d$a;

    iget-object v3, v2, Ll4/d$a;->a:Ll4/i;

    iget-object v4, v3, Ll4/i;->e:[I

    iget v6, v2, Ll4/d$a;->e:I

    aget v4, v4, v6

    iput v4, v0, Ll4/d;->r:I

    iget-boolean v4, v3, Ll4/i;->i:Z

    if-eqz v4, :cond_dc

    iget-object v4, v3, Ll4/i;->l:Lb5/m;

    iget-object v7, v3, Ll4/i;->a:Ll4/c;

    iget v7, v7, Ll4/c;->a:I

    iget-object v8, v3, Ll4/i;->n:Ll4/h;

    if-eqz v8, :cond_9a

    goto :goto_a0

    :cond_9a
    iget-object v8, v2, Ll4/d$a;->c:Ll4/g;

    iget-object v8, v8, Ll4/g;->f:[Ll4/h;

    aget-object v8, v8, v7

    :goto_a0
    iget v7, v8, Ll4/h;->a:I

    iget-object v3, v3, Ll4/i;->j:[Z

    aget-boolean v3, v3, v6

    iget-object v6, v0, Ll4/d;->g:Lb5/m;

    iget-object v8, v6, Lb5/m;->a:[B

    if-eqz v3, :cond_af

    const/16 v12, 0x80

    goto :goto_b0

    :cond_af
    const/4 v12, 0x0

    :goto_b0
    or-int/2addr v12, v7

    int-to-byte v12, v12

    aput-byte v12, v8, v9

    invoke-virtual {v6, v9}, Lb5/m;->w(I)V

    iget-object v2, v2, Ll4/d$a;->b:Li4/m;

    invoke-interface {v2, v10, v6}, Li4/m;->i(ILb5/m;)V

    invoke-interface {v2, v7, v4}, Li4/m;->i(ILb5/m;)V

    if-nez v3, :cond_c3

    add-int/2addr v7, v10

    goto :goto_d4

    :cond_c3
    invoke-virtual {v4}, Lb5/m;->s()I

    move-result v3

    const/4 v6, -0x2

    invoke-virtual {v4, v6}, Lb5/m;->x(I)V

    mul-int/lit8 v3, v3, 0x6

    add-int/lit8 v3, v3, 0x2

    invoke-interface {v2, v3, v4}, Li4/m;->i(ILb5/m;)V

    add-int/2addr v7, v10

    add-int/2addr v7, v3

    :goto_d4
    iput v7, v0, Ll4/d;->s:I

    iget v2, v0, Ll4/d;->r:I

    add-int/2addr v2, v7

    iput v2, v0, Ll4/d;->r:I

    goto :goto_de

    :cond_dc
    iput v9, v0, Ll4/d;->s:I

    :goto_de
    iput v11, v0, Ll4/d;->k:I

    iput v9, v0, Ll4/d;->t:I

    goto :goto_e5

    :cond_e3
    const/16 p2, 0x2

    :goto_e5
    iget-object v2, v0, Ll4/d;->q:Ll4/d$a;

    iget-object v3, v2, Ll4/d$a;->a:Ll4/i;

    iget-object v4, v2, Ll4/d$a;->c:Ll4/g;

    iget-object v6, v2, Ll4/d$a;->b:Li4/m;

    iget v2, v2, Ll4/d$a;->e:I

    iget v7, v4, Ll4/g;->i:I

    if-eq v7, v5, :cond_139

    iget-object v5, v0, Ll4/d;->f:Lb5/m;

    iget-object v8, v5, Lb5/m;->a:[B

    aput-byte v9, v8, v9

    aput-byte v9, v8, v10

    aput-byte v9, v8, p2

    rsub-int/lit8 v8, v7, 0x4

    :goto_ff
    iget v12, v0, Ll4/d;->s:I

    iget v13, v0, Ll4/d;->r:I

    if-ge v12, v13, :cond_14a

    iget v12, v0, Ll4/d;->t:I

    if-nez v12, :cond_12a

    iget-object v12, v5, Lb5/m;->a:[B

    invoke-virtual {v1, v12, v8, v7, v9}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v5, v9}, Lb5/m;->w(I)V

    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v12

    iput v12, v0, Ll4/d;->t:I

    iget-object v12, v0, Ll4/d;->e:Lb5/m;

    invoke-virtual {v12, v9}, Lb5/m;->w(I)V

    invoke-interface {v6, v11, v12}, Li4/m;->i(ILb5/m;)V

    iget v12, v0, Ll4/d;->s:I

    add-int/2addr v12, v11

    iput v12, v0, Ll4/d;->s:I

    iget v12, v0, Ll4/d;->r:I

    add-int/2addr v12, v8

    iput v12, v0, Ll4/d;->r:I

    goto :goto_ff

    :cond_12a
    invoke-interface {v6, v1, v12, v9}, Li4/m;->j(Li4/b;IZ)I

    move-result v12

    iget v13, v0, Ll4/d;->s:I

    add-int/2addr v13, v12

    iput v13, v0, Ll4/d;->s:I

    iget v13, v0, Ll4/d;->t:I

    sub-int/2addr v13, v12

    iput v13, v0, Ll4/d;->t:I

    goto :goto_ff

    :cond_139
    :goto_139
    iget v5, v0, Ll4/d;->s:I

    iget v7, v0, Ll4/d;->r:I

    if-ge v5, v7, :cond_14a

    sub-int/2addr v7, v5

    invoke-interface {v6, v1, v7, v9}, Li4/m;->j(Li4/b;IZ)I

    move-result v5

    iget v7, v0, Ll4/d;->s:I

    add-int/2addr v7, v5

    iput v7, v0, Ll4/d;->s:I

    goto :goto_139

    :cond_14a
    iget-object v1, v3, Ll4/i;->g:[J

    aget-wide v7, v1, v2

    iget-object v1, v3, Ll4/i;->f:[I

    aget v1, v1, v2

    int-to-long v11, v1

    add-long/2addr v7, v11

    const-wide/16 v11, 0x3e8

    mul-long v19, v7, v11

    iget-boolean v1, v3, Ll4/i;->i:Z

    if-eqz v1, :cond_15e

    const/4 v8, 0x2

    goto :goto_15f

    :cond_15e
    const/4 v8, 0x0

    :goto_15f
    iget-object v5, v3, Ll4/i;->h:[Z

    aget-boolean v2, v5, v2

    or-int v21, v8, v2

    iget-object v2, v3, Ll4/i;->a:Ll4/c;

    iget v2, v2, Ll4/c;->a:I

    if-eqz v1, :cond_17a

    iget-object v1, v3, Ll4/i;->n:Ll4/h;

    if-eqz v1, :cond_172

    :goto_16f
    iget-object v1, v1, Ll4/h;->b:[B

    goto :goto_177

    :cond_172
    iget-object v1, v4, Ll4/g;->f:[Ll4/h;

    aget-object v1, v1, v2

    goto :goto_16f

    :goto_177
    move-object/from16 v24, v1

    goto :goto_17c

    :cond_17a
    const/16 v24, 0x0

    :goto_17c
    iget v1, v0, Ll4/d;->r:I

    const/16 v23, 0x0

    move/from16 v22, v1

    move-object/from16 v18, v6

    invoke-interface/range {v18 .. v24}, Li4/m;->g(JIII[B)V

    iget-object v1, v0, Ll4/d;->q:Ll4/d$a;

    iget v2, v1, Ll4/d$a;->e:I

    add-int/2addr v2, v10

    iput v2, v1, Ll4/d$a;->e:I

    iget v1, v3, Ll4/i;->d:I

    if-ne v2, v1, :cond_195

    const/4 v1, 0x0

    iput-object v1, v0, Ll4/d;->q:Ll4/d$a;

    :cond_195
    const/4 v1, 0x3

    iput v1, v0, Ll4/d;->k:I

    return v9

    :cond_199
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_19f
    if-ge v5, v2, :cond_1be

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ll4/d$a;

    iget-object v8, v8, Ll4/d$a;->a:Ll4/i;

    iget-boolean v10, v8, Ll4/i;->m:Z

    if-eqz v10, :cond_1bb

    iget-wide v10, v8, Ll4/i;->c:J

    cmp-long v8, v10, v3

    if-gez v8, :cond_1bb

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll4/d$a;

    move-object v7, v3

    move-wide v3, v10

    :cond_1bb
    add-int/lit8 v5, v5, 0x1

    goto :goto_19f

    :cond_1be
    if-nez v7, :cond_1c5

    const/4 v2, 0x3

    iput v2, v0, Ll4/d;->k:I

    goto/16 :goto_4

    :cond_1c5
    iget-wide v5, v1, Li4/b;->c:J

    sub-long/2addr v3, v5

    long-to-int v2, v3

    if-ltz v2, :cond_1e2

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    iget-object v2, v7, Ll4/d$a;->a:Ll4/i;

    iget-object v3, v2, Ll4/i;->l:Lb5/m;

    iget-object v3, v3, Lb5/m;->a:[B

    iget v4, v2, Ll4/i;->k:I

    invoke-virtual {v1, v3, v9, v4, v9}, Li4/b;->e([BIIZ)Z

    iget-object v3, v2, Ll4/i;->l:Lb5/m;

    invoke-virtual {v3, v9}, Lb5/m;->w(I)V

    iput-boolean v9, v2, Ll4/i;->m:Z

    goto/16 :goto_4

    :cond_1e2
    new-instance v1, Lc4/b0;

    const-string v2, "Offset to encryption data was negative."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1ea
    const/16 p2, 0x2

    iget-wide v5, v0, Ll4/d;->m:J

    long-to-int v2, v5

    iget v5, v0, Ll4/d;->n:I

    sub-int/2addr v2, v5

    iget-object v5, v0, Ll4/d;->o:Lb5/m;

    if-eqz v5, :cond_2b7

    iget-object v5, v5, Lb5/m;->a:[B

    invoke-virtual {v1, v5, v4, v2, v9}, Li4/b;->e([BIIZ)Z

    new-instance v2, Ll4/a$b;

    iget v5, v0, Ll4/d;->l:I

    iget-object v6, v0, Ll4/d;->o:Lb5/m;

    invoke-direct {v2, v5, v6}, Ll4/a$b;-><init>(ILb5/m;)V

    iget-wide v7, v1, Li4/b;->c:J

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_219

    invoke-virtual {v3}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll4/a$a;

    iget-object v3, v3, Ll4/a$a;->P0:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2ba

    :cond_219
    sget v2, Ll4/a;->B:I

    if-ne v5, v2, :cond_2ba

    invoke-virtual {v6, v4}, Lb5/m;->w(I)V

    invoke-virtual {v6}, Lb5/m;->e()I

    move-result v2

    invoke-static {v2}, Ll4/a;->b(I)I

    move-result v2

    invoke-virtual {v6, v11}, Lb5/m;->x(I)V

    invoke-virtual {v6}, Lb5/m;->o()J

    move-result-wide v16

    if-nez v2, :cond_23d

    invoke-virtual {v6}, Lb5/m;->o()J

    move-result-wide v2

    invoke-virtual {v6}, Lb5/m;->o()J

    move-result-wide v4

    :goto_239
    add-long/2addr v4, v7

    move-wide v12, v2

    const/4 v2, 0x2

    goto :goto_246

    :cond_23d
    invoke-virtual {v6}, Lb5/m;->r()J

    move-result-wide v2

    invoke-virtual {v6}, Lb5/m;->r()J

    move-result-wide v4

    goto :goto_239

    :goto_246
    invoke-virtual {v6, v2}, Lb5/m;->x(I)V

    invoke-virtual {v6}, Lb5/m;->s()I

    move-result v2

    new-array v3, v2, [I

    new-array v7, v2, [J

    new-array v8, v2, [J

    new-array v14, v2, [J

    move-object/from16 v18, v14

    const-wide/32 v14, 0xf4240

    move-object/from16 v9, v18

    invoke-static/range {v12 .. v17}, Lb5/r;->m(JJJ)J

    move-result-wide v14

    move-wide/from16 v18, v14

    move-wide v13, v12

    const/4 v12, 0x0

    :goto_264
    if-ge v12, v2, :cond_2a9

    invoke-virtual {v6}, Lb5/m;->e()I

    move-result v15

    const/high16 v20, -0x80000000

    and-int v20, v15, v20

    if-nez v20, :cond_2a1

    invoke-virtual {v6}, Lb5/m;->o()J

    move-result-wide v20

    const v22, 0x7fffffff

    and-int v15, v15, v22

    aput v15, v3, v12

    aput-wide v4, v7, v12

    aput-wide v18, v9, v12

    add-long v13, v13, v20

    move/from16 v19, v12

    move-wide v12, v13

    const-wide/32 v14, 0xf4240

    invoke-static/range {v12 .. v17}, Lb5/r;->m(JJJ)J

    move-result-wide v14

    aget-wide v20, v9, v19

    sub-long v20, v14, v20

    aput-wide v20, v8, v19

    invoke-virtual {v6, v11}, Lb5/m;->x(I)V

    aget v11, v3, v19

    int-to-long v10, v11

    add-long/2addr v4, v10

    add-int/lit8 v10, v19, 0x1

    move-wide/from16 v18, v14

    const/4 v11, 0x4

    move-wide v13, v12

    move v12, v10

    const/4 v10, 0x1

    goto :goto_264

    :cond_2a1
    new-instance v1, Lc4/b0;

    const-string v2, "Unhandled indirect reference"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2a9
    new-instance v2, Li4/a;

    invoke-direct {v2, v3, v7, v8, v9}, Li4/a;-><init>([I[J[J[J)V

    iget-object v3, v0, Ll4/d;->u:Li4/f;

    invoke-interface {v3, v2}, Li4/f;->d(Li4/l;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Ll4/d;->v:Z

    goto :goto_2ba

    :cond_2b7
    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    :cond_2ba
    :goto_2ba
    iget-wide v2, v1, Li4/b;->c:J

    invoke-virtual {v0, v2, v3}, Ll4/d;->d(J)V

    goto/16 :goto_4

    :cond_2c1
    iget v2, v0, Ll4/d;->n:I

    iget-object v7, v0, Ll4/d;->h:Lb5/m;

    if-nez v2, :cond_2e3

    iget-object v2, v7, Lb5/m;->a:[B

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual {v1, v2, v8, v4, v9}, Li4/b;->e([BIIZ)Z

    move-result v2

    if-nez v2, :cond_2d2

    return v5

    :cond_2d2
    iput v4, v0, Ll4/d;->n:I

    invoke-virtual {v7, v8}, Lb5/m;->w(I)V

    invoke-virtual {v7}, Lb5/m;->o()J

    move-result-wide v8

    iput-wide v8, v0, Ll4/d;->m:J

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v2

    iput v2, v0, Ll4/d;->l:I

    :cond_2e3
    iget-wide v8, v0, Ll4/d;->m:J

    const-wide/16 v10, 0x1

    cmp-long v2, v8, v10

    if-nez v2, :cond_2fc

    iget-object v2, v7, Lb5/m;->a:[B

    const/4 v8, 0x0

    invoke-virtual {v1, v2, v4, v4, v8}, Li4/b;->e([BIIZ)Z

    iget v2, v0, Ll4/d;->n:I

    add-int/2addr v2, v4

    iput v2, v0, Ll4/d;->n:I

    invoke-virtual {v7}, Lb5/m;->r()J

    move-result-wide v8

    iput-wide v8, v0, Ll4/d;->m:J

    :cond_2fc
    iget-wide v8, v0, Ll4/d;->m:J

    iget v2, v0, Ll4/d;->n:I

    int-to-long v10, v2

    cmp-long v2, v8, v10

    if-ltz v2, :cond_42b

    iget-wide v8, v1, Li4/b;->c:J

    sub-long/2addr v8, v10

    iget v2, v0, Ll4/d;->l:I

    sget v5, Ll4/a;->L:I

    if-ne v2, v5, :cond_324

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v5, 0x0

    :goto_313
    if-ge v5, v2, :cond_324

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ll4/d$a;

    iget-object v10, v10, Ll4/d$a;->a:Ll4/i;

    iput-wide v8, v10, Ll4/i;->c:J

    iput-wide v8, v10, Ll4/i;->b:J

    add-int/lit8 v5, v5, 0x1

    goto :goto_313

    :cond_324
    iget v2, v0, Ll4/d;->l:I

    sget v5, Ll4/a;->i:I

    if-ne v2, v5, :cond_345

    const/4 v5, 0x0

    iput-object v5, v0, Ll4/d;->q:Ll4/d$a;

    iget-wide v2, v0, Ll4/d;->m:J

    add-long/2addr v8, v2

    iput-wide v8, v0, Ll4/d;->p:J

    iget-boolean v2, v0, Ll4/d;->v:Z

    if-nez v2, :cond_340

    iget-object v2, v0, Ll4/d;->u:Li4/f;

    sget-object v3, Li4/l;->a:Li4/l$a;

    invoke-interface {v2, v3}, Li4/f;->d(Li4/l;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Ll4/d;->v:Z

    :cond_340
    const/4 v2, 0x2

    iput v2, v0, Ll4/d;->k:I

    goto/16 :goto_4

    :cond_345
    sget v5, Ll4/a;->C:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->E:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->F:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->G:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->H:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->L:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->M:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->N:I

    if-eq v2, v5, :cond_404

    sget v5, Ll4/a;->Q:I

    if-ne v2, v5, :cond_36b

    goto/16 :goto_404

    :cond_36b
    sget v3, Ll4/a;->T:I

    const-wide/32 v5, 0x7fffffff

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->S:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->D:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->B:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->U:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->x:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->y:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->P:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->z:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->A:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->V:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->d0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->e0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->i0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->f0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->g0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->h0:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->R:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->O:I

    if-eq v2, v3, :cond_3d5

    sget v3, Ll4/a;->F0:I

    if-ne v2, v3, :cond_3bf

    goto :goto_3d5

    :cond_3bf
    iget-wide v2, v0, Ll4/d;->m:J

    cmp-long v4, v2, v5

    if-gtz v4, :cond_3cd

    const/4 v5, 0x0

    iput-object v5, v0, Ll4/d;->o:Lb5/m;

    const/4 v2, 0x1

    iput v2, v0, Ll4/d;->k:I

    goto/16 :goto_4

    :cond_3cd
    new-instance v1, Lc4/b0;

    const-string v2, "Skipping atom with length > 2147483647 (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d5
    :goto_3d5
    iget v2, v0, Ll4/d;->n:I

    if-ne v2, v4, :cond_3fc

    iget-wide v2, v0, Ll4/d;->m:J

    cmp-long v8, v2, v5

    if-gtz v8, :cond_3f4

    new-instance v5, Lb5/m;

    long-to-int v3, v2

    invoke-direct {v5, v3}, Lb5/m;-><init>(I)V

    iput-object v5, v0, Ll4/d;->o:Lb5/m;

    iget-object v2, v7, Lb5/m;->a:[B

    iget-object v3, v5, Lb5/m;->a:[B

    const/4 v8, 0x0

    invoke-static {v2, v8, v3, v8, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v2, 0x1

    iput v2, v0, Ll4/d;->k:I

    goto/16 :goto_4

    :cond_3f4
    new-instance v1, Lc4/b0;

    const-string v2, "Leaf atom with length > 2147483647 (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3fc
    new-instance v1, Lc4/b0;

    const-string v2, "Leaf atom defines extended atom size (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_404
    :goto_404
    iget-wide v4, v1, Li4/b;->c:J

    iget-wide v6, v0, Ll4/d;->m:J

    add-long/2addr v4, v6

    const-wide/16 v6, 0x8

    sub-long/2addr v4, v6

    new-instance v2, Ll4/a$a;

    iget v6, v0, Ll4/d;->l:I

    invoke-direct {v2, v6, v4, v5}, Ll4/a$a;-><init>(IJ)V

    invoke-virtual {v3, v2}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    iget-wide v2, v0, Ll4/d;->m:J

    iget v6, v0, Ll4/d;->n:I

    int-to-long v6, v6

    cmp-long v8, v2, v6

    if-nez v8, :cond_424

    invoke-virtual {v0, v4, v5}, Ll4/d;->d(J)V

    goto/16 :goto_4

    :cond_424
    const/4 v8, 0x0

    iput v8, v0, Ll4/d;->k:I

    iput v8, v0, Ll4/d;->n:I

    goto/16 :goto_4

    :cond_42b
    new-instance v1, Lc4/b0;

    const-string v2, "Atom size less than header length (unsupported)."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class l4.d.a (l4.d$a)
.class public final Ll4/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll4/i;

.field public final b:Li4/m;

.field public c:Ll4/g;

.field public d:Ll4/c;

.field public e:I


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ll4/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ll4/d$a;->a:Ll4/i;

    iput-object p1, p0, Ll4/d$a;->b:Li4/m;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Ll4/d$a;->a:Ll4/i;

    const/4 v1, 0x0

    iput v1, v0, Ll4/i;->d:I

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Ll4/i;->o:J

    iput-boolean v1, v0, Ll4/i;->i:Z

    iput-boolean v1, v0, Ll4/i;->m:Z

    const/4 v2, 0x0

    iput-object v2, v0, Ll4/i;->n:Ll4/h;

    iput v1, p0, Ll4/d$a;->e:I

    return-void
.end method
