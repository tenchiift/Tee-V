###### Class i5.h (i5.h)
.class public final Li5/h;
.super Lc5/e;


# static fields
.field public static final A:Lb7/g;

.field public static final B:[J

.field public static final z:Lc5/g1$a;


# instance fields
.field public final b:Li5/m;

.field public final c:J

.field public final d:J

.field public final e:Li5/j;

.field public final f:Lc5/q1$b;

.field public final g:Li5/h$f;

.field public final h:Li5/h$d;

.field public final i:Ld7/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/o<",
            "Lc5/g1$b;",
            ">;"
        }
    .end annotation
.end field

.field public j:Log/j$b;

.field public final k:Li5/h$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li5/h$e<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Li5/h$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li5/h$e<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Li5/h$e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li5/h$e<",
            "Lc5/f1;",
            ">;"
        }
    .end annotation
.end field

.field public n:Lk7/d;

.field public o:Li5/i;

.field public p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public q:Lb7/g;

.field public r:Lc5/g1$a;

.field public s:I

.field public t:I

.field public u:J

.field public v:I

.field public w:I

.field public x:J

.field public y:Lc5/g1$e;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "goog.exo.cast"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    const/16 v1, 0xb

    new-array v2, v1, [I

    fill-array-data v2, :array_4c

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_13
    const/4 v5, 0x1

    if-ge v4, v1, :cond_23

    aget v6, v2, v4

    const/4 v7, 0x0

    xor-int/2addr v7, v5

    invoke-static {v7}, Ld7/a;->d(Z)V

    invoke-virtual {v0, v6, v5}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_23
    new-instance v1, Lc5/g1$a;

    const/4 v2, 0x0

    xor-int/2addr v2, v5

    invoke-static {v2}, Ld7/a;->d(Z)V

    new-instance v2, Ld7/i;

    invoke-direct {v2, v0}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    invoke-direct {v1, v2}, Lc5/g1$a;-><init>(Ld7/i;)V

    sput-object v1, Li5/h;->z:Lc5/g1$a;

    new-instance v0, Lb7/g;

    const/4 v1, 0x3

    new-array v1, v1, [Lb7/f;

    const/4 v2, 0x0

    aput-object v2, v1, v3

    aput-object v2, v1, v5

    const/4 v4, 0x2

    aput-object v2, v1, v4

    invoke-direct {v0, v1}, Lb7/g;-><init>([Lb7/f;)V

    sput-object v0, Li5/h;->A:Lb7/g;

    new-array v0, v3, [J

    sput-object v0, Li5/h;->B:[J

    return-void

    nop

    :array_4c
    .array-data 4
        0x1
        0x2
        0x3
        0x9
        0xe
        0xc
        0xf
        0x10
        0x11
        0x12
        0x13
    .end array-data
.end method

.method public constructor <init>(Lj7/b;)V
    .registers 8

    new-instance v0, Li5/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lc5/e;-><init>()V

    iput-object v0, p0, Li5/h;->b:Li5/m;

    const-wide/16 v0, 0x1388

    iput-wide v0, p0, Li5/h;->c:J

    const-wide/16 v0, 0x3a98

    iput-wide v0, p0, Li5/h;->d:J

    new-instance v0, Li5/j;

    invoke-direct {v0}, Li5/j;-><init>()V

    iput-object v0, p0, Li5/h;->e:Li5/j;

    new-instance v0, Lc5/q1$b;

    invoke-direct {v0}, Lc5/q1$b;-><init>()V

    iput-object v0, p0, Li5/h;->f:Lc5/q1$b;

    new-instance v0, Li5/h$f;

    invoke-direct {v0, p0}, Li5/h$f;-><init>(Li5/h;)V

    iput-object v0, p0, Li5/h;->g:Li5/h$f;

    new-instance v1, Li5/h$d;

    invoke-direct {v1, p0}, Li5/h$d;-><init>(Li5/h;)V

    iput-object v1, p0, Li5/h;->h:Li5/h$d;

    new-instance v1, Ld7/o;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    new-instance v3, Lcom/applovin/impl/sdk/ad/e;

    invoke-direct {v3, p0}, Lcom/applovin/impl/sdk/ad/e;-><init>(Ljava/lang/Object;)V

    sget-object v4, Ld7/b;->a:Ld7/d0;

    invoke-direct {v1, v2, v4, v3}, Ld7/o;-><init>(Landroid/os/Looper;Ld7/b;Ld7/o$b;)V

    iput-object v1, p0, Li5/h;->i:Ld7/o;

    new-instance v1, Li5/h$e;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v2}, Li5/h$e;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Li5/h;->k:Li5/h$e;

    new-instance v1, Li5/h$e;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v3}, Li5/h$e;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Li5/h;->l:Li5/h$e;

    new-instance v1, Li5/h$e;

    sget-object v3, Lc5/f1;->d:Lc5/f1;

    invoke-direct {v1, v3}, Li5/h$e;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Li5/h;->m:Li5/h$e;

    const/4 v1, 0x1

    iput v1, p0, Li5/h;->s:I

    sget-object v3, Li5/i;->g:Li5/i;

    iput-object v3, p0, Li5/h;->o:Li5/i;

    sget-object v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v3, p0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    sget-object v3, Li5/h;->A:Lb7/g;

    iput-object v3, p0, Li5/h;->q:Lb7/g;

    new-instance v3, Landroid/util/SparseBooleanArray;

    invoke-direct {v3}, Landroid/util/SparseBooleanArray;-><init>()V

    sget-object v4, Li5/h;->z:Lc5/g1$a;

    iget-object v4, v4, Lc5/g1$a;->a:Ld7/i;

    :goto_76
    iget-object v5, v4, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5}, Landroid/util/SparseBooleanArray;->size()I

    move-result v5

    if-ge v2, v5, :cond_88

    invoke-virtual {v4, v2}, Ld7/i;->a(I)I

    move-result v5

    invoke-virtual {v3, v5, v1}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_76

    :cond_88
    new-instance v1, Lc5/g1$a;

    new-instance v2, Ld7/i;

    invoke-direct {v2, v3}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    invoke-direct {v1, v2}, Lc5/g1$a;-><init>(Ld7/i;)V

    iput-object v1, p0, Li5/h;->r:Lc5/g1$a;

    const/4 v1, -0x1

    iput v1, p0, Li5/h;->w:I

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Li5/h;->x:J

    invoke-virtual {p1}, Lj7/b;->b()Lj7/g;

    move-result-object p1

    invoke-virtual {p1, v0}, Lj7/g;->a(Lj7/h;)V

    invoke-virtual {p1}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    if-eqz p1, :cond_b0

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object p1

    goto :goto_b1

    :cond_b0
    const/4 p1, 0x0

    :goto_b1
    invoke-virtual {p0, p1}, Li5/h;->Y(Lk7/d;)V

    invoke-virtual {p0}, Li5/h;->b0()V

    return-void
.end method

.method public static T(Lk7/d;Lc5/q1;)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p0

    if-nez p0, :cond_11

    const/4 p0, 0x0

    goto :goto_17

    :cond_11
    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->c:I

    invoke-virtual {p0, v1}, Lcom/google/android/gms/cast/MediaStatus;->g(I)Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object p0

    :goto_17
    const/4 v1, -0x1

    if-eqz p0, :cond_25

    iget p0, p0, Lcom/google/android/gms/cast/MediaQueueItem;->b:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p0

    goto :goto_26

    :cond_25
    const/4 p0, -0x1

    :goto_26
    if-ne p0, v1, :cond_29

    return v0

    :cond_29
    return p0
.end method


# virtual methods
.method public final A()Lc5/g1$a;
    .registers 2

    iget-object v0, p0, Li5/h;->r:Lc5/g1$a;

    return-object v0
.end method

.method public final B()Z
    .registers 2

    iget-object v0, p0, Li5/h;->k:Li5/h$e;

    iget-object v0, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final C(Z)V
    .registers 2

    return-void
.end method

.method public final D(Z)V
    .registers 3

    const/4 p1, 0x1

    iput p1, p0, Li5/h;->s:I

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    if-eqz p1, :cond_1e

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_16
    new-instance v0, Lk7/s;

    invoke-direct {v0, p1}, Lk7/s;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :cond_1e
    return-void
.end method

.method public final E()V
    .registers 1

    return-void
.end method

.method public final G()Le7/q;
    .registers 2

    sget-object v0, Le7/q;->e:Le7/q;

    return-object v0
.end method

.method public final H()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public final I()J
    .registers 3

    iget-wide v0, p0, Li5/h;->d:J

    return-wide v0
.end method

.method public final L()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final P()Lc5/u0;
    .registers 2

    sget-object v0, Lc5/u0;->s:Lc5/u0;

    return-object v0
.end method

.method public final Q()J
    .registers 3

    iget-wide v0, p0, Li5/h;->c:J

    return-wide v0
.end method

.method public final U()Lc5/g1$e;
    .registers 16

    iget-object v0, p0, Li5/h;->o:Li5/i;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    const/4 v2, 0x0

    iget-object v3, p0, Li5/h;->f:Lc5/q1$b;

    if-nez v1, :cond_17

    invoke-virtual {p0}, Li5/h;->h()I

    move-result v1

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v3, v4}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v1, v3, Lc5/q1$b;->b:Ljava/lang/Object;

    move-object v7, v1

    goto :goto_18

    :cond_17
    move-object v7, v2

    :goto_18
    if-eqz v7, :cond_25

    iget v1, v3, Lc5/q1$b;->c:I

    const-wide/16 v2, 0x0

    iget-object v4, p0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v0, v1, v4, v2, v3}, Li5/i;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-object v2, v4, Lc5/q1$c;->a:Ljava/lang/Object;

    :cond_25
    move-object v5, v2

    new-instance v4, Lc5/g1$e;

    invoke-virtual {p0}, Li5/h;->h()I

    move-result v6

    invoke-virtual {p0}, Li5/h;->h()I

    move-result v8

    invoke-virtual {p0}, Li5/h;->getCurrentPosition()J

    move-result-wide v9

    invoke-virtual {p0}, Li5/h;->getCurrentPosition()J

    move-result-wide v11

    const/4 v13, -0x1

    const/4 v14, -0x1

    invoke-direct/range {v4 .. v14}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    return-object v4
