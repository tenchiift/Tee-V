###### Class com.google.android.gms.cast.MediaStatus (com.google.android.gms.cast.MediaStatus)
.class public Lcom/google/android/gms/cast/MediaStatus;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/MediaStatus;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:Lcom/google/android/gms/cast/MediaInfo;

.field public b:J

.field public c:I

.field public d:D

.field public e:I

.field public f:I

.field public g:J

.field public h:J

.field public i:D

.field public j:Z

.field public k:[J

.field public l:I

.field public m:I

.field public n:Ljava/lang/String;

.field public o:Lorg/json/JSONObject;

.field public p:I

.field public final q:Ljava/util/ArrayList;

.field public r:Z

.field public s:Lcom/google/android/gms/cast/AdBreakStatus;

.field public t:Lcom/google/android/gms/cast/VideoInfo;

.field public u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

.field public v:Lcom/google/android/gms/cast/MediaQueueData;

.field public final w:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "MediaStatus"

    const-string v1, "The log tag cannot be null or empty."

    invoke-static {v0, v1}, Lt7/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Li7/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/MediaStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/cast/MediaInfo;JIDIIJJDZ[JIILjava/lang/String;ILjava/util/ArrayList;ZLcom/google/android/gms/cast/AdBreakStatus;Lcom/google/android/gms/cast/VideoInfo;Lcom/google/android/gms/cast/MediaLiveSeekableRange;Lcom/google/android/gms/cast/MediaQueueData;)V
    .registers 30

    move-object/from16 v0, p19

    move-object/from16 v1, p21

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    iput-wide p2, p0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    iput p4, p0, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iput-wide p5, p0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    iput p7, p0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    iput p8, p0, Lcom/google/android/gms/cast/MediaStatus;->f:I

    iput-wide p9, p0, Lcom/google/android/gms/cast/MediaStatus;->g:J

    iput-wide p11, p0, Lcom/google/android/gms/cast/MediaStatus;->h:J

    move-wide/from16 p1, p13

    iput-wide p1, p0, Lcom/google/android/gms/cast/MediaStatus;->i:D

    move/from16 p1, p15

    iput-boolean p1, p0, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    move-object/from16 p1, p16

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    move/from16 p1, p17

    iput p1, p0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    move/from16 p1, p18

    iput p1, p0, Lcom/google/android/gms/cast/MediaStatus;->m:I

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->n:Ljava/lang/String;

    const/4 p1, 0x0

    if-eqz v0, :cond_4d

    :try_start_3e
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;
    :try_end_45
    .catch Lorg/json/JSONException; {:try_start_3e .. :try_end_45} :catch_48

    :goto_45
    move/from16 p1, p20

    goto :goto_50

    :catch_48
    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->n:Ljava/lang/String;

    goto :goto_45

    :cond_4d
    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    goto :goto_45

    :goto_50
    iput p1, p0, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-eqz v1, :cond_5d

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5d

    invoke-virtual {p0, v1}, Lcom/google/android/gms/cast/MediaStatus;->j(Ljava/util/List;)V

    :cond_5d
    move/from16 p1, p22

    iput-boolean p1, p0, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    move-object/from16 p1, p23

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    move-object/from16 p1, p24

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    move-object/from16 p1, p25

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    move-object/from16 p1, p26

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_5

    goto/16 :goto_d6

    :cond_5
    instance-of v1, p1, Lcom/google/android/gms/cast/MediaStatus;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    goto/16 :goto_d7

    :cond_c
    check-cast p1, Lcom/google/android/gms/cast/MediaStatus;

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    if-eqz v1, :cond_14

    const/4 v1, 0x0

    goto :goto_15

    :cond_14
    const/4 v1, 0x1

    :goto_15
    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    if-eqz v3, :cond_1b

    const/4 v3, 0x0

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x1

    :goto_1c
    if-eq v1, v3, :cond_20

    goto/16 :goto_d7

    :cond_20
    iget-wide v3, p0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    iget-wide v5, p1, Lcom/google/android/gms/cast/MediaStatus;->b:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->c:I

    if-ne v1, v3, :cond_d7

    iget-wide v3, p0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    iget-wide v5, p1, Lcom/google/android/gms/cast/MediaStatus;->d:D

    cmpl-double v1, v3, v5

    if-nez v1, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->e:I

    if-ne v1, v3, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->f:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->f:I

    if-ne v1, v3, :cond_d7

    iget-wide v3, p0, Lcom/google/android/gms/cast/MediaStatus;->g:J

    iget-wide v5, p1, Lcom/google/android/gms/cast/MediaStatus;->g:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_d7

    iget-wide v3, p0, Lcom/google/android/gms/cast/MediaStatus;->i:D

    iget-wide v5, p1, Lcom/google/android/gms/cast/MediaStatus;->i:D

    cmpl-double v1, v3, v5

    if-nez v1, :cond_d7

    iget-boolean v1, p0, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    iget-boolean v3, p1, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    if-ne v1, v3, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->l:I

    if-ne v1, v3, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->m:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->m:I

    if-ne v1, v3, :cond_d7

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->p:I

    iget v3, p1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-ne v1, v3, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([J[J)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-wide v3, p0, Lcom/google/android/gms/cast/MediaStatus;->h:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v3, p1, Lcom/google/android/gms/cast/MediaStatus;->h:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    if-eqz v1, :cond_a8

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    if-eqz v3, :cond_a8

    invoke-static {v1, v3}, Lx7/b;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    :cond_a8
    iget-boolean v1, p0, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    iget-boolean v3, p1, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    if-ne v1, v3, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    iget-object v3, p1, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d7

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    iget-object p1, p1, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    invoke-static {v1, p1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d7

    :goto_d6
    return v0

    :cond_d7
    :goto_d7
    return v2
.end method

.method public final f()Lcom/google/android/gms/cast/AdBreakClipInfo;
    .registers 6
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_40

    :cond_6
    iget-object v0, v0, Lcom/google/android/gms/cast/AdBreakStatus;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_40

    :cond_f
    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-nez v2, :cond_14

    goto :goto_40

    :cond_14
    iget-object v2, v2, Lcom/google/android/gms/cast/MediaInfo;->j:Ljava/util/List;

    if-nez v2, :cond_1a

    move-object v2, v1

    goto :goto_1e

    :cond_1a
    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    :goto_1e
    if-eqz v2, :cond_40

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_40

    :cond_27
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/AdBreakClipInfo;

    iget-object v4, v3, Lcom/google/android/gms/cast/AdBreakClipInfo;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    return-object v3

    :cond_40
    :goto_40
    return-object v1
.end method

.method public final g(I)Lcom/google/android/gms/cast/MediaQueueItem;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    iget-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/cast/MediaQueueItem;

    return-object p1
.end method

.method public final h(J)Z
    .registers 6

    iget-wide v0, p0, Lcom/google/android/gms/cast/MediaStatus;->h:J

    and-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    iget-wide v2, v0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v3, v0, Lcom/google/android/gms/cast/MediaStatus;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-wide v4, v0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget v5, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v0, Lcom/google/android/gms/cast/MediaStatus;->f:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-wide v7, v0, Lcom/google/android/gms/cast/MediaStatus;->g:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-wide v8, v0, Lcom/google/android/gms/cast/MediaStatus;->h:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-wide v9, v0, Lcom/google/android/gms/cast/MediaStatus;->i:D

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    iget-boolean v10, v0, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    iget-object v11, v0, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    invoke-static {v11}, Ljava/util/Arrays;->hashCode([J)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v12, v0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v13, v0, Lcom/google/android/gms/cast/MediaStatus;->m:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v14, v0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    invoke-static {v14}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    iget v15, v0, Lcom/google/android/gms/cast/MediaStatus;->p:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move-object/from16 v16, v1

    iget-boolean v1, v0, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    move-object/from16 v18, v1

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    move-object/from16 v19, v1

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    move-object/from16 v20, v1

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    move-object/from16 v21, v1

    const/16 v1, 0x15

    new-array v1, v1, [Ljava/lang/Object;

    const/16 v22, 0x0

    aput-object v16, v1, v22

    const/16 v16, 0x1

    aput-object v2, v1, v16

    const/4 v2, 0x2

    aput-object v3, v1, v2

    const/4 v2, 0x3

    aput-object v4, v1, v2

    const/4 v2, 0x4

    aput-object v5, v1, v2

    const/4 v2, 0x5

    aput-object v6, v1, v2

    const/4 v2, 0x6

    aput-object v7, v1, v2

    const/4 v2, 0x7

    aput-object v8, v1, v2

    const/16 v2, 0x8

    aput-object v9, v1, v2

    const/16 v2, 0x9

    aput-object v10, v1, v2

    const/16 v2, 0xa

    aput-object v11, v1, v2

    const/16 v2, 0xb

    aput-object v12, v1, v2

    const/16 v2, 0xc

    aput-object v13, v1, v2

    const/16 v2, 0xd

    aput-object v14, v1, v2

    const/16 v2, 0xe

    aput-object v15, v1, v2

    const/16 v2, 0xf

    iget-object v3, v0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    aput-object v3, v1, v2

    const/16 v2, 0x10

    aput-object v17, v1, v2

    const/16 v2, 0x11

    aput-object v18, v1, v2

    const/16 v2, 0x12

    aput-object v19, v1, v2

    const/16 v2, 0x13

    aput-object v20, v1, v2

    const/16 v2, 0x14

    aput-object v21, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method public final i(Lorg/json/JSONObject;I)I
    .registers 32
    .param p1    # Lorg/json/JSONObject;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "extendedStatus"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_51

    :try_start_d
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    :goto_16
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_28

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :catch_26
    nop

    goto :goto_51

    :cond_28
    new-instance v6, Lorg/json/JSONObject;

    new-array v7, v4, [Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    invoke-direct {v6, v0, v5}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONObject;[Ljava/lang/String;)V

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v5

    :goto_39
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_39

    :cond_4d
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_50
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_50} :catch_26

    goto :goto_52

    :cond_51
    :goto_51
    move-object v6, v0

    :goto_52
    const-string v0, "mediaSessionId"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    iget-wide v7, v1, Lcom/google/android/gms/cast/MediaStatus;->b:J

    const/4 v5, 0x1

    cmp-long v0, v2, v7

    if-eqz v0, :cond_63

    iput-wide v2, v1, Lcom/google/android/gms/cast/MediaStatus;->b:J

    const/4 v0, 0x1

    goto :goto_64

    :cond_63
    const/4 v0, 0x0

    :goto_64
    const-string v2, "playerState"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const/4 v7, 0x3

    const/4 v9, 0x2

    if-eqz v3, :cond_ec

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "IDLE"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    const/4 v2, 0x1

    goto :goto_a5

    :cond_7c
    const-string v3, "PLAYING"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_86

    const/4 v2, 0x2

    goto :goto_a5

    :cond_86
    const-string v3, "PAUSED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_90

    const/4 v2, 0x3

    goto :goto_a5

    :cond_90
    const-string v3, "BUFFERING"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9a

    const/4 v2, 0x4

    goto :goto_a5

    :cond_9a
    const-string v3, "LOADING"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a4

    const/4 v2, 0x5

    goto :goto_a5

    :cond_a4
    const/4 v2, 0x0

    :goto_a5
    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->e:I

    if-eq v2, v3, :cond_ad

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->e:I

    or-int/lit8 v0, v0, 0x2

    :cond_ad
    if-ne v2, v5, :cond_ec

    const-string v2, "idleReason"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ec

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CANCELLED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c5

    const/4 v2, 0x2

    goto :goto_e4

    :cond_c5
    const-string v3, "INTERRUPTED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cf

    const/4 v2, 0x3

    goto :goto_e4

    :cond_cf
    const-string v3, "FINISHED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d9

    const/4 v2, 0x1

    goto :goto_e4

    :cond_d9
    const-string v3, "ERROR"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e3

    const/4 v2, 0x4

    goto :goto_e4

    :cond_e3
    const/4 v2, 0x0

    :goto_e4
    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->f:I

    if-eq v2, v3, :cond_ec

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->f:I

    or-int/lit8 v0, v0, 0x2

    :cond_ec
    const-string v2, "playbackRate"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_102

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    iget-wide v10, v1, Lcom/google/android/gms/cast/MediaStatus;->d:D

    cmpl-double v12, v10, v2

    if-eqz v12, :cond_102

    iput-wide v2, v1, Lcom/google/android/gms/cast/MediaStatus;->d:D

    or-int/lit8 v0, v0, 0x2

    :cond_102
    const-string v2, "currentTime"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const-wide v10, 0x408f400000000000L    # 1000.0

    if-eqz v3, :cond_124

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    sget-object v12, Lo7/a;->a:Ljava/util/regex/Pattern;

    mul-double v2, v2, v10

    double-to-long v2, v2

    iget-wide v12, v1, Lcom/google/android/gms/cast/MediaStatus;->g:J

    cmp-long v14, v2, v12

    if-eqz v14, :cond_122

    iput-wide v2, v1, Lcom/google/android/gms/cast/MediaStatus;->g:J

    or-int/lit8 v0, v0, 0x2

    :cond_122
    or-int/lit16 v0, v0, 0x80

    :cond_124
    const-string v2, "supportedMediaCommands"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13a

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    iget-wide v12, v1, Lcom/google/android/gms/cast/MediaStatus;->h:J

    cmp-long v14, v2, v12

    if-eqz v14, :cond_13a

    iput-wide v2, v1, Lcom/google/android/gms/cast/MediaStatus;->h:J

    or-int/lit8 v0, v0, 0x2

    :cond_13a
    const-string v2, "volume"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_166

    if-nez p2, :cond_166

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "level"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v12

    iget-wide v14, v1, Lcom/google/android/gms/cast/MediaStatus;->i:D

    cmpl-double v3, v12, v14

    if-eqz v3, :cond_158

    iput-wide v12, v1, Lcom/google/android/gms/cast/MediaStatus;->i:D

    or-int/lit8 v0, v0, 0x2

    :cond_158
    const-string v3, "muted"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    iget-boolean v3, v1, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    if-eq v2, v3, :cond_166

    iput-boolean v2, v1, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    or-int/lit8 v0, v0, 0x2

    :cond_166
    const-string v2, "activeTrackIds"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const/4 v12, 0x0

    if-eqz v3, :cond_174

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_175

    :cond_174
    move-object v2, v12

    :goto_175
    sget-object v3, Lo7/a;->a:Ljava/util/regex/Pattern;

    if-nez v2, :cond_17b

    move-object v3, v12

    goto :goto_191

    :cond_17b
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    new-array v3, v3, [J

    const/4 v13, 0x0

    :goto_182
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_191

    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v14

    aput-wide v14, v3, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_182

    :cond_191
    :goto_191
    if-eqz v3, :cond_1ad

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    if-nez v2, :cond_198

    goto :goto_1b1

    :cond_198
    array-length v2, v2

    array-length v13, v3

    if-ne v2, v13, :cond_1b1

    const/4 v2, 0x0

    :goto_19d
    array-length v13, v3

    if-ge v2, v13, :cond_1b5

    iget-object v13, v1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    aget-wide v14, v13, v2

    aget-wide v16, v3, v2

    cmp-long v13, v14, v16

    if-nez v13, :cond_1b1

    add-int/lit8 v2, v2, 0x1

    goto :goto_19d

    :cond_1ad
    iget-object v2, v1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    if-eqz v2, :cond_1b5

    :cond_1b1
    :goto_1b1
    iput-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    or-int/lit8 v0, v0, 0x2

    :cond_1b5
    const-string v2, "customData"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c7

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    iput-object v12, v1, Lcom/google/android/gms/cast/MediaStatus;->n:Ljava/lang/String;

    or-int/lit8 v0, v0, 0x2

    :cond_1c7
    const-string v2, "media"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f0

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    new-instance v3, Lcom/google/android/gms/cast/MediaInfo;

    invoke-direct {v3, v2}, Lcom/google/android/gms/cast/MediaInfo;-><init>(Lorg/json/JSONObject;)V

    iget-object v13, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz v13, :cond_1e2

    invoke-virtual {v13, v3}, Lcom/google/android/gms/cast/MediaInfo;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1e6

    :cond_1e2
    iput-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    or-int/lit8 v0, v0, 0x2

    :cond_1e6
    const-string v3, "metadata"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1f0

    or-int/lit8 v0, v0, 0x4

    :cond_1f0
    const-string v2, "currentItemId"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_204

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->c:I

    if-eq v3, v2, :cond_204

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->c:I

    or-int/lit8 v0, v0, 0x2

    :cond_204
    const-string v2, "preloadedItemId"

    invoke-virtual {v6, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->m:I

    if-eq v3, v2, :cond_212

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->m:I

    or-int/lit8 v0, v0, 0x10

    :cond_212
    const-string v2, "loadingItemId"

    invoke-virtual {v6, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->l:I

    if-eq v3, v2, :cond_220

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->l:I

    or-int/lit8 v0, v0, 0x2

    :cond_220
    iget-object v2, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-nez v2, :cond_226

    const/4 v2, -0x1

    goto :goto_228

    :cond_226
    iget v2, v2, Lcom/google/android/gms/cast/MediaInfo;->b:I

    :goto_228
    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->e:I

    iget v13, v1, Lcom/google/android/gms/cast/MediaStatus;->f:I

    iget v14, v1, Lcom/google/android/gms/cast/MediaStatus;->l:I

    iget-object v15, v1, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    iget-object v8, v1, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    if-eq v3, v5, :cond_235

    goto :goto_264

    :cond_235
    if-eq v13, v5, :cond_23f

    if-eq v13, v9, :cond_23c

    if-eq v13, v7, :cond_23f

    goto :goto_241

    :cond_23c
    if-eq v2, v9, :cond_264

    goto :goto_241

    :cond_23f
    if-nez v14, :cond_264

    :goto_241
    iput v4, v1, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iput v4, v1, Lcom/google/android/gms/cast/MediaStatus;->l:I

    iput v4, v1, Lcom/google/android/gms/cast/MediaStatus;->m:I

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25e

    iput v4, v1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v15}, Landroid/util/SparseArray;->clear()V

    or-int/lit8 v0, v0, 0x8

    move v2, v0

    move-wide/from16 v18, v10

    const/16 v17, 0x2

    goto/16 :goto_334

    :cond_25e
    move-wide/from16 v18, v10

    const/16 v17, 0x2

    goto/16 :goto_333

    :cond_264
    :goto_264
    const-string v2, "repeatMode"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_285

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lp7/a;->a(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_279

    iget v2, v1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    goto :goto_27d

    :cond_279
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_27d
    iget v3, v1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-eq v3, v2, :cond_285

    iput v2, v1, Lcom/google/android/gms/cast/MediaStatus;->p:I

    const/4 v2, 0x1

    goto :goto_286

    :cond_285
    const/4 v2, 0x0

    :goto_286
    const-string v3, "items"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_32b

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v13

    new-instance v14, Landroid/util/SparseArray;

    invoke-direct {v14}, Landroid/util/SparseArray;-><init>()V

    const/4 v7, 0x0

    :goto_29c
    if-ge v7, v13, :cond_2b9

    const/16 v17, 0x2

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    move-wide/from16 v18, v10

    const-string v10, "itemId"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v14, v7, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v10, v18

    const/4 v9, 0x2

    goto :goto_29c

    :cond_2b9
    move-wide/from16 v18, v10

    const/16 v17, 0x2

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x0

    :goto_2c3
    if-ge v9, v13, :cond_31c

    invoke-virtual {v14, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v1, v12}, Lcom/google/android/gms/cast/MediaStatus;->g(I)Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v12

    if-eqz v12, :cond_2f3

    invoke-virtual {v12, v11}, Lcom/google/android/gms/cast/MediaQueueItem;->f(Lorg/json/JSONObject;)Z

    move-result v11

    or-int/2addr v2, v11

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v15, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eq v9, v10, :cond_318

    :goto_2f1
    const/4 v2, 0x1

    goto :goto_318

    :cond_2f3
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget v10, v1, Lcom/google/android/gms/cast/MediaStatus;->c:I

    if-ne v2, v10, :cond_30f

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz v2, :cond_30f

    new-instance v10, Lcom/google/android/gms/cast/MediaQueueItem$a;

    invoke-direct {v10, v2}, Lcom/google/android/gms/cast/MediaQueueItem$a;-><init>(Lcom/google/android/gms/cast/MediaInfo;)V

    invoke-virtual {v10}, Lcom/google/android/gms/cast/MediaQueueItem$a;->a()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v2

    invoke-virtual {v2, v11}, Lcom/google/android/gms/cast/MediaQueueItem;->f(Lorg/json/JSONObject;)Z

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2f1

    :cond_30f
    new-instance v2, Lcom/google/android/gms/cast/MediaQueueItem;

    invoke-direct {v2, v11}, Lcom/google/android/gms/cast/MediaQueueItem;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2f1

    :cond_318
    :goto_318
    add-int/lit8 v9, v9, 0x1

    const/4 v12, 0x0

    goto :goto_2c3

    :cond_31c
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eq v3, v13, :cond_324

    const/4 v3, 0x0

    goto :goto_325

    :cond_324
    const/4 v3, 0x1

    :goto_325
    xor-int/2addr v3, v5

    or-int/2addr v2, v3

    invoke-virtual {v1, v7}, Lcom/google/android/gms/cast/MediaStatus;->j(Ljava/util/List;)V

    goto :goto_32f

    :cond_32b
    move-wide/from16 v18, v10

    const/16 v17, 0x2

    :goto_32f
    if-eqz v2, :cond_333

    or-int/lit8 v0, v0, 0x8

    :cond_333
    :goto_333
    move v2, v0

    :goto_334
    const-string v0, "breakStatus"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v3, Lcom/google/android/gms/cast/AdBreakStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    if-nez v0, :cond_340

    :cond_33e
    :goto_33e
    const/4 v0, 0x0

    goto :goto_396

    :cond_340
    const-string v3, "currentBreakTime"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_33e

    const-string v7, "currentBreakClipTime"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_351

    goto :goto_33e

    :cond_351
    :try_start_351
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    sget-object v3, Lo7/a;->a:Ljava/util/regex/Pattern;

    const-wide/16 v10, 0x3e8

    mul-long v21, v8, v10

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v7

    mul-long v23, v7, v10

    const-string v3, "breakId"

    invoke-static {v0, v3}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-string v3, "breakClipId"

    invoke-static {v0, v3}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v3, "whenSkippable"

    const-wide/16 v7, -0x1

    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v0, v12, v7

    if-eqz v0, :cond_37b

    mul-long v12, v12, v10

    :cond_37b
    move-wide/from16 v27, v12

    new-instance v20, Lcom/google/android/gms/cast/AdBreakStatus;

    invoke-direct/range {v20 .. v28}, Lcom/google/android/gms/cast/AdBreakStatus;-><init>(JJLjava/lang/String;Ljava/lang/String;J)V
    :try_end_382
    .catch Lorg/json/JSONException; {:try_start_351 .. :try_end_382} :catch_385

    move-object/from16 v0, v20

    goto :goto_396

    :catch_385
    move-exception v0

    sget-object v3, Lcom/google/android/gms/cast/AdBreakStatus;->f:Lo7/b;

    new-array v7, v4, [Ljava/lang/Object;

    iget-object v8, v3, Lo7/b;->a:Ljava/lang/String;

    const-string v9, "Error while creating an AdBreakClipInfo from JSON"

    invoke-virtual {v3, v9, v7}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_33e

    :goto_396
    iget-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    if-nez v3, :cond_39c

    if-nez v0, :cond_3a4

    :cond_39c
    if-eqz v3, :cond_3b7

    invoke-virtual {v3, v0}, Lcom/google/android/gms/cast/AdBreakStatus;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b7

    :cond_3a4
    if-eqz v0, :cond_3b0

    iget-object v3, v0, Lcom/google/android/gms/cast/AdBreakStatus;->c:Ljava/lang/String;

    if-nez v3, :cond_3ae

    iget-object v3, v0, Lcom/google/android/gms/cast/AdBreakStatus;->d:Ljava/lang/String;

    if-eqz v3, :cond_3b0

    :cond_3ae
    const/4 v3, 0x1

    goto :goto_3b1

    :cond_3b0
    const/4 v3, 0x0

    :goto_3b1
    iput-boolean v3, v1, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    iput-object v0, v1, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    or-int/lit8 v2, v2, 0x20

    :cond_3b7
    const-string v0, "videoInfo"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v3, Lcom/google/android/gms/cast/VideoInfo;->d:Lo7/b;

    if-nez v0, :cond_3c4

    :goto_3c1
    const/4 v7, 0x0

    goto/16 :goto_42d

    :cond_3c4
    :try_start_3c4
    const-string v7, "hdrType"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8
    :try_end_3ce
    .catch Lorg/json/JSONException; {:try_start_3c4 .. :try_end_3ce} :catch_425

    const/16 v9, 0xc92

    if-eq v8, v9, :cond_3ff

    const v9, 0x192f6

    if-eq v8, v9, :cond_3f5

    const v9, 0x1bc41

    if-eq v8, v9, :cond_3ec

    const v9, 0x5e8b395

    if-eq v8, v9, :cond_3e2

    goto :goto_409

    :cond_3e2
    const-string v8, "hdr10"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_409

    const/4 v5, 0x2

    goto :goto_413

    :cond_3ec
    const-string v8, "sdr"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_409

    goto :goto_413

    :cond_3f5
    const-string v8, "hdr"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_409

    const/4 v5, 0x4

    goto :goto_413

    :cond_3ff
    const-string v8, "dv"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_409

    const/4 v5, 0x3

    goto :goto_413

    :cond_409
    :goto_409
    :try_start_409
    new-array v5, v5, [Ljava/lang/Object;

    aput-object v7, v5, v4

    const-string v7, "Unknown HDR type: %s"

    invoke-virtual {v3, v7, v5}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v5, 0x0

    :goto_413
    new-instance v7, Lcom/google/android/gms/cast/VideoInfo;

    const-string v8, "width"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v9, "height"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {v7, v8, v0, v5}, Lcom/google/android/gms/cast/VideoInfo;-><init>(III)V
    :try_end_424
    .catch Lorg/json/JSONException; {:try_start_409 .. :try_end_424} :catch_425

    goto :goto_42d

    :catch_425
    const-string v0, "Error while creating a VideoInfo instance from JSON"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v5}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3c1

    :goto_42d
    iget-object v0, v1, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    if-nez v0, :cond_433

    if-nez v7, :cond_43b

    :cond_433
    if-eqz v0, :cond_43f

    invoke-virtual {v0, v7}, Lcom/google/android/gms/cast/VideoInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43f

    :cond_43b
    iput-object v7, v1, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    or-int/lit8 v2, v2, 0x40

    :cond_43f
    const-string v0, "breakInfo"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_454

    iget-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz v3, :cond_454

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/google/android/gms/cast/MediaInfo;->g(Lorg/json/JSONObject;)V

    or-int/lit8 v2, v2, 0x2

    :cond_454
    const-string v0, "queueData"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46e

    new-instance v3, Lcom/google/android/gms/cast/MediaQueueData$a;

    invoke-direct {v3}, Lcom/google/android/gms/cast/MediaQueueData$a;-><init>()V

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/google/android/gms/cast/MediaQueueData$a;->b(Lorg/json/JSONObject;)V

    invoke-virtual {v3}, Lcom/google/android/gms/cast/MediaQueueData$a;->a()Lcom/google/android/gms/cast/MediaQueueData;

    move-result-object v0

    iput-object v0, v1, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    :cond_46e
    const-string v0, "liveSeekableRange"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4d1

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v3, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->CREATOR:Landroid/os/Parcelable$Creator;

    if-nez v0, :cond_480

    :cond_47e
    :goto_47e
    const/4 v12, 0x0

    goto :goto_4cc

    :cond_480
    const-string v3, "start"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_47e

    const-string v5, "end"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_491

    goto :goto_47e

    :cond_491
    :try_start_491
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    sget-object v3, Lo7/a;->a:Ljava/util/regex/Pattern;

    mul-double v6, v6, v18

    double-to-long v9, v6

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-string v3, "isMovingWindow"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    const-string v3, "isLiveDone"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    new-instance v8, Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    mul-double v5, v5, v18

    double-to-long v11, v5

    invoke-direct/range {v8 .. v14}, Lcom/google/android/gms/cast/MediaLiveSeekableRange;-><init>(JJZZ)V
    :try_end_4b2
    .catch Lorg/json/JSONException; {:try_start_491 .. :try_end_4b2} :catch_4b4

    move-object v12, v8

    goto :goto_4cc

    :catch_4b4
    sget-object v3, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->e:Lo7/b;

    const-string v5, "Ignoring Malformed MediaLiveSeekableRange: "

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, v3, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v3, v0, v4}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_47e

    :goto_4cc
    iput-object v12, v1, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    or-int/lit8 v0, v2, 0x2

    goto :goto_4db

    :cond_4d1
    iget-object v0, v1, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-eqz v0, :cond_4d7

    or-int/lit8 v2, v2, 0x2

    :cond_4d7
    const/4 v3, 0x0

    iput-object v3, v1, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    move v0, v2

    :goto_4db
    return v0
.end method

.method public final j(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/gms/cast/MediaQueueItem;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    if-eqz p1, :cond_28

    const/4 v2, 0x0

    :goto_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_28

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/cast/MediaQueueItem;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v3, v3, Lcom/google/android/gms/cast/MediaQueueItem;->b:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_28
    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 10
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->o:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a
    iput-object v0, p0, Lcom/google/android/gms/cast/MediaStatus;->n:Ljava/lang/String;

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    iget-wide v1, p0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    const/4 v3, 0x3

    const/16 v4, 0x8

    invoke-static {p1, v3, v4}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->c:I

    const/4 v2, 0x4

    invoke-static {p1, v2, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v5, p0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    const/4 v1, 0x5

    invoke-static {p1, v1, v4}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v5, v6}, Landroid/os/Parcel;->writeDouble(D)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const/4 v3, 0x6

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->f:I

    const/4 v3, 0x7

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v5, p0, Lcom/google/android/gms/cast/MediaStatus;->g:J

    invoke-static {p1, v4, v4}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    iget-wide v5, p0, Lcom/google/android/gms/cast/MediaStatus;->h:J

    const/16 v1, 0x9

    invoke-static {p1, v1, v4}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v5, v6}, Landroid/os/Parcel;->writeLong(J)V

    iget-wide v5, p0, Lcom/google/android/gms/cast/MediaStatus;->i:D

    const/16 v1, 0xa

    invoke-static {p1, v1, v4}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v5, v6}, Landroid/os/Parcel;->writeDouble(D)V

    iget-boolean v1, p0, Lcom/google/android/gms/cast/MediaStatus;->j:Z

    const/16 v3, 0xb

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xc

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaStatus;->k:[J

    invoke-static {p1, v1, v3}, La1/h;->u(Landroid/os/Parcel;I[J)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->l:I

    const/16 v3, 0xd

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->m:I

    const/16 v3, 0xe

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xf

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaStatus;->n:Ljava/lang/String;

    invoke-static {p1, v1, v3}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaStatus;->p:I

    const/16 v3, 0x10

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x11

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-static {p1, v1, v3}, La1/h;->z(Landroid/os/Parcel;ILjava/util/List;)V

    iget-boolean v1, p0, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    const/16 v3, 0x12

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x13

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->s:Lcom/google/android/gms/cast/AdBreakStatus;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 v1, 0x14

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->t:Lcom/google/android/gms/cast/VideoInfo;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 v1, 0x15

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 v1, 0x16

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaStatus;->v:Lcom/google/android/gms/cast/MediaQueueData;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    invoke-static {p1, v0}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method
