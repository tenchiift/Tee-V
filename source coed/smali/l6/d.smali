###### Class l6.d (l6.d)
.class public final Ll6/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll6/h;


# static fields
.field public static final c:[I


# instance fields
.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Ll6/d;->c:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x8
        0xd
        0xb
        0x2
        0x0
        0x1
        0x7
    .end array-data
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll6/d;->b:I

    return-void
.end method

.method public static b(ILjava/util/ArrayList;)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x7

    if-ge v0, v1, :cond_e

    sget-object v1, Ll6/d;->c:[I

    aget v1, v1, v0

    if-ne v1, p0, :cond_b

    goto :goto_f

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    const/4 v0, -0x1

    :goto_f
    const/4 v1, -0x1

    if-eq v0, v1, :cond_24

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_24

    :cond_1d
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    :goto_24
    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ld7/g0;Ljava/util/Map;Ll5/e;)Ll6/b;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v3, p4

    move-object/from16 v7, p6

    iget-object v1, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v1}, La1/h;->k(Ljava/lang/String;)I

    move-result v8

    const-string v1, "Content-Type"

    move-object/from16 v2, p5

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v9, 0x0

    if-eqz v1, :cond_27

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_27

    :cond_20
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v1, 0x0

    :goto_28
    invoke-static {v1}, La1/h;->k(Ljava/lang/String;)I

    move-result v11

    invoke-static/range {p1 .. p1}, La1/h;->l(Landroid/net/Uri;)I

    move-result v12

    new-instance v13, Ljava/util/ArrayList;

    const/4 v14, 0x7

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v8, v13}, Ll6/d;->b(ILjava/util/ArrayList;)V

    invoke-static {v11, v13}, Ll6/d;->b(ILjava/util/ArrayList;)V

    invoke-static {v12, v13}, Ll6/d;->b(ILjava/util/ArrayList;)V

    const/4 v1, 0x0

    :goto_40
    if-ge v1, v14, :cond_4c

    sget-object v2, Ll6/d;->c:[I

    aget v2, v2, v1

    invoke-static {v2, v13}, Ll6/d;->b(ILjava/util/ArrayList;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    :cond_4c
    iput v9, v7, Ll5/e;->f:I

    const/4 v1, 0x0

    const/4 v15, 0x0

    :goto_50
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v15, v2, :cond_173

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v4, 0xb

    if-eqz v2, :cond_13c

    const/4 v5, 0x1

    if-eq v2, v5, :cond_132

    const/4 v6, 0x2

    if-eq v2, v6, :cond_127

    if-eq v2, v14, :cond_11a

    const/16 p1, 0x1

    const/16 v5, 0x8

    if-eq v2, v5, :cond_db

    if-eq v2, v4, :cond_8a

    const/16 v5, 0xd

    if-eq v2, v5, :cond_7f

    move-object v10, v1

    move v14, v2

    const/4 v1, 0x0

    :goto_7b
    const/16 v9, 0xb

    goto/16 :goto_145

    :cond_7f
    new-instance v5, Ll6/n;

    iget-object v6, v0, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    invoke-direct {v5, v6, v3}, Ll6/n;-><init>(Ljava/lang/String;Ld7/g0;)V

    move-object v10, v1

    move v14, v2

    move-object v1, v5

    goto :goto_7b

    :cond_8a
    move-object/from16 v5, p0

    iget v4, v5, Ll6/d;->b:I

    or-int/lit8 v16, v4, 0x10

    if-eqz p3, :cond_97

    or-int/lit8 v16, v4, 0x30

    move-object/from16 v4, p3

    goto :goto_a9

    :cond_97
    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v10, "application/cea-608"

    iput-object v10, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v10, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v10, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_a9
    iget-object v10, v0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v17

    if-nez v17, :cond_c4

    const-string v14, "audio/mp4a-latm"

    invoke-static {v10, v14}, Ld7/s;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_ba

    goto :goto_bc

    :cond_ba
    or-int/lit8 v16, v16, 0x2

    :goto_bc
    const-string v14, "video/avc"

    invoke-static {v10, v14}, Ld7/s;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_c7

    :cond_c4
    :goto_c4
    move/from16 v10, v16

    goto :goto_ca

    :cond_c7
    or-int/lit8 v16, v16, 0x4

    goto :goto_c4

    :goto_ca
    new-instance v14, Lv5/c0;

    new-instance v9, Lv5/g;

    invoke-direct {v9, v10, v4}, Lv5/g;-><init>(ILjava/util/List;)V

    invoke-direct {v14, v6, v3, v9}, Lv5/c0;-><init>(ILd7/g0;Lv5/g;)V

    move-object v10, v1

    move-object v1, v14

    const/16 v9, 0xb

    move v14, v2

    goto/16 :goto_145

    :cond_db
    move-object/from16 v5, p0

    move-object v10, v1

    new-instance v1, Ls5/d;

    iget-object v4, v0, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v4, :cond_e6

    :cond_e4
    const/4 v4, 0x0

    goto :goto_100

    :cond_e6
    const/4 v6, 0x0

    :goto_e7
    iget-object v9, v4, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v14, v9

    if-ge v6, v14, :cond_e4

    aget-object v9, v9, v6

    instance-of v14, v9, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    if-eqz v14, :cond_fd

    check-cast v9, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;

    iget-object v4, v9, Lcom/google/android/exoplayer2/source/hls/HlsTrackMetadataEntry;->c:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    goto :goto_100

    :cond_fd
    add-int/lit8 v6, v6, 0x1

    goto :goto_e7

    :goto_100
    if-eqz v4, :cond_106

    const/4 v4, 0x4

    move v4, v2

    const/4 v2, 0x4

    goto :goto_108

    :cond_106
    move v4, v2

    const/4 v2, 0x0

    :goto_108
    if-eqz p3, :cond_10d

    move-object/from16 v6, p3

    goto :goto_10f

    :cond_10d
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_10f
    const/4 v9, 0x0

    move v14, v4

    const/4 v4, 0x0

    move-object v5, v6

    move-object v6, v9

    const/16 v9, 0xb

    invoke-direct/range {v1 .. v6}, Ls5/d;-><init>(ILd7/g0;Ls5/j;Ljava/util/List;Lcom/google/android/exoplayer2/source/dash/d$c;)V

    goto :goto_145

    :cond_11a
    move-object v10, v1

    move v14, v2

    const/16 v9, 0xb

    new-instance v1, Lr5/d;

    const-wide/16 v4, 0x0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v4, v5}, Lr5/d;-><init>(IJ)V

    goto :goto_145

    :cond_127
    move-object v10, v1

    move v14, v2

    const/4 v2, 0x0

    const/16 v9, 0xb

    new-instance v1, Lv5/e;

    invoke-direct {v1, v2}, Lv5/e;-><init>(I)V

    goto :goto_145

    :cond_132
    move-object v10, v1

    move v14, v2

    const/16 v9, 0xb

    new-instance v1, Lv5/c;

    invoke-direct {v1}, Lv5/c;-><init>()V

    goto :goto_145

    :cond_13c
    move-object v10, v1

    move v14, v2

    const/16 v9, 0xb

    new-instance v1, Lv5/a;

    invoke-direct {v1}, Lv5/a;-><init>()V

    :goto_145
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_148
    invoke-interface {v1, v7}, Ll5/h;->f(Ll5/i;)Z

    move-result v2
    :try_end_14c
    .catch Ljava/io/EOFException; {:try_start_148 .. :try_end_14c} :catch_155
    .catchall {:try_start_148 .. :try_end_14c} :catchall_150

    const/4 v4, 0x0

    iput v4, v7, Ll5/e;->f:I

    goto :goto_159

    :catchall_150
    move-exception v0

    const/4 v4, 0x0

    iput v4, v7, Ll5/e;->f:I

    throw v0

    :catch_155
    const/4 v4, 0x0

    iput v4, v7, Ll5/e;->f:I

    const/4 v2, 0x0

    :goto_159
    if-eqz v2, :cond_161

    new-instance v2, Ll6/b;

    invoke-direct {v2, v1, v0, v3}, Ll6/b;-><init>(Ll5/h;Lcom/google/android/exoplayer2/Format;Ld7/g0;)V

    goto :goto_17c

    :cond_161
    if-nez v10, :cond_16c

    if-eq v14, v8, :cond_16d

    if-eq v14, v11, :cond_16d

    if-eq v14, v12, :cond_16d

    if-ne v14, v9, :cond_16c

    goto :goto_16d

    :cond_16c
    move-object v1, v10

    :cond_16d
    :goto_16d
    add-int/lit8 v15, v15, 0x1

    const/4 v9, 0x0

    const/4 v14, 0x7

    goto/16 :goto_50

    :cond_173
    move-object v10, v1

    new-instance v2, Ll6/b;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v2, v10, v0, v3}, Ll6/b;-><init>(Ll5/h;Lcom/google/android/exoplayer2/Format;Ld7/g0;)V

    :goto_17c
    return-object v2
.end method