.end method

.method public final V(Ljava/util/List;)V
    .registers 33

    move-object/from16 v1, p0

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v4, v0, [Lcom/google/android/gms/cast/MediaQueueItem;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v3, v5, :cond_b3

    move-object/from16 v5, p1

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lc5/t0;

    iget-object v8, v1, Li5/h;->b:Li5/m;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v7, Lc5/t0;->b:Lc5/t0$f;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v7, Lc5/t0;->b:Lc5/t0$f;

    iget-object v9, v8, Lc5/t0$f;->b:Ljava/lang/String;

    if-eqz v9, :cond_ab

    new-instance v9, Lcom/google/android/gms/cast/MediaMetadata;

    invoke-direct {v9, v6}, Lcom/google/android/gms/cast/MediaMetadata;-><init>(I)V

    iget-object v10, v7, Lc5/t0;->d:Lc5/u0;

    iget-object v10, v10, Lc5/u0;->a:Ljava/lang/CharSequence;

    if-eqz v10, :cond_42

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "com.google.android.gms.cast.metadata.TITLE"

    invoke-static {v6, v11}, Lcom/google/android/gms/cast/MediaMetadata;->g(ILjava/lang/String;)V

    iget-object v12, v9, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    invoke-virtual {v12, v11, v10}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_42
    iget-object v10, v8, Lc5/t0$f;->a:Landroid/net/Uri;

    invoke-virtual {v10}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v11, Lcom/google/android/gms/cast/MediaInfo;

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, -0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, -0x1

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v11 .. v30}, Lcom/google/android/gms/cast/MediaInfo;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/google/android/gms/cast/MediaMetadata;JLjava/util/ArrayList;Lcom/google/android/gms/cast/TextTrackStyle;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/lang/String;Lcom/google/android/gms/cast/VastAdsRequest;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v12, :cond_a3

    iget-object v10, v11, Lcom/google/android/gms/cast/MediaInfo;->s:Lcom/google/android/gms/cast/MediaInfo$a;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v10, Lcom/google/android/gms/cast/MediaInfo$a;->a:Lcom/google/android/gms/cast/MediaInfo;

    iput v6, v10, Lcom/google/android/gms/cast/MediaInfo;->b:I

    iget-object v6, v8, Lc5/t0$f;->b:Ljava/lang/String;

    iput-object v6, v10, Lcom/google/android/gms/cast/MediaInfo;->c:Ljava/lang/String;

    iput-object v9, v10, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :try_start_80
    const-string v8, "mediaItem"

    invoke-static {v7}, Li5/m;->a(Lc5/t0;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v7, v7, Lc5/t0;->b:Lc5/t0$f;
    :try_end_8b
    .catch Lorg/json/JSONException; {:try_start_80 .. :try_end_8b} :catch_9c

    iput-object v6, v10, Lcom/google/android/gms/cast/MediaInfo;->r:Lorg/json/JSONObject;

    new-instance v6, Lcom/google/android/gms/cast/MediaQueueItem$a;

    invoke-direct {v6, v11}, Lcom/google/android/gms/cast/MediaQueueItem$a;-><init>(Lcom/google/android/gms/cast/MediaInfo;)V

    invoke-virtual {v6}, Lcom/google/android/gms/cast/MediaQueueItem$a;->a()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v6

    aput-object v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_a

    :catch_9c
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_a3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "contentID cannot be null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ab
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "The item must specify its mimeType"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b3
    iget-object v3, v1, Li5/h;->l:Li5/h$e;

    iget-object v3, v3, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v5, v1, Li5/h;->n:Lk7/d;

    if-eqz v5, :cond_108

    if-nez v0, :cond_c4

    goto :goto_108

    :cond_c4
    iget-object v5, v1, Li5/h;->o:Li5/i;

    invoke-virtual {v5}, Lc5/q1;->p()Z

    move-result v5

    if-nez v5, :cond_d2

    invoke-virtual {v1}, Li5/h;->U()Lc5/g1$e;

    move-result-object v5

    iput-object v5, v1, Li5/h;->y:Lc5/g1$e;

    :cond_d2
    iget-object v5, v1, Li5/h;->n:Lk7/d;

    sub-int/2addr v0, v6

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-eqz v3, :cond_e9

    const/4 v2, 0x2

    if-eq v3, v6, :cond_e7

    if-ne v3, v2, :cond_e1

    goto :goto_ea

    :cond_e1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_e7
    const/4 v6, 0x2

    goto :goto_ea

    :cond_e9
    const/4 v6, 0x0

    :goto_ea
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v5}, Lk7/d;->A()Z

    move-result v2

    if-nez v2, :cond_fc

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_fc
    new-instance v2, Lk7/k;

    const-wide/16 v7, 0x0

    move-object v3, v5

    move v5, v0

    invoke-direct/range {v2 .. v8}, Lk7/k;-><init>(Lk7/d;[Lcom/google/android/gms/cast/MediaQueueItem;IIJ)V

    invoke-static {v2}, Lk7/d;->B(Lk7/d0;)V

    :cond_108
    :goto_108
    return-void
.end method

.method public final W(Lc5/f1;)V
    .registers 4

    iget-object v0, p0, Li5/h;->m:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v1, Lc5/f1;

    invoke-virtual {v1, p1}, Lc5/f1;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    :cond_d
    iput-object p1, v0, Li5/h$e;->a:Ljava/lang/Object;

    new-instance v0, Lc5/d0;

    const/4 v1, 0x5

    invoke-direct {v0, p1, v1}, Lc5/d0;-><init>(Ljava/lang/Object;I)V

    iget-object p1, p0, Li5/h;->i:Ld7/o;

    const/16 v1, 0xd

    invoke-virtual {p1, v1, v0}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p0}, Li5/h;->a0()V

    return-void
