###### Class k7.d (k7.d)
.class public final Lk7/d;
.super Ljava/lang/Object;

# interfaces
.implements Li7/a$d;


# static fields
.field public static final synthetic k:I


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lcom/google/android/gms/internal/cast/i0;

.field public final c:Lo7/n;

.field public final d:Lk7/y;

.field public final e:Lk7/b;
    .annotation runtime Lorg/checkerframework/checker/initialization/qual/NotOnlyInitialized;
    .end annotation
.end field

.field public f:Li7/x0;

.field public final g:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final h:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public final i:Lj$/util/concurrent/ConcurrentHashMap;

.field public final j:Lj$/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lo7/n;->A:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lo7/n;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lk7/d;->i:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lk7/d;->j:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    new-instance v0, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    new-instance v0, Lk7/y;

    invoke-direct {v0, p0}, Lk7/y;-><init>(Lk7/d;)V

    iput-object v0, p0, Lk7/d;->d:Lk7/y;

    iput-object p1, p0, Lk7/d;->c:Lo7/n;

    new-instance v1, Lk7/f0;

    invoke-direct {v1, p0}, Lk7/f0;-><init>(Lk7/d;)V

    iput-object v1, p1, Lo7/n;->h:Lk7/f0;

    iput-object v0, p1, Lo7/s;->c:Lk7/y;

    new-instance p1, Lk7/b;

    invoke-direct {p1, p0}, Lk7/b;-><init>(Lk7/d;)V

    iput-object p1, p0, Lk7/d;->e:Lk7/b;

    return-void
.end method

.method public static final B(Lk7/d0;)V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lk7/d0;->m()V
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_3} :catch_15
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x834

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    new-instance v1, Lk7/c0;

    invoke-direct {v1, v0}, Lk7/c0;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->f(Lr7/h;)V

    return-void

    :catch_15
    move-exception p0

    throw p0
.end method

.method public static u()Lk7/a0;
    .registers 4
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    new-instance v0, Lk7/a0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(I)V

    new-instance v1, Lcom/google/android/gms/common/api/Status;

    const/16 v2, 0x11

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    new-instance v2, Lk7/z;

    invoke-direct {v2, v1}, Lk7/z;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->f(Lr7/h;)V

    return-object v0
.end method