.end method

.method public final X(IIZ)V
    .registers 9

    iget-object v0, p0, Li5/h;->k:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, p3, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    iget v4, p0, Li5/h;->s:I

    if-eq v4, p2, :cond_16

    const/4 v2, 0x1

    :cond_16
    if-nez v1, :cond_1a

    if-eqz v2, :cond_43

    :cond_1a
    iput p2, p0, Li5/h;->s:I

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, v0, Li5/h$e;->a:Ljava/lang/Object;

    new-instance v0, Li5/a;

    invoke-direct {v0, p3, p2}, Li5/a;-><init>(ZI)V

    iget-object v3, p0, Li5/h;->i:Ld7/o;

    const/4 v4, -0x1

    invoke-virtual {v3, v4, v0}, Ld7/o;->b(ILd7/o$a;)V

    if-eqz v2, :cond_38

    new-instance v0, Li5/b;

    invoke-direct {v0, p2}, Li5/b;-><init>(I)V

    const/4 p2, 0x5

    invoke-virtual {v3, p2, v0}, Ld7/o;->b(ILd7/o$a;)V

    :cond_38
    if-eqz v1, :cond_43

    new-instance p2, Li5/c;

    invoke-direct {p2, p3, p1}, Li5/c;-><init>(ZI)V

    const/4 p1, 0x6

    invoke-virtual {v3, p1, p2}, Ld7/o;->b(ILd7/o$a;)V

    :cond_43
    return-void
.end method

.method public final Y(Lk7/d;)V
    .registers 10

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-ne v0, p1, :cond_6

    goto/16 :goto_7e

    :cond_6
    const-string v1, "Must be called from the main thread."

    iget-object v2, p0, Li5/h;->g:Li5/h$f;

    if-eqz v0, :cond_1b

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    if-eqz v2, :cond_16

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_16
    iget-object v0, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {v0, v2}, Lk7/d;->q(Lk7/d$d;)V

    :cond_1b
    iput-object p1, p0, Li5/h;->n:Lk7/d;

    const/4 v0, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    const-string v5, "event"

    const-string v6, "chromecast"

    if-eqz p1, :cond_6c

    iget-object v7, p0, Li5/h;->j:Log/j$b;

    if-eqz v7, :cond_59

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v4

    const-string v5, "avail"

    aput-object v5, v3, v0

    invoke-static {v6, v3}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, Log/j;->c:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u;

    if-eqz v0, :cond_44

    invoke-static {v0, v4}, Log/j;->d(Lnh/u;Z)Z

    :cond_44
    sget-object v0, Log/j;->d:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_59

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_59

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v3, :cond_59

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    invoke-static {v3, v0, v4}, Log/j;->c(Ljh/j;Ljava/lang/String;Z)Z

    :cond_59
    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    if-eqz v2, :cond_63

    iget-object v0, p1, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_63
    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, v2, v0, v1}, Lk7/d;->b(Lk7/d$d;J)V

    invoke-virtual {p0}, Li5/h;->b0()V

    return-void

    :cond_6c
    invoke-virtual {p0}, Li5/h;->f0()Z

    iget-object p1, p0, Li5/h;->j:Log/j$b;

    if-eqz p1, :cond_7e

    new-array p1, v3, [Ljava/lang/Object;

    aput-object v5, p1, v4

    const-string v1, "unavail"

    aput-object v1, p1, v0

    invoke-static {v6, p1}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7e
    :goto_7e
    return-void
.end method

.method public final Z(I)V
    .registers 4

    iget-object v0, p0, Li5/h;->l:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, p1, :cond_21

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Li5/h$e;->a:Ljava/lang/Object;

    new-instance v0, Li5/d;

    invoke-direct {v0, p1}, Li5/d;-><init>(I)V

    iget-object p1, p0, Li5/h;->i:Ld7/o;

    const/16 v1, 0x9

    invoke-virtual {p1, v1, v0}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p0}, Li5/h;->a0()V

    :cond_21
    return-void
.end method

.method public final a()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final a0()V
    .registers 4

    iget-object v0, p0, Li5/h;->r:Lc5/g1$a;

    sget-object v1, Li5/h;->z:Lc5/g1$a;

    invoke-virtual {p0, v1}, Lc5/e;->R(Lc5/g1$a;)Lc5/g1$a;

    move-result-object v1

    iput-object v1, p0, Li5/h;->r:Lc5/g1$a;

    invoke-virtual {v1, v0}, Lc5/g1$a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    new-instance v0, Lc5/j0;

    invoke-direct {v0, p0}, Lc5/j0;-><init>(Ljava/lang/Object;)V

    iget-object v1, p0, Li5/h;->i:Ld7/o;

    const/16 v2, 0xe

    invoke-virtual {v1, v2, v0}, Ld7/o;->b(ILd7/o$a;)V

    :cond_1c
    return-void
.end method

.method public final b()J
    .registers 8

    invoke-virtual {p0}, Li5/h;->getCurrentPosition()J

    move-result-wide v0

    invoke-virtual {p0}, Li5/h;->getCurrentPosition()J

    move-result-wide v2

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v4

    if-eqz v6, :cond_18

    cmp-long v6, v2, v4

    if-nez v6, :cond_16

    goto :goto_18

    :cond_16
    sub-long/2addr v0, v2

    return-wide v0

    :cond_18
    :goto_18
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final b0()V
    .registers 26

    move-object/from16 v0, p0

    iget-object v1, v0, Li5/h;->n:Lk7/d;

    if-nez v1, :cond_7

    return-void

    :cond_7
    iget v1, v0, Li5/h;->t:I

    iget-object v2, v0, Li5/h;->o:Li5/i;

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v2

    iget-object v3, v0, Li5/h;->f:Lc5/q1$b;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_1d

    iget-object v2, v0, Li5/h;->o:Li5/i;

    invoke-virtual {v2, v1, v3, v5}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v2, v3, Lc5/q1$b;->b:Ljava/lang/Object;

    goto :goto_1e

    :cond_1d
    move-object v2, v4

    :goto_1e
    iget v6, v0, Li5/h;->s:I

    iget-object v7, v0, Li5/h;->k:Li5/h$e;

    const/4 v8, 0x0

    const/4 v9, 0x3

    if-ne v6, v9, :cond_32

    iget-object v6, v7, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_32

    const/4 v6, 0x1

    goto :goto_33

    :cond_32
    const/4 v6, 0x0

    :goto_33
    invoke-virtual {v0, v4}, Li5/h;->d0(Li5/h$a;)V

    iget v10, v0, Li5/h;->s:I

    if-ne v10, v9, :cond_46

    iget-object v7, v7, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_46

    const/4 v7, 0x1

    goto :goto_47

    :cond_46
    const/4 v7, 0x0

    :goto_47
    iget-object v10, v0, Li5/h;->i:Ld7/o;

    if-eq v6, v7, :cond_55

    new-instance v6, Li5/f;

    invoke-direct {v6, v7}, Li5/f;-><init>(Z)V

    const/16 v7, 0x8

    invoke-virtual {v10, v7, v6}, Ld7/o;->b(ILd7/o$a;)V

    :cond_55
    invoke-virtual {v0, v4}, Li5/h;->e0(Li5/h$c;)V

    invoke-virtual {v0, v4}, Li5/h;->c0(Li5/h$b;)V

    invoke-virtual {v0}, Li5/h;->f0()Z

    move-result v6

    iget-object v7, v0, Li5/h;->o:Li5/i;

    iget-object v11, v0, Li5/h;->n:Lk7/d;

    invoke-static {v11, v7}, Li5/h;->T(Lk7/d;Lc5/q1;)I

    move-result v11

    iput v11, v0, Li5/h;->t:I

    invoke-virtual {v7}, Lc5/q1;->p()Z

    move-result v11

    if-nez v11, :cond_77

    iget v11, v0, Li5/h;->t:I

    invoke-virtual {v7, v11, v3, v5}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v11, v3, Lc5/q1$b;->b:Ljava/lang/Object;

    goto :goto_78

    :cond_77
    move-object v11, v4

    :goto_78
    if-nez v6, :cond_e3

    invoke-static {v2, v11}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e3

    iget v2, v0, Li5/h;->v:I

    if-nez v2, :cond_e3

    invoke-virtual {v7, v1, v3, v5}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v2, v0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v7, v1, v2}, Lc5/q1;->n(ILc5/q1$c;)V

    iget-wide v11, v2, Lc5/q1$c;->n:J

    invoke-static {v11, v12}, Lc5/f;->c(J)J

    move-result-wide v18

    new-instance v13, Lc5/g1$e;

    iget-object v14, v2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget v15, v3, Lc5/q1$b;->c:I

    iget-object v1, v3, Lc5/q1$b;->b:Ljava/lang/Object;

    const/16 v22, -0x1

    const/16 v23, -0x1

    move/from16 v17, v15

    move-wide/from16 v20, v18

    move-object/from16 v16, v1

    invoke-direct/range {v13 .. v23}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    iget v1, v0, Li5/h;->t:I

    invoke-virtual {v7, v1, v3, v5}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget v1, v0, Li5/h;->t:I

    invoke-virtual {v7, v1, v2}, Lc5/q1;->n(ILc5/q1$c;)V

    new-instance v14, Lc5/g1$e;

    iget-object v15, v2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget v1, v3, Lc5/q1$b;->c:I

    iget-object v3, v3, Lc5/q1$b;->b:Ljava/lang/Object;

    iget-wide v6, v2, Lc5/q1$c;->m:J

    invoke-static {v6, v7}, Lc5/f;->c(J)J

    move-result-wide v19

    iget-wide v6, v2, Lc5/q1$c;->m:J

    invoke-static {v6, v7}, Lc5/f;->c(J)J

    move-result-wide v21

    const/16 v24, -0x1

    move/from16 v18, v1

    move/from16 v16, v1

    move-object/from16 v17, v3

    invoke-direct/range {v14 .. v24}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    new-instance v1, Li5/g;

    invoke-direct {v1, v13, v14}, Li5/g;-><init>(Lc5/g1$e;Lc5/g1$e;)V

    const/16 v2, 0xc

    invoke-virtual {v10, v2, v1}, Ld7/o;->b(ILd7/o$a;)V

    new-instance v1, Lc5/e0;

    const/4 v2, 0x4

    invoke-direct {v1, v0, v2}, Lc5/e0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v5, v1}, Ld7/o;->b(ILd7/o$a;)V

    :cond_e3
    iget-object v1, v0, Li5/h;->n:Lk7/d;

    const/4 v2, 0x2

    if-nez v1, :cond_eb

    :cond_e8
    const/4 v5, 0x0

    goto/16 :goto_1b9

    :cond_eb
    if-eqz v1, :cond_f2

    invoke-virtual {v1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v1

    goto :goto_f3

    :cond_f2
    move-object v1, v4

    :goto_f3
    if-eqz v1, :cond_f8

    iget-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    goto :goto_f9

    :cond_f8
    move-object v3, v4

    :goto_f9
    if-eqz v3, :cond_fd

    iget-object v4, v3, Lcom/google/android/gms/cast/MediaInfo;->f:Ljava/util/List;

    :cond_fd
    if-eqz v4, :cond_105

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_109

    :cond_105
    const/16 v16, 0x1

    goto/16 :goto_1a8

    :cond_109
    iget-object v1, v1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    if-nez v1, :cond_10f

    sget-object v1, Li5/h;->B:[J

    :cond_10f
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Lcom/google/android/exoplayer2/source/TrackGroup;

    new-array v6, v9, [Lb7/f;

    const/4 v7, 0x0

    :goto_118
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_17c

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/google/android/gms/cast/MediaTrack;

    new-instance v12, Lcom/google/android/exoplayer2/source/TrackGroup;

    new-instance v13, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v13}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v14, v11, Lcom/google/android/gms/cast/MediaTrack;->c:Ljava/lang/String;

    iget-object v15, v11, Lcom/google/android/gms/cast/MediaTrack;->d:Ljava/lang/String;

    iput-object v14, v13, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v15, v13, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    iget-object v14, v11, Lcom/google/android/gms/cast/MediaTrack;->f:Ljava/lang/String;

    iput-object v14, v13, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v14, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v14, v13}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-array v13, v5, [Lcom/google/android/exoplayer2/Format;

    aput-object v14, v13, v8

    invoke-direct {v12, v13}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v12, v3, v7

    iget-wide v11, v11, Lcom/google/android/gms/cast/MediaTrack;->a:J

    invoke-static {v15}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v13

    const/4 v14, -0x1

    if-ne v13, v2, :cond_150

    const/4 v13, 0x0

    goto :goto_159

    :cond_150
    if-ne v13, v5, :cond_154

    const/4 v13, 0x1

    goto :goto_159

    :cond_154
    if-ne v13, v9, :cond_158

    const/4 v13, 0x2

    goto :goto_159

    :cond_158
    const/4 v13, -0x1

    :goto_159
    array-length v15, v1

    const/4 v5, 0x0

    const/16 v16, 0x1

    :goto_15d
    if-ge v5, v15, :cond_178

    aget-wide v17, v1, v5

    cmp-long v19, v17, v11

    if-nez v19, :cond_175

    if-eq v13, v14, :cond_178

    aget-object v5, v6, v13

    if-nez v5, :cond_178

    new-instance v5, Li5/k;

    aget-object v11, v3, v7

    invoke-direct {v5, v11}, Li5/k;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;)V

    aput-object v5, v6, v13

    goto :goto_178

    :cond_175
    add-int/lit8 v5, v5, 0x1

    goto :goto_15d

    :cond_178
    :goto_178
    add-int/lit8 v7, v7, 0x1

    const/4 v5, 0x1

    goto :goto_118

    :cond_17c
    const/16 v16, 0x1

    new-instance v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v1, v3}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    new-instance v4, Lb7/g;

    invoke-direct {v4, v6}, Lb7/g;-><init>([Lb7/f;)V

    iget-object v5, v0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v1, v5}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_198

    iget-object v1, v0, Li5/h;->q:Lb7/g;

    invoke-virtual {v4, v1}, Lb7/g;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e8

    :cond_198
    new-instance v1, Lb7/g;

    invoke-direct {v1, v6}, Lb7/g;-><init>([Lb7/f;)V

    iput-object v1, v0, Li5/h;->q:Lb7/g;

    new-instance v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v1, v3}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v1, v0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    const/4 v5, 0x1

    goto :goto_1b9

    :goto_1a8
    iget-object v1, v0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v1, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-nez v1, :cond_1af

    const/4 v8, 0x1

    :cond_1af
    xor-int/lit8 v5, v8, 0x1

    sget-object v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object v1, v0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    sget-object v1, Li5/h;->A:Lb7/g;

    iput-object v1, v0, Li5/h;->q:Lb7/g;

    :goto_1b9
    if-eqz v5, :cond_1c3

    new-instance v1, Lc5/f0;

    invoke-direct {v1, v0, v9}, Lc5/f0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v10, v2, v1}, Ld7/o;->b(ILd7/o$a;)V

    :cond_1c3
    invoke-virtual {v0}, Li5/h;->a0()V

    invoke-virtual {v10}, Ld7/o;->a()V

    return-void