# virtual methods
.method public final A()Z
    .registers 2

    iget-object v0, p0, Lk7/d;->f:Li7/x0;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 47
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lk7/d;->c:Lo7/n;

    iget-object v3, v0, Lo7/n;->p:Lo7/q;

    iget-object v4, v0, Lo7/n;->o:Lo7/q;

    const-string v5, "insertBefore"

    const-string v6, "QUEUE_ITEMS"

    const-string v7, "QUEUE_CHANGE"

    const-string v8, "QUEUE_ITEM_IDS"

    const-string v9, "itemIds"

    iget-object v10, v0, Lo7/n;->j:Lo7/q;

    iget-object v11, v0, Lo7/s;->d:Ljava/util/List;

    iget-object v12, v0, Lo7/s;->a:Lo7/b;

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Object;

    const/4 v15, 0x0

    aput-object v2, v14, v15

    const/16 v16, 0x1

    const-string v13, "message received: %s"

    invoke-virtual {v12, v13, v14}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v13, v12, Lo7/b;->a:Ljava/lang/String;

    :try_start_29
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v15, "type"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v1, "requestId"

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    const-wide/16 v5, -0x1

    invoke-virtual {v14, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    move-result v20
    :try_end_44
    .catch Lorg/json/JSONException; {:try_start_29 .. :try_end_44} :catch_85

    move-wide/from16 v21, v5

    const/16 v5, 0x834

    const/4 v6, 0x0

    sparse-switch v20, :sswitch_data_418

    goto/16 :goto_3ff

    :sswitch_4e
    invoke-virtual {v15, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3ff

    :try_start_54
    iget-object v3, v0, Lo7/n;->t:Lo7/q;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v2, v4, v6}, Lo7/q;->b(JILo7/m;)V

    invoke-virtual {v0, v14, v8}, Lo7/n;->h(Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object v1, v0, Lo7/n;->h:Lk7/f0;

    if-eqz v1, :cond_3ff

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1}, Lo7/n;->m(Lorg/json/JSONArray;)[I

    move-result-object v1

    if-eqz v1, :cond_3ff

    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_75
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$a;

    invoke-virtual {v2, v1}, Lk7/d$a;->e([I)V
    :try_end_84
    .catch Lorg/json/JSONException; {:try_start_54 .. :try_end_84} :catch_85

    goto :goto_75

    :catch_85
    move-exception v0

    goto/16 :goto_400

    :sswitch_88
    const-string v5, "MEDIA_STATUS"

    invoke-virtual {v15, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3ff

    :try_start_90
    const-string v5, "status"

    invoke-virtual {v14, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_1a2

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v10, v1, v2}, Lo7/q;->d(J)Z

    move-result v7

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v8
    :try_end_ab
    .catch Lorg/json/JSONException; {:try_start_90 .. :try_end_ab} :catch_85

    :try_start_ab
    iget-wide v9, v4, Lo7/q;->c:J

    cmp-long v14, v9, v21

    if-eqz v14, :cond_b3

    const/4 v9, 0x1

    goto :goto_b4

    :cond_b3
    const/4 v9, 0x0

    :goto_b4
    monitor-exit v8
    :try_end_b5
    .catchall {:try_start_ab .. :try_end_b5} :catchall_19f

    if-eqz v9, :cond_c0

    :try_start_b7
    invoke-virtual {v4, v1, v2}, Lo7/q;->d(J)Z

    move-result v4

    if-eqz v4, :cond_be

    goto :goto_c0

    :cond_be
    :goto_be
    const/4 v3, 0x1

    goto :goto_ce

    :cond_c0
    :goto_c0
    invoke-virtual {v3}, Lo7/q;->c()Z

    move-result v4

    if-eqz v4, :cond_cd

    invoke-virtual {v3, v1, v2}, Lo7/q;->d(J)Z

    move-result v3

    if-nez v3, :cond_cd

    goto :goto_be

    :cond_cd
    const/4 v3, 0x0

    :goto_ce
    if-nez v7, :cond_da

    iget-object v4, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v4, :cond_d5

    goto :goto_da

    :cond_d5
    invoke-virtual {v4, v5, v3}, Lcom/google/android/gms/cast/MediaStatus;->i(Lorg/json/JSONObject;I)I

    move-result v3

    goto :goto_119

    :cond_da
    :goto_da
    new-instance v18, Lcom/google/android/gms/cast/MediaStatus;

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v27, 0x0

    const-wide/16 v29, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    invoke-direct/range {v18 .. v44}, Lcom/google/android/gms/cast/MediaStatus;-><init>(Lcom/google/android/gms/cast/MediaInfo;JIDIIJJDZ[JIILjava/lang/String;ILjava/util/ArrayList;ZLcom/google/android/gms/cast/AdBreakStatus;Lcom/google/android/gms/cast/VideoInfo;Lcom/google/android/gms/cast/MediaLiveSeekableRange;Lcom/google/android/gms/cast/MediaQueueData;)V

    move-object/from16 v3, v18

    const/4 v4, 0x0

    invoke-virtual {v3, v5, v4}, Lcom/google/android/gms/cast/MediaStatus;->i(Lorg/json/JSONObject;I)I

    iput-object v3, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v0, Lo7/n;->e:J

    const/16 v3, 0x7f

    :goto_119
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_129

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v0, Lo7/n;->e:J

    const/4 v4, -0x1

    iput v4, v0, Lo7/n;->i:I

    invoke-virtual {v0}, Lo7/n;->l()V

    :cond_129
    and-int/lit8 v4, v3, 0x2

    if-eqz v4, :cond_136

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v0, Lo7/n;->e:J

    invoke-virtual {v0}, Lo7/n;->l()V

    :cond_136
    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_140

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v0, Lo7/n;->e:J

    :cond_140
    and-int/lit8 v4, v3, 0x4

    if-eqz v4, :cond_147

    invoke-virtual {v0}, Lo7/n;->i()V

    :cond_147
    and-int/lit8 v4, v3, 0x8

    if-eqz v4, :cond_14e

    invoke-virtual {v0}, Lo7/n;->k()V

    :cond_14e
    and-int/lit8 v4, v3, 0x10

    if-eqz v4, :cond_155

    invoke-virtual {v0}, Lo7/n;->j()V

    :cond_155
    and-int/lit8 v4, v3, 0x20

    if-eqz v4, :cond_191

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v0, Lo7/n;->e:J

    iget-object v4, v0, Lo7/n;->h:Lk7/f0;

    if-eqz v4, :cond_191

    iget-object v4, v4, Lk7/f0;->a:Lk7/d;

    iget-object v5, v4, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_16b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_17b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lk7/d$b;

    invoke-interface {v7}, Lk7/d$b;->a()V

    goto :goto_16b

    :cond_17b
    iget-object v4, v4, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_181
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_191

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lk7/d$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_181

    :cond_191
    and-int/lit8 v3, v3, 0x40

    if-eqz v3, :cond_1b0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v0, Lo7/n;->e:J

    invoke-virtual {v0}, Lo7/n;->l()V
    :try_end_19e
    .catch Lorg/json/JSONException; {:try_start_b7 .. :try_end_19e} :catch_85

    goto :goto_1b0

    :catchall_19f
    move-exception v0

    :try_start_1a0
    monitor-exit v8
    :try_end_1a1
    .catchall {:try_start_1a0 .. :try_end_1a1} :catchall_19f

    :try_start_1a1
    throw v0

    :cond_1a2
    iput-object v6, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    invoke-virtual {v0}, Lo7/n;->l()V

    invoke-virtual {v0}, Lo7/n;->i()V

    invoke-virtual {v0}, Lo7/n;->k()V

    invoke-virtual {v0}, Lo7/n;->j()V

    :cond_1b0
    :goto_1b0
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo7/q;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v2, v4, v6}, Lo7/q;->b(JILo7/m;)V
    :try_end_1c4
    .catch Lorg/json/JSONException; {:try_start_1a1 .. :try_end_1c4} :catch_85

    goto :goto_1b4

    :sswitch_1c5
    const-string v0, "INVALID_PLAYER_STATE"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ff

    :try_start_1cd
    const-string v0, "received unexpected error: Invalid Player State."

    const/4 v4, 0x0

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v12, v0, v3}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1dd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo7/q;

    invoke-static {v14}, Lo7/n;->f(Lorg/json/JSONObject;)Lo7/m;

    move-result-object v4

    invoke-virtual {v3, v1, v2, v5, v4}, Lo7/q;->b(JILo7/m;)V
    :try_end_1f0
    .catch Lorg/json/JSONException; {:try_start_1cd .. :try_end_1f0} :catch_85

    goto :goto_1dd

    :sswitch_1f1
    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3ff

    :try_start_1f7
    iget-object v3, v0, Lo7/n;->v:Lo7/q;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v2, v4, v6}, Lo7/q;->b(JILo7/m;)V

    invoke-virtual {v0, v14, v7}, Lo7/n;->h(Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object v1, v0, Lo7/n;->h:Lk7/f0;

    if-eqz v1, :cond_3ff

    const-string v1, "changeType"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lo7/n;->m(Lorg/json/JSONArray;)[I

    move-result-object v2

    move-object/from16 v3, v18

    const/4 v4, 0x0

    invoke-virtual {v14, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    if-eqz v2, :cond_3ff

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4
    :try_end_21f
    .catch Lorg/json/JSONException; {:try_start_1f7 .. :try_end_21f} :catch_85

    sparse-switch v4, :sswitch_data_442

    goto/16 :goto_3ff

    :sswitch_224
    const-string v3, "ITEMS_CHANGE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3ff

    :try_start_22c
    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_236
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1, v2}, Lk7/d$a;->r([I)V
    :try_end_245
    .catch Lorg/json/JSONException; {:try_start_22c .. :try_end_245} :catch_85

    goto :goto_236

    :sswitch_246
    const-string v2, "UPDATE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3ff

    :try_start_24e
    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1}, Lo7/n;->m(Lorg/json/JSONArray;)[I

    move-result-object v1

    const-string v2, "A list of item IDs is expected in a QUEUE UPDATE message."

    invoke-static {v1, v2}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "reorderItemIds"

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_291

    invoke-static {v1}, Lo7/a;->c([I)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v14, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v2}, Lo7/n;->m(Lorg/json/JSONArray;)[I

    move-result-object v2

    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {v2}, Lo7/a;->c([I)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_281
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lk7/d$a;

    invoke-virtual {v4, v3, v1, v2}, Lk7/d$a;->q(ILjava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_281

    :cond_291
    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$a;

    invoke-virtual {v2, v1}, Lk7/d$a;->e([I)V
    :try_end_2aa
    .catch Lorg/json/JSONException; {:try_start_24e .. :try_end_2aa} :catch_85

    goto :goto_29b

    :sswitch_2ab
    const-string v3, "REMOVE"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3ff

    :try_start_2b3
    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2bd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1, v2}, Lk7/d$a;->p([I)V
    :try_end_2cc
    .catch Lorg/json/JSONException; {:try_start_2b3 .. :try_end_2cc} :catch_85

    goto :goto_2bd

    :sswitch_2cd
    const-string v3, "INSERT"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3ff

    :try_start_2d5
    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2df
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1, v5, v2}, Lk7/d$a;->l(I[I)V
    :try_end_2ee
    .catch Lorg/json/JSONException; {:try_start_2d5 .. :try_end_2ee} :catch_85

    goto :goto_2df

    :sswitch_2ef
    const-string v3, "ERROR"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3ff

    :try_start_2f7
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2fb
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo7/q;

    invoke-static {v14}, Lo7/n;->f(Lorg/json/JSONObject;)Lo7/m;

    move-result-object v6

    invoke-virtual {v4, v1, v2, v5, v6}, Lo7/q;->b(JILo7/m;)V

    goto :goto_2fb

    :cond_30f
    iget-object v1, v0, Lo7/n;->h:Lk7/f0;

    if-nez v1, :cond_315

    goto/16 :goto_3ff

    :cond_315
    invoke-static {v14}, Lcom/google/android/gms/cast/MediaError;->f(Lorg/json/JSONObject;)Lcom/google/android/gms/cast/MediaError;

    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_322
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_331
    .catch Lorg/json/JSONException; {:try_start_2f7 .. :try_end_331} :catch_85

    goto :goto_322

    :sswitch_332
    const-string v3, "SESSION_STATE"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3ff

    :try_start_33a
    iget-object v3, v0, Lo7/n;->y:Lo7/q;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v2, v4, v6}, Lo7/q;->b(JILo7/m;)V

    iget-object v1, v0, Lo7/n;->z:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-eqz v1, :cond_3ff

    const-string v1, "sessionState"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_350

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    :cond_350
    if-eqz v6, :cond_3ff

    invoke-static {v6}, Lcom/google/android/gms/cast/SessionState;->f(Lorg/json/JSONObject;)Lcom/google/android/gms/cast/SessionState;

    move-result-object v1

    iget-object v0, v0, Lo7/n;->z:Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V
    :try_end_35b
    .catch Lorg/json/JSONException; {:try_start_33a .. :try_end_35b} :catch_85

    return-void

    :sswitch_35c
    const-string v0, "LOAD_FAILED"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ff

    :try_start_364
    invoke-static {v14}, Lo7/n;->f(Lorg/json/JSONObject;)Lo7/m;

    move-result-object v0

    invoke-virtual {v10, v1, v2, v5, v0}, Lo7/q;->b(JILo7/m;)V
    :try_end_36b
    .catch Lorg/json/JSONException; {:try_start_364 .. :try_end_36b} :catch_85

    return-void

    :sswitch_36c
    const-string v0, "INVALID_REQUEST"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ff

    :try_start_374
    const-string v0, "received unexpected error: Invalid Request."

    const/4 v4, 0x0

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v12, v0, v3}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_384
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lo7/q;

    invoke-static {v14}, Lo7/n;->f(Lorg/json/JSONObject;)Lo7/m;

    move-result-object v4

    const/16 v5, 0x7d1

    invoke-virtual {v3, v1, v2, v5, v4}, Lo7/q;->b(JILo7/m;)V
    :try_end_399
    .catch Lorg/json/JSONException; {:try_start_374 .. :try_end_399} :catch_85

    goto :goto_384

    :sswitch_39a
    move-object/from16 v3, v19

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3ff

    :try_start_3a2
    iget-object v4, v0, Lo7/n;->u:Lo7/q;

    const/4 v7, 0x0

    invoke-virtual {v4, v1, v2, v7, v6}, Lo7/q;->b(JILo7/m;)V

    invoke-virtual {v0, v14, v3}, Lo7/n;->h(Lorg/json/JSONObject;Ljava/lang/String;)V

    iget-object v1, v0, Lo7/n;->h:Lk7/f0;

    if-eqz v1, :cond_3ff

    const-string v1, "items"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [Lcom/google/android/gms/cast/MediaQueueItem;

    const/4 v4, 0x0

    :goto_3bc
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v4, v3, :cond_3d4

    new-instance v3, Lcom/google/android/gms/cast/MediaQueueItem$a;

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/google/android/gms/cast/MediaQueueItem$a;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v3}, Lcom/google/android/gms/cast/MediaQueueItem$a;->a()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v3

    aput-object v3, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3bc

    :cond_3d4
    iget-object v0, v0, Lo7/n;->h:Lk7/f0;

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3de
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1, v2}, Lk7/d$a;->n([Lcom/google/android/gms/cast/MediaQueueItem;)V
    :try_end_3ed
    .catch Lorg/json/JSONException; {:try_start_3a2 .. :try_end_3ed} :catch_85

    goto :goto_3de

    :sswitch_3ee
    const-string v0, "LOAD_CANCELLED"

    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ff

    :try_start_3f6
    invoke-static {v14}, Lo7/n;->f(Lorg/json/JSONObject;)Lo7/m;

    move-result-object v0

    const/16 v3, 0x835

    invoke-virtual {v10, v1, v2, v3, v0}, Lo7/q;->b(JILo7/m;)V
    :try_end_3ff
    .catch Lorg/json/JSONException; {:try_start_3f6 .. :try_end_3ff} :catch_85

    :cond_3ff
    :goto_3ff
    return-void

    :goto_400
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/16 v17, 0x0

    aput-object v0, v1, v17

    aput-object p1, v1, v16

    const-string v0, "Message is malformed (%s); ignoring: %s"

    invoke-virtual {v12, v0, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :sswitch_data_418
    .sparse-switch
        -0x6d1d76e8 -> :sswitch_3ee
        -0x6ab4c52e -> :sswitch_39a
        -0x430e23f9 -> :sswitch_36c
        -0xfa7664a -> :sswitch_35c
        -0x3b1f298 -> :sswitch_332
        0x3f2d9e8 -> :sswitch_2ef
        0x93422be -> :sswitch_1f1
        0x19b9b2fb -> :sswitch_1c5
        0x3115c4cd -> :sswitch_88
        0x7d988afa -> :sswitch_4e
    .end sparse-switch

    :sswitch_data_442
    .sparse-switch
        -0x7efc4947 -> :sswitch_2cd
        -0x7022137c -> :sswitch_2ab
        -0x6a6cd337 -> :sswitch_246
        0x42ef412f -> :sswitch_224
    .end sparse-switch
.end method

.method public final b(Lk7/d$d;J)V
    .registers 8
    .param p1    # Lk7/d$d;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    if-eqz p1, :cond_45

    iget-object v0, p0, Lk7/d;->i:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_45

    :cond_10
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lk7/d;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lk7/h0;

    if-nez v3, :cond_26

    new-instance v3, Lk7/h0;

    invoke-direct {v3, p0, p2, p3}, Lk7/h0;-><init>(Lk7/d;J)V

    invoke-virtual {v2, v1, v3}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    iget-object p2, v3, Lk7/h0;->a:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p1, v3}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lk7/d;->j()Z

    move-result p1

    if-eqz p1, :cond_45

    iget-object p1, v3, Lk7/h0;->e:Lk7/d;

    iget-object p1, p1, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-object p2, v3, Lk7/h0;->c:Lk7/g0;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p3, 0x1

    iput-boolean p3, v3, Lk7/h0;->d:Z

    iget-wide v0, v3, Lk7/h0;->b:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_45
    :goto_45
    return-void
.end method

.method public final c()J
    .registers 12

    iget-object v1, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v2, p0, Lk7/d;->c:Lo7/n;

    iget-wide v3, v2, Lo7/n;->e:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_38

    iget-object v0, v2, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v0, :cond_17

    goto :goto_38

    :cond_17
    iget-object v3, v0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    if-nez v3, :cond_1c

    goto :goto_38

    :cond_1c
    iget-wide v4, v0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    const-wide/16 v6, 0x0

    cmpl-double v8, v4, v6

    if-nez v8, :cond_26

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    :cond_26
    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v8, 0x2

    if-eq v0, v8, :cond_2c

    goto :goto_2d

    :cond_2c
    move-wide v6, v4

    :goto_2d
    iget-wide v3, v3, Lcom/google/android/gms/cast/AdBreakStatus;->b:J

    move-wide v9, v6

    move-wide v5, v3

    move-wide v3, v9

    const-wide/16 v7, 0x0

    invoke-virtual/range {v2 .. v8}, Lo7/n;->e(DJJ)J

    move-result-wide v5

    :cond_38
    :goto_38
    monitor-exit v1

    return-wide v5

    :catchall_3a
    move-exception v0

    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_3a

    throw v0
.end method

.method public final d()J
    .registers 4

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    invoke-virtual {v1}, Lo7/n;->o()J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final e()Lcom/google/android/gms/cast/MediaQueueItem;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 v0, 0x0

    return-object v0

    :cond_d
    iget v1, v0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/MediaStatus;->g(I)Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v0

    return-object v0
.end method

.method public final f()Lcom/google/android/gms/cast/MediaInfo;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    iget-object v1, v1, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v1, :cond_10

    const/4 v1, 0x0

    goto :goto_12

    :cond_10
    iget-object v1, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    :goto_12
    monitor-exit v0

    return-object v1

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public final g()Lcom/google/android/gms/cast/MediaStatus;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    iget-object v1, v1, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public final h()I
    .registers 3

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v1

    if-eqz v1, :cond_13

    iget v1, v1, Lcom/google/android/gms/cast/MediaStatus;->e:I

    goto :goto_14

    :catchall_11
    move-exception v1

    goto :goto_16

    :cond_13
    const/4 v1, 0x1

    :goto_14
    monitor-exit v0

    return v1

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_11

    throw v1
.end method

.method public final i()J
    .registers 4

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    iget-object v1, v1, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v1, :cond_10

    const/4 v1, 0x0

    goto :goto_12

    :cond_10
    iget-object v1, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    :goto_12
    if-eqz v1, :cond_17

    iget-wide v1, v1, Lcom/google/android/gms/cast/MediaInfo;->e:J

    goto :goto_19

    :cond_17
    const-wide/16 v1, 0x0

    :goto_19
    monitor-exit v0

    return-wide v1

    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method public final j()Z
    .registers 2

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->k()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Lk7/d;->x()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Lk7/d;->o()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Lk7/d;->n()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Lk7/d;->m()Z

    move-result v0

    if-eqz v0, :cond_24

    goto :goto_26

    :cond_24
    const/4 v0, 0x0

    return v0

    :cond_26
    :goto_26
    const/4 v0, 0x1

    return v0
.end method

.method public final k()Z
    .registers 3

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_12

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final l()Z
    .registers 3

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    if-eqz v0, :cond_12

    iget v0, v0, Lcom/google/android/gms/cast/MediaInfo;->b:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final m()Z
    .registers 2

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_11

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final n()Z
    .registers 5

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_36

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v2, :cond_35

    invoke-virtual {p0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1b
    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v2

    if-eqz v2, :cond_2b

    iget v2, v2, Lcom/google/android/gms/cast/MediaStatus;->f:I

    goto :goto_2c

    :catchall_29
    move-exception v1

    goto :goto_32

    :cond_2b
    const/4 v2, 0x0

    :goto_2c
    monitor-exit v0

    const/4 v0, 0x2

    if-eq v2, v0, :cond_31

    return v1

    :cond_31
    return v3

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1b .. :try_end_33} :catchall_29

    throw v1

    :cond_34
    return v1

    :cond_35
    return v3

    :cond_36
    return v1
.end method

.method public final o()Z
    .registers 3

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_12

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final p()Z
    .registers 2

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-boolean v0, v0, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final q(Lk7/d$d;)V
    .registers 5
    .param p1    # Lk7/d$d;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lk7/d;->i:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/h0;

    if-eqz v0, :cond_31

    iget-object v1, v0, Lk7/h0;->a:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_31

    iget-wide v1, v0, Lk7/h0;->b:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v1, p0, Lk7/d;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v0, Lk7/h0;->e:Lk7/d;

    iget-object p1, p1, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-object v1, v0, Lk7/h0;->c:Lk7/g0;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-boolean p1, v0, Lk7/h0;->d:Z

    :cond_31
    return-void
.end method

.method public final r(J)Lcom/google/android/gms/common/api/internal/BasePendingResult;
    .registers 5
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Li7/e;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Li7/e;-><init>(JZ)V

    invoke-virtual {p0, v0}, Lk7/d;->s(Li7/e;)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    move-result-object p1

    return-object p1
.end method

.method public final s(Li7/e;)Lcom/google/android/gms/common/api/internal/BasePendingResult;
    .registers 3
    .param p1    # Li7/e;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_10

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    move-result-object p1

    return-object p1

    :cond_10
    new-instance v0, Lk7/v;

    invoke-direct {v0, p0, p1}, Lk7/v;-><init>(Lk7/d;Li7/e;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    return-object v0
.end method

.method public final t()V
    .registers 4

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->h()I

    move-result v1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_26

    const/4 v2, 0x2

    if-ne v1, v2, :cond_10

    goto :goto_26

    :cond_10
    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_1d
    new-instance v0, Lk7/u;

    invoke-direct {v0, p0}, Lk7/u;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    return-void

    :cond_26
    :goto_26
    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_33

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_33
    new-instance v0, Lk7/r;

    invoke-direct {v0, p0}, Lk7/r;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    return-void
.end method

.method public final v()V
    .registers 5

    iget-object v0, p0, Lk7/d;->f:Li7/x0;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    iget-object v1, v1, Lo7/s;->b:Ljava/lang/String;

    check-cast v0, Li7/c0;

    invoke-static {v1}, Lo7/a;->b(Ljava/lang/String;)V

    iget-object v2, v0, Li7/c0;->B:Ljava/util/HashMap;

    monitor-enter v2

    :try_start_16
    iget-object v3, v0, Li7/c0;->B:Ljava/util/HashMap;

    invoke-virtual {v3, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_16 .. :try_end_1c} :catchall_4b

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v2

    new-instance v3, Li7/r;

    invoke-direct {v3, v0, v1, p0}, Li7/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, v2, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 v1, 0x20dd

    iput v1, v2, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_42

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_42
    new-instance v0, Lk7/i;

    invoke-direct {v0, p0}, Lk7/i;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    return-void

    :catchall_4b
    move-exception v0

    :try_start_4c
    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_4b

    throw v0
.end method

.method public final w(Li7/c0;)V
    .registers 7

    iget-object v0, p0, Lk7/d;->f:Li7/x0;

    if-ne v0, p1, :cond_5

    goto :goto_63

    :cond_5
    if-eqz v0, :cond_5b

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    invoke-virtual {v1}, Lo7/n;->n()V

    iget-object v1, p0, Lk7/d;->e:Lk7/b;

    invoke-virtual {v1}, Lk7/b;->b()V

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lk7/d;->c:Lo7/n;

    iget-object v1, v1, Lo7/s;->b:Ljava/lang/String;

    check-cast v0, Li7/c0;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_53

    iget-object v2, v0, Li7/c0;->B:Ljava/util/HashMap;

    monitor-enter v2

    :try_start_25
    iget-object v3, v0, Li7/c0;->B:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li7/a$d;

    monitor-exit v2
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_50

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v2

    new-instance v4, Li7/q;

    invoke-direct {v4, v0, v3, v1}, Li7/q;-><init>(Li7/c0;Li7/a$d;Ljava/lang/String;)V

    iput-object v4, v2, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 v1, 0x20de

    iput v1, v2, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    iget-object v0, p0, Lk7/d;->d:Lk7/y;

    const/4 v1, 0x0

    iput-object v1, v0, Lk7/y;->a:Li7/x0;

    iget-object v0, p0, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_5b

    :catchall_50
    move-exception p1

    :try_start_51
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    throw p1

    :cond_53
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Channel namespace cannot be null or empty"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5b
    :goto_5b
    iput-object p1, p0, Lk7/d;->f:Li7/x0;

    if-eqz p1, :cond_63

    iget-object v0, p0, Lk7/d;->d:Lk7/y;

    iput-object p1, v0, Lk7/y;->a:Li7/x0;

    :cond_63
    :goto_63
    return-void
.end method

.method public final x()Z
    .registers 3

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_12

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final y()Z
    .registers 6

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lk7/d;->l()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {p0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_15

    return v2

    :cond_15
    const-wide/16 v3, 0x2

    invoke-virtual {v0, v3, v4}, Lcom/google/android/gms/cast/MediaStatus;->h(J)Z

    move-result v3

    if-eqz v3, :cond_22

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-eqz v0, :cond_22

    return v1

    :cond_22
    return v2
.end method

.method public final z(Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lk7/d$d;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, Lk7/d;->o()Z

    move-result p1

    if-nez p1, :cond_58

    invoke-virtual {p0}, Lk7/d;->n()Z

    move-result p1

    if-nez p1, :cond_58

    invoke-virtual {p0}, Lk7/d;->k()Z

    move-result p1

    if-nez p1, :cond_58

    invoke-virtual {p0}, Lk7/d;->x()Z

    move-result p1

    if-eqz p1, :cond_1e

    goto :goto_58

    :cond_1e
    invoke-virtual {p0}, Lk7/d;->m()Z

    move-result p1

    const-wide/16 v1, 0x0

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Lk7/d;->e()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object p1

    if-eqz p1, :cond_73

    iget-object p1, p1, Lcom/google/android/gms/cast/MediaQueueItem;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz p1, :cond_73

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_34
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/d$d;

    invoke-interface {v0, v1, v2}, Lk7/d$d;->a(J)V

    goto :goto_34

    :cond_44
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_48
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/d$d;

    invoke-interface {v0, v1, v2}, Lk7/d$d;->a(J)V

    goto :goto_48

    :cond_58
    :goto_58
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/d$d;

    invoke-virtual {p0}, Lk7/d;->d()J

    move-result-wide v1

    invoke-virtual {p0}, Lk7/d;->i()J

    invoke-interface {v0, v1, v2}, Lk7/d$d;->a(J)V

    goto :goto_5c

    :cond_73
    return-void
.end method

###### Class k7.d.a (k7.d$a)
.class public abstract Lk7/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b()V
    .registers 1

    return-void
.end method

.method public d()V
    .registers 1

    return-void
.end method

.method public e([I)V
    .registers 2
    .param p1    # [I
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public l(I[I)V
    .registers 3
    .param p2    # [I
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public n([Lcom/google/android/gms/cast/MediaQueueItem;)V
    .registers 2
    .param p1    # [Lcom/google/android/gms/cast/MediaQueueItem;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public p([I)V
    .registers 2
    .param p1    # [I
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public q(ILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 4
    .param p2    # Ljava/util/ArrayList;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/ArrayList;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public r([I)V
    .registers 2
    .param p1    # [I
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public s()V
    .registers 1

    return-void
.end method

###### Class k7.d.b (k7.d$b)
.class public interface abstract Lk7/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public abstract l()V
.end method

.method public abstract n()V
.end method

###### Class k7.d.c (k7.d$c)
.class public interface abstract Lk7/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation

###### Class k7.d.InterfaceC0260d (k7.d$d)
.class public interface abstract Lk7/d$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a(J)V
.end method

###### Class i7.q (i7.q)
.class public final synthetic Li7/q;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final synthetic a:Li7/c0;

.field public final synthetic b:Li7/a$d;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Li7/c0;Li7/a$d;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/q;->a:Li7/c0;

    iput-object p2, p0, Li7/q;->b:Li7/a$d;

    iput-object p3, p0, Li7/q;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    iget-object v0, p0, Li7/q;->a:Li7/c0;

    iget v0, v0, Li7/c0;->E:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    const-string v0, "Not active connection"

    invoke-static {v0, v1}, Lt7/g;->h(Ljava/lang/String;Z)V

    iget-object v0, p0, Li7/q;->b:Li7/a$d;

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v0

    iget-object v1, p0, Li7/q;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/16 v1, 0xc

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    :cond_2a
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method