.end method

.method public final c0(Li5/h$b;)V
    .registers 5
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    iget-object v0, p0, Li5/h;->m:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->b:Lr7/i;

    if-ne v1, p1, :cond_26

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {p1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p1

    if-eqz p1, :cond_12

    iget-wide v1, p1, Lcom/google/android/gms/cast/MediaStatus;->d:D

    double-to-float p1, v1

    goto :goto_16

    :cond_12
    sget-object p1, Lc5/f1;->d:Lc5/f1;

    iget p1, p1, Lc5/f1;->a:F

    :goto_16
    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_23

    new-instance v1, Lc5/f1;

    invoke-direct {v1, p1}, Lc5/f1;-><init>(F)V

    invoke-virtual {p0, v1}, Li5/h;->W(Lc5/f1;)V

    :cond_23
    const/4 p1, 0x0

    iput-object p1, v0, Li5/h$e;->b:Lr7/i;

    :cond_26
    return-void
.end method

.method public final d(Lc5/g1$d;)V
    .registers 4

    iget-object v0, p0, Li5/h;->i:Ld7/o;

    iget-boolean v1, v0, Ld7/o;->g:Z

    if-eqz v1, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v1, Ld7/o$c;

    invoke-direct {v1, p1}, Ld7/o$c;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final d0(Li5/h$a;)V
    .registers 8
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    iget-object v0, p0, Li5/h;->k:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v2, v0, Li5/h$e;->b:Lr7/i;

    const/4 v3, 0x1

    if-ne v2, p1, :cond_1a

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {p1}, Lk7/d;->n()Z

    move-result p1

    xor-int/lit8 v1, p1, 0x1

    const/4 p1, 0x0

    iput-object p1, v0, Li5/h$e;->b:Lr7/i;

    :cond_1a
    iget-object p1, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x4

    if-eq v1, p1, :cond_27

    const/4 p1, 0x4

    goto :goto_28

    :cond_27
    const/4 p1, 0x1

    :goto_28
    iget-object v2, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {v2}, Lk7/d;->h()I

    move-result v2

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eq v2, v5, :cond_39

    if-eq v2, v4, :cond_39

    if-eq v2, v0, :cond_37

    goto :goto_3a

    :cond_37
    const/4 v3, 0x2

    goto :goto_3a

    :cond_39
    const/4 v3, 0x3

    :goto_3a
    invoke-virtual {p0, p1, v3, v1}, Li5/h;->X(IIZ)V

    return-void
.end method

.method public final e0(Li5/h$c;)V
    .registers 5
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "remoteMediaClient"
        }
    .end annotation

    iget-object v0, p0, Li5/h;->l:Li5/h$e;

    iget-object v1, v0, Li5/h$e;->b:Lr7/i;

    if-ne v1, p1, :cond_2b

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {p1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    goto :goto_25

    :cond_10
    iget p1, p1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-eqz p1, :cond_25

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_25

    if-eq p1, v1, :cond_24

    const/4 v2, 0x3

    if-ne p1, v2, :cond_1e

    goto :goto_25

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_24
    const/4 v1, 0x1

    :cond_25
    :goto_25
    invoke-virtual {p0, v1}, Li5/h;->Z(I)V

    const/4 p1, 0x0

    iput-object p1, v0, Li5/h$e;->b:Lr7/i;

    :cond_2b
    return-void
.end method

.method public final f0()Z
    .registers 20

    move-object/from16 v1, p0

    iget-object v0, v1, Li5/h;->o:Li5/i;

    iget v2, v1, Li5/h;->t:I

    iget-object v3, v1, Li5/h;->n:Lk7/d;

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v3

    goto :goto_11

    :cond_10
    move-object v3, v4

    :goto_11
    const/4 v5, 0x0

    if-eqz v3, :cond_b1

    iget-object v3, v1, Li5/h;->e:Li5/j;

    iget-object v6, v1, Li5/h;->n:Lk7/d;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v6, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v7

    :try_start_1e
    const-string v8, "Must be called from the main thread."

    invoke-static {v8}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v8, v6, Lk7/d;->e:Lk7/b;

    monitor-exit v7
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_ae

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "Must be called from the main thread."

    invoke-static {v7}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v7, v8, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-static {v7}, Lo7/a;->e(Ljava/util/AbstractCollection;)[I

    move-result-object v7

    array-length v8, v7

    if-lez v8, :cond_6d

    iget-object v8, v3, Li5/j;->a:Landroid/util/SparseArray;

    new-instance v9, Ljava/util/HashSet;

    array-length v10, v7

    mul-int/lit8 v10, v10, 0x2

    invoke-direct {v9, v10}, Ljava/util/HashSet;-><init>(I)V

    array-length v10, v7

    const/4 v11, 0x0

    :goto_43
    if-ge v11, v10, :cond_51

    aget v12, v7, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_43

    :cond_51
    const/4 v10, 0x0

    :goto_52
    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    move-result v11

    if-ge v10, v11, :cond_6d

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6a

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->removeAt(I)V

    goto :goto_52

    :cond_6a
    add-int/lit8 v10, v10, 0x1

    goto :goto_52

    :cond_6d
    invoke-virtual {v6}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v6

    if-nez v6, :cond_76

    sget-object v3, Li5/i;->g:Li5/i;

    goto :goto_b3

    :cond_76
    iget v8, v6, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iget-object v9, v6, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v3, v8, v9, v10, v11}, Li5/j;->a(ILcom/google/android/gms/cast/MediaInfo;J)V

    iget-object v6, v6, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_89
    if-ge v9, v8, :cond_a5

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lcom/google/android/gms/cast/MediaQueueItem;

    iget-wide v11, v10, Lcom/google/android/gms/cast/MediaQueueItem;->d:D

    const-wide v13, 0x412e848000000000L    # 1000000.0

    mul-double v11, v11, v13

    double-to-long v11, v11

    iget v13, v10, Lcom/google/android/gms/cast/MediaQueueItem;->b:I

    iget-object v10, v10, Lcom/google/android/gms/cast/MediaQueueItem;->a:Lcom/google/android/gms/cast/MediaInfo;

    invoke-virtual {v3, v13, v10, v11, v12}, Li5/j;->a(ILcom/google/android/gms/cast/MediaInfo;J)V

    goto :goto_89

    :cond_a5
    new-instance v6, Li5/i;

    iget-object v3, v3, Li5/j;->a:Landroid/util/SparseArray;

    invoke-direct {v6, v7, v3}, Li5/i;-><init>([ILandroid/util/SparseArray;)V

    move-object v3, v6

    goto :goto_b3

    :catchall_ae
    move-exception v0

    :try_start_af
    monitor-exit v7
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_ae

    throw v0

    :cond_b1
    sget-object v3, Li5/i;->g:Li5/i;

    :goto_b3
    iput-object v3, v1, Li5/h;->o:Li5/i;

    invoke-virtual {v0, v3}, Li5/i;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c5

    iget-object v6, v1, Li5/h;->n:Lk7/d;

    iget-object v7, v1, Li5/h;->o:Li5/i;

    invoke-static {v6, v7}, Li5/h;->T(Lk7/d;Lc5/q1;)I

    move-result v6

    iput v6, v1, Li5/h;->t:I

    :cond_c5
    if-nez v3, :cond_14e

    iget-object v3, v1, Li5/h;->o:Li5/i;

    iget-object v6, v1, Li5/h;->i:Ld7/o;

    new-instance v7, Lcom/applovin/impl/sdk/nativeAd/d;

    invoke-direct {v7, v3}, Lcom/applovin/impl/sdk/nativeAd/d;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, v5, v7}, Ld7/o;->b(ILd7/o$a;)V

    iget-object v3, v1, Li5/h;->o:Li5/i;

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_ee

    iget-object v6, v1, Li5/h;->f:Lc5/q1$b;

    invoke-virtual {v0, v2, v6, v7}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v6, v6, Lc5/q1$b;->b:Ljava/lang/Object;

    sget v8, Ld7/j0;->a:I

    invoke-virtual {v3, v6}, Li5/i;->b(Ljava/lang/Object;)I

    move-result v6

    const/4 v8, -0x1

    if-ne v6, v8, :cond_ee

    const/4 v6, 0x1

    goto :goto_ef

    :cond_ee
    const/4 v6, 0x0

    :goto_ef
    if-eqz v6, :cond_132

    iget-object v8, v1, Li5/h;->y:Lc5/g1$e;

    if-eqz v8, :cond_f8

    iput-object v4, v1, Li5/h;->y:Lc5/g1$e;

    goto :goto_122

    :cond_f8
    iget-object v4, v1, Li5/h;->f:Lc5/q1$b;

    invoke-virtual {v0, v2, v4, v7}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v2, v1, Li5/h;->f:Lc5/q1$b;

    iget v2, v2, Lc5/q1$b;->c:I

    iget-object v4, v1, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v0, v2, v4}, Lc5/q1;->n(ILc5/q1$c;)V

    new-instance v8, Lc5/g1$e;

    iget-object v2, v1, Lc5/e;->a:Lc5/q1$c;

    iget-object v9, v2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget-object v2, v1, Li5/h;->f:Lc5/q1$b;

    iget v10, v2, Lc5/q1$b;->c:I

    iget-object v11, v2, Lc5/q1$b;->b:Ljava/lang/Object;

    invoke-virtual {v1}, Li5/h;->getCurrentPosition()J

    move-result-wide v13

    invoke-virtual {v1}, Li5/h;->getCurrentPosition()J

    move-result-wide v15

    const/16 v17, -0x1

    const/16 v18, -0x1

    move v12, v10

    invoke-direct/range {v8 .. v18}, Lc5/g1$e;-><init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V

    :goto_122
    invoke-virtual {v1}, Li5/h;->U()Lc5/g1$e;

    move-result-object v2

    iget-object v4, v1, Li5/h;->i:Ld7/o;

    new-instance v9, Lcom/applovin/impl/wa;

    invoke-direct {v9, v8, v2}, Lcom/applovin/impl/wa;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xc

    invoke-virtual {v4, v2, v9}, Ld7/o;->b(ILd7/o$a;)V

    :cond_132
    invoke-virtual {v3}, Lc5/q1;->p()Z

    move-result v2

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v0

    if-ne v2, v0, :cond_13e

    if-eqz v6, :cond_13f

    :cond_13e
    const/4 v5, 0x1

    :cond_13f
    if-eqz v5, :cond_14b

    iget-object v0, v1, Li5/h;->i:Ld7/o;

    new-instance v2, Lc5/p;

    invoke-direct {v2, v1, v7}, Lc5/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v7, v2}, Ld7/o;->b(ILd7/o$a;)V

    :cond_14b
    invoke-virtual {v1}, Li5/h;->a0()V

    :cond_14e
    return v5
.end method

.method public final getCurrentPosition()J
    .registers 6

    iget-wide v0, p0, Li5/h;->x:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    return-wide v0

    :cond_c
    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v0

    return-wide v0

    :cond_15
    iget-wide v0, p0, Li5/h;->u:J

    return-wide v0
.end method

.method public final getDuration()J
    .registers 6

    invoke-virtual {p0}, Li5/h;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_10

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    :cond_10
    invoke-virtual {p0}, Li5/h;->h()I

    move-result v1

    const-wide/16 v2, 0x0

    iget-object v4, p0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {v0, v1, v4, v2, v3}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-wide v0, v4, Lc5/q1$c;->n:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Li5/h;->m:Li5/h$e;

    iget-object v0, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v0, Lc5/f1;

    return-object v0
.end method

.method public final h()I
    .registers 3

    iget v0, p0, Li5/h;->w:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return v0

    :cond_6
    iget v0, p0, Li5/h;->t:I

    return v0
.end method

.method public final j()V
    .registers 1

    return-void
.end method

.method public final k()I
    .registers 2

    iget v0, p0, Li5/h;->s:I

    return v0
.end method

.method public final l()Lc5/d1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final m(Z)V
    .registers 4

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iget v1, p0, Li5/h;->s:I

    invoke-virtual {p0, v0, v1, p1}, Li5/h;->X(IIZ)V

    iget-object v0, p0, Li5/h;->i:Ld7/o;

    invoke-virtual {v0}, Ld7/o;->a()V

    const-string v0, "Must be called from the main thread."

    if-eqz p1, :cond_31

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object p1

    goto :goto_4d

    :cond_27
    new-instance v0, Lk7/u;

    invoke-direct {v0, p1}, Lk7/u;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :goto_2f
    move-object p1, v0

    goto :goto_4d

    :cond_31
    iget-object p1, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_44

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object p1

    goto :goto_4d

    :cond_44
    new-instance v0, Lk7/r;

    invoke-direct {v0, p1}, Lk7/r;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    goto :goto_2f

    :goto_4d
    new-instance v0, Li5/h$a;

    invoke-direct {v0, p0}, Li5/h$a;-><init>(Li5/h;)V

    iget-object v1, p0, Li5/h;->k:Li5/h$e;

    iput-object v0, v1, Li5/h$e;->b:Lr7/i;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    return-void
.end method

.method public final n(Lc5/g1$d;)V
    .registers 3

    iget-object v0, p0, Li5/h;->i:Ld7/o;

    invoke-virtual {v0, p1}, Ld7/o;->c(Lc5/g1$d;)V

    return-void
.end method

.method public final o()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public final q()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final r()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 5

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lc5/f1;

    iget p1, p1, Lc5/f1;->a:F

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p1, v1, v2}, Ld7/j0;->j(FFF)F

    move-result p1

    invoke-direct {v0, p1}, Lc5/f1;-><init>(F)V

    invoke-virtual {p0, v0}, Li5/h;->W(Lc5/f1;)V

    iget-object p1, p0, Li5/h;->i:Ld7/o;

    invoke-virtual {p1}, Ld7/o;->a()V

    iget-object p1, p0, Li5/h;->n:Lk7/d;

    iget v0, v0, Lc5/f1;->a:F

    float-to-double v0, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v2

    if-nez v2, :cond_34

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object p1

    goto :goto_3d

    :cond_34
    new-instance v2, Lk7/w;

    invoke-direct {v2, p1, v0, v1}, Lk7/w;-><init>(Lk7/d;D)V

    invoke-static {v2}, Lk7/d;->B(Lk7/d0;)V

    move-object p1, v2

    :goto_3d
    new-instance v0, Li5/h$b;

    invoke-direct {v0, p0}, Li5/h$b;-><init>(Li5/h;)V

    iget-object v1, p0, Li5/h;->m:Li5/h$e;

    iput-object v0, v1, Li5/h$e;->b:Lr7/i;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    return-void
.end method

.method public final t()Lc5/q1;
    .registers 2

    iget-object v0, p0, Li5/h;->o:Li5/i;

    return-object v0
.end method

.method public final u(I)V
    .registers 5

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, p1}, Li5/h;->Z(I)V

    iget-object v0, p0, Li5/h;->i:Ld7/o;

    invoke-virtual {v0}, Ld7/o;->a()V

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-eqz p1, :cond_1f

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_20

    if-ne p1, v1, :cond_19

    const/4 v1, 0x1

    goto :goto_20

    :cond_19
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_1f
    const/4 v1, 0x0

    :cond_20
    :goto_20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "Must be called from the main thread."

    invoke-static {p1}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Lk7/d;->A()Z

    move-result p1

    if-nez p1, :cond_33

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object p1

    goto :goto_3b

    :cond_33
    new-instance p1, Lk7/n;

    invoke-direct {p1, v0, v1}, Lk7/n;-><init>(Lk7/d;I)V

    invoke-static {p1}, Lk7/d;->B(Lk7/d0;)V

    :goto_3b
    new-instance v0, Li5/h$c;

    invoke-direct {v0, p0}, Li5/h$c;-><init>(Li5/h;)V

    iget-object v1, p0, Li5/h;->l:Li5/h$e;

    iput-object v0, v1, Li5/h$e;->b:Lr7/i;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    return-void
.end method

.method public final v()Landroid/os/Looper;
    .registers 2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public final w()I
    .registers 2

    iget-object v0, p0, Li5/h;->l:Li5/h$e;

    iget-object v0, v0, Li5/h$e;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public final y()Lb7/g;
    .registers 2

    iget-object v0, p0, Li5/h;->q:Lb7/g;

    return-object v0
.end method

.method public final z(IJ)V
    .registers 12

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v3, 0x0

    cmp-long v5, p2, v1

    if-eqz v5, :cond_16

    goto :goto_17

    :cond_16
    move-wide p2, v3

    :goto_17
    iget-object v1, p0, Li5/h;->i:Ld7/o;

    if-eqz v0, :cond_95

    invoke-virtual {p0}, Li5/h;->h()I

    move-result v0

    iget-object v2, p0, Li5/h;->h:Li5/h$d;

    if-eq v0, p1, :cond_55

    iget-object v0, p0, Li5/h;->n:Lk7/d;

    iget-object v5, p0, Li5/h;->o:Li5/i;

    const/4 v6, 0x0

    iget-object v7, p0, Li5/h;->f:Lc5/q1$b;

    invoke-virtual {v5, p1, v7, v6}, Li5/i;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget-object v5, v7, Lc5/q1$b;->b:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "Must be called from the main thread."

    invoke-static {v6}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Lk7/d;->A()Z

    move-result v6

    if-nez v6, :cond_48

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object v0

    goto :goto_51

    :cond_48
    new-instance v6, Lk7/o;

    invoke-direct {v6, v0, v5, p2, p3}, Lk7/o;-><init>(Lk7/d;IJ)V

    invoke-static {v6}, Lk7/d;->B(Lk7/d0;)V

    move-object v0, v6

    :goto_51
    invoke-virtual {v0, v2}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    goto :goto_5e

    :cond_55
    iget-object v0, p0, Li5/h;->n:Lk7/d;

    invoke-virtual {v0, p2, p3}, Lk7/d;->r(J)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->g(Lr7/i;)V

    :goto_5e
    invoke-virtual {p0}, Li5/h;->U()Lc5/g1$e;

    move-result-object v0

    iget v2, p0, Li5/h;->v:I

    const/4 v5, 0x1

    add-int/2addr v2, v5

    iput v2, p0, Li5/h;->v:I

    iput p1, p0, Li5/h;->w:I

    iput-wide p2, p0, Li5/h;->x:J

    invoke-virtual {p0}, Li5/h;->U()Lc5/g1$e;

    move-result-object p2

    new-instance p3, Li5/e;

    invoke-direct {p3, v0, p2}, Li5/e;-><init>(Lc5/g1$e;Lc5/g1$e;)V

    const/16 v2, 0xc

    invoke-virtual {v1, v2, p3}, Ld7/o;->b(ILd7/o$a;)V

    iget p3, v0, Lc5/g1$e;->b:I

    iget p2, p2, Lc5/g1$e;->b:I

    if-eq p3, p2, :cond_91

    iget-object p2, p0, Li5/h;->o:Li5/i;

    iget-object p3, p0, Lc5/e;->a:Lc5/q1$c;

    invoke-virtual {p2, p1, p3, v3, v4}, Li5/i;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-object p1, p3, Lc5/q1$c;->c:Lc5/t0;

    new-instance p2, Lc5/v;

    invoke-direct {p2, p1}, Lc5/v;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v5, p2}, Ld7/o;->b(ILd7/o$a;)V

    :cond_91
    invoke-virtual {p0}, Li5/h;->a0()V

    goto :goto_a3

    :cond_95
    iget p1, p0, Li5/h;->v:I

    if-nez p1, :cond_a3

    new-instance p1, Landroidx/mediarouter/media/x;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Landroidx/mediarouter/media/x;-><init>(I)V

    const/4 p2, -0x1

    invoke-virtual {v1, p2, p1}, Ld7/o;->b(ILd7/o$a;)V

    :cond_a3
    :goto_a3
    invoke-virtual {v1}, Ld7/o;->a()V

    return-void
.end method

###### Class i5.h.a (i5.h$a)
.class public final Li5/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lr7/i<",
        "Lk7/d$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Li5/h;


# direct methods
.method public constructor <init>(Li5/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/h$a;->a:Li5/h;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 3

    check-cast p1, Lk7/d$c;

    iget-object p1, p0, Li5/h$a;->a:Li5/h;

    iget-object v0, p1, Li5/h;->n:Lk7/d;

    if-eqz v0, :cond_10

    invoke-virtual {p1, p0}, Li5/h;->d0(Li5/h$a;)V

    iget-object p1, p1, Li5/h;->i:Ld7/o;

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_10
    return-void
.end method

###### Class i5.h.b (i5.h$b)
.class public final Li5/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lr7/i<",
        "Lk7/d$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Li5/h;


# direct methods
.method public constructor <init>(Li5/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/h$b;->a:Li5/h;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 3

    check-cast p1, Lk7/d$c;

    iget-object p1, p0, Li5/h$b;->a:Li5/h;

    iget-object v0, p1, Li5/h;->n:Lk7/d;

    if-eqz v0, :cond_10

    invoke-virtual {p1, p0}, Li5/h;->c0(Li5/h$b;)V

    iget-object p1, p1, Li5/h;->i:Ld7/o;

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_10
    return-void
.end method

###### Class i5.h.c (i5.h$c)
.class public final Li5/h$c;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lr7/i<",
        "Lk7/d$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Li5/h;


# direct methods
.method public constructor <init>(Li5/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/h$c;->a:Li5/h;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 3

    check-cast p1, Lk7/d$c;

    iget-object p1, p0, Li5/h$c;->a:Li5/h;

    iget-object v0, p1, Li5/h;->n:Lk7/d;

    if-eqz v0, :cond_10

    invoke-virtual {p1, p0}, Li5/h;->e0(Li5/h$c;)V

    iget-object p1, p1, Li5/h;->i:Ld7/o;

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_10
    return-void
.end method

###### Class i5.h.d (i5.h$d)
.class public final Li5/h$d;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lr7/i<",
        "Lk7/d$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Li5/h;


# direct methods
.method public constructor <init>(Li5/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/h$d;->a:Li5/h;

    return-void
.end method


# virtual methods
.method public final a(Lr7/h;)V
    .registers 5

    check-cast p1, Lk7/d$c;

    invoke-interface {p1}, Lr7/h;->getStatus()Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    iget p1, p1, Lcom/google/android/gms/common/api/Status;->b:I

    if-eqz p1, :cond_26

    const/16 v0, 0x837

    if-eq p1, v0, :cond_26

    const-string v0, "Seek failed. Error code "

    const-string v1, ": "

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Li5/l;->a(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CastPlayer"

    invoke-static {v0, p1}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    iget-object p1, p0, Li5/h$d;->a:Li5/h;

    iget v0, p1, Li5/h;->v:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Li5/h;->v:I

    if-nez v0, :cond_4c

    iget v0, p1, Li5/h;->w:I

    iput v0, p1, Li5/h;->t:I

    const/4 v0, -0x1

    iput v0, p1, Li5/h;->w:I

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p1, Li5/h;->x:J

    iget-object p1, p1, Li5/h;->i:Ld7/o;

    new-instance v1, Landroidx/mediarouter/media/x;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroidx/mediarouter/media/x;-><init>(I)V

    invoke-virtual {p1, v0, v1}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p1}, Ld7/o;->a()V

    :cond_4c
    return-void
.end method

###### Class i5.h.e (i5.h$e)
.class public final Li5/h$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public b:Lr7/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/i<",
            "Lk7/d$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/h$e;->a:Ljava/lang/Object;

    return-void
.end method

###### Class i5.h.f (i5.h$f)
.class public final Li5/h$f;
.super Lk7/d$a;

# interfaces
.implements Lj7/h;
.implements Lk7/d$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lk7/d$a;",
        "Lj7/h<",
        "Lj7/c;",
        ">;",
        "Lk7/d$d;"
    }
.end annotation


# instance fields
.field public final synthetic a:Li5/h;


# direct methods
.method public constructor <init>(Li5/h;)V
    .registers 2

    iput-object p1, p0, Li5/h$f;->a:Li5/h;

    invoke-direct {p0}, Lk7/d$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 4

    iget-object v0, p0, Li5/h$f;->a:Li5/h;

    iput-wide p1, v0, Li5/h;->u:J

    return-void
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Li5/h$f;->a:Li5/h;

    invoke-virtual {v0}, Li5/h;->f0()Z

    iget-object v0, v0, Li5/h;->i:Ld7/o;

    invoke-virtual {v0}, Ld7/o;->a()V

    return-void
.end method

.method public final bridge synthetic c(Lj7/f;)V
    .registers 2

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final d()V
    .registers 2

    iget-object v0, p0, Li5/h$f;->a:Li5/h;

    invoke-virtual {v0}, Li5/h;->b0()V

    return-void
.end method

.method public final f(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    iget-object p1, p0, Li5/h$f;->a:Li5/h;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Li5/h;->Y(Lk7/d;)V

    return-void
.end method

.method public final g(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    iget-object p1, p0, Li5/h$f;->a:Li5/h;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Li5/h;->Y(Lk7/d;)V

    return-void
.end method

.method public final h(Lj7/f;Ljava/lang/String;)V
    .registers 3

    check-cast p1, Lj7/c;

    iget-object p2, p0, Li5/h$f;->a:Li5/h;

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object p1

    invoke-virtual {p2, p1}, Li5/h;->Y(Lk7/d;)V

    return-void
.end method

.method public final i(Lj7/f;I)V
    .registers 4

    check-cast p1, Lj7/c;

    const-string p1, "Session resume failed. Error code "

    const-string v0, ": "

    invoke-static {p2, p1, v0}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Li5/l;->a(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CastPlayer"

    invoke-static {p2, p1}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final j(Lj7/f;Z)V
    .registers 3

    check-cast p1, Lj7/c;

    iget-object p2, p0, Li5/h$f;->a:Li5/h;

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object p1

    invoke-virtual {p2, p1}, Li5/h;->Y(Lk7/d;)V

    return-void
.end method

.method public final bridge synthetic k(Lj7/f;)V
    .registers 2

    check-cast p1, Lj7/c;

    return-void
.end method

.method public final m(Lj7/f;I)V
    .registers 4

    check-cast p1, Lj7/c;

    const-string p1, "Session start failed. Error code "

    const-string v0, ": "

    invoke-static {p2, p1, v0}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Li5/l;->a(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CastPlayer"

    invoke-static {p2, p1}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final bridge synthetic o(Lj7/f;Ljava/lang/String;)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

###### Class i5.a (i5.a)
.class public final synthetic Li5/a;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(ZI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Li5/a;->a:Z

    iput p2, p0, Li5/a;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Li5/a;->b:I

    check-cast p1, Lc5/g1$b;

    iget-boolean v1, p0, Li5/a;->a:Z

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->S(IZ)V

    return-void
.end method

###### Class i5.b (i5.b)
.class public final synthetic Li5/b;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Li5/b;->a:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Li5/b;->a:I

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->n(I)V

    return-void
.end method

###### Class i5.c (i5.c)
.class public final synthetic Li5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(ZI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Li5/c;->a:Z

    iput p2, p0, Li5/c;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Li5/c;->b:I

    check-cast p1, Lc5/g1$b;

    iget-boolean v1, p0, Li5/c;->a:Z

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->L(IZ)V

    return-void
.end method

###### Class i5.d (i5.d)
.class public final synthetic Li5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Li5/d;->a:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Li5/d;->a:I

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->t(I)V

    return-void
.end method

###### Class i5.e (i5.e)
.class public final synthetic Li5/e;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/g1$e;

.field public final synthetic b:Lc5/g1$e;


# direct methods
.method public synthetic constructor <init>(Lc5/g1$e;Lc5/g1$e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/e;->a:Lc5/g1$e;

    iput-object p2, p0, Li5/e;->b:Lc5/g1$e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lc5/g1$b;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lc5/g1$b;->E(I)V

    iget-object v1, p0, Li5/e;->a:Lc5/g1$e;

    iget-object v2, p0, Li5/e;->b:Lc5/g1$e;

    invoke-interface {p1, v0, v1, v2}, Lc5/g1$b;->P(ILc5/g1$e;Lc5/g1$e;)V

    return-void
.end method

###### Class i5.f (i5.f)
.class public final synthetic Li5/f;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Li5/f;->a:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 3

    iget-boolean v0, p0, Li5/f;->a:Z

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->Z(Z)V

    return-void
.end method

###### Class i5.g (i5.g)
.class public final synthetic Li5/g;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Lc5/g1$e;

.field public final synthetic b:Lc5/g1$e;


# direct methods
.method public synthetic constructor <init>(Lc5/g1$e;Lc5/g1$e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li5/g;->a:Lc5/g1$e;

    iput-object p2, p0, Li5/g;->b:Lc5/g1$e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lc5/g1$b;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lc5/g1$b;->E(I)V

    iget-object v1, p0, Li5/g;->a:Lc5/g1$e;

    iget-object v2, p0, Li5/g;->b:Lc5/g1$e;

    invoke-interface {p1, v0, v1, v2}, Lc5/g1$b;->P(ILc5/g1$e;Lc5/g1$e;)V

    return-void
.end method
