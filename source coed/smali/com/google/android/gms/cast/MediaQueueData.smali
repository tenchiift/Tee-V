###### Class com.google.android.gms.cast.MediaQueueData (com.google.android.gms.cast.MediaQueueData)
.class public Lcom/google/android/gms/cast/MediaQueueData;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/MediaQueueData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:Ljava/lang/String;

.field public e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

.field public f:I

.field public g:Ljava/util/ArrayList;

.field public h:I

.field public i:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/m0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/MediaQueueData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    invoke-virtual {p0}, Lcom/google/android/gms/cast/MediaQueueData;->f()V

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    if-ne p0, p1, :cond_3

    goto :goto_56

    :cond_3
    instance-of v0, p1, Lcom/google/android/gms/cast/MediaQueueData;

    if-nez v0, :cond_8

    goto :goto_58

    :cond_8
    check-cast p1, Lcom/google/android/gms/cast/MediaQueueData;

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    iget v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    if-ne v0, v1, :cond_58

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    invoke-static {v0, v1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    iget v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    if-ne v0, v1, :cond_58

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    iget v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    iget v1, p1, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    if-ne v0, v1, :cond_58

    iget-wide v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    iget-wide v2, p1, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_58

    :goto_56
    const/4 p1, 0x1

    return p1

    :cond_58
    :goto_58
    const/4 p1, 0x0

    return p1
.end method

.method public final f()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iput v1, p0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iput v1, p0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    return-void
.end method

.method public final hashCode()I
    .registers 12

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    iget v2, p0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iget-object v4, p0, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    iget v5, p0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iget v7, p0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-wide v8, p0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const/16 v9, 0x9

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v0, v9, v10

    const/4 v0, 0x1

    aput-object v1, v9, v0

    const/4 v0, 0x2

    aput-object v2, v9, v0

    const/4 v0, 0x3

    aput-object v3, v9, v0

    const/4 v0, 0x4

    aput-object v4, v9, v0

    const/4 v0, 0x5

    aput-object v5, v9, v0

    const/4 v0, 0x6

    aput-object v6, v9, v0

    const/4 v0, 0x7

    aput-object v7, v9, v0

    const/16 v0, 0x8

    aput-object v8, v9, v0

    invoke-static {v9}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    invoke-static {p1, v1, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    invoke-static {p1, v1, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    iget v1, p0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    const/4 v2, 0x4

    invoke-static {p1, v2, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v1, 0x5

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    invoke-static {p1, v1, v3}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v1, 0x6

    iget-object v3, p0, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    invoke-static {p1, v1, v3, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    iget p2, p0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    const/4 v1, 0x7

    invoke-static {p1, v1, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    if-nez p2, :cond_36

    const/4 p2, 0x0

    goto :goto_3a

    :cond_36
    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    :goto_3a
    const/16 v1, 0x8

    invoke-static {p1, v1, p2}, La1/h;->z(Landroid/os/Parcel;ILjava/util/List;)V

    iget p2, p0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    const/16 v3, 0x9

    invoke-static {p1, v3, v2}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-wide v2, p0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    const/16 p2, 0xa

    invoke-static {p1, p2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    invoke-static {p1, v0}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method

###### Class com.google.android.gms.cast.MediaQueueData.a (com.google.android.gms.cast.MediaQueueData$a)
.class public final Lcom/google/android/gms/cast/MediaQueueData$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/gms/cast/MediaQueueData;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/cast/MediaQueueData;

    invoke-direct {v0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaQueueData;->f()V

    iput-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData$a;->a:Lcom/google/android/gms/cast/MediaQueueData;

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/gms/cast/MediaQueueData;
    .registers 4
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    new-instance v0, Lcom/google/android/gms/cast/MediaQueueData;

    invoke-direct {v0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaQueueData$a;->a:Lcom/google/android/gms/cast/MediaQueueData;

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iput-object v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    iput-object v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    iget v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    iput v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iput-object v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    iput-object v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    iget v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    iput v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    iget-object v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iput-object v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    iget v2, v1, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    iput v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    iget-wide v1, v1, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    iput-wide v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    return-object v0
.end method

.method public final b(Lorg/json/JSONObject;)V
    .registers 11
    .param p1    # Lorg/json/JSONObject;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaQueueData$a;->a:Lcom/google/android/gms/cast/MediaQueueData;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaQueueData;->f()V

    if-nez p1, :cond_9

    goto/16 :goto_1a2

    :cond_9
    const-string v1, "id"

    invoke-static {p1, v1}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->a:Ljava/lang/String;

    const-string v1, "entity"

    invoke-static {p1, v1}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->b:Ljava/lang/String;

    const-string v1, "queueType"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    sparse-switch v2, :sswitch_data_1a4

    goto :goto_87

    :sswitch_28
    const-string v2, "LIVE_TV"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/16 v1, 0x8

    :goto_32
    iput v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    goto :goto_87

    :sswitch_35
    const-string v2, "VIDEO_PLAYLIST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x7

    goto :goto_32

    :sswitch_3f
    const-string v2, "MOVIE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/16 v1, 0x9

    goto :goto_32

    :sswitch_4a
    const-string v2, "ALBUM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    iput v3, v0, Lcom/google/android/gms/cast/MediaQueueData;->c:I

    goto :goto_87

    :sswitch_55
    const-string v2, "TV_SERIES"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x6

    goto :goto_32

    :sswitch_5f
    const-string v2, "AUDIOBOOK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x3

    goto :goto_32

    :sswitch_69
    const-string v2, "PLAYLIST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x2

    goto :goto_32

    :sswitch_73
    const-string v2, "RADIO_STATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x4

    goto :goto_32

    :sswitch_7d
    const-string v2, "PODCAST_SERIES"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x5

    goto :goto_32

    :cond_87
    :goto_87
    const-string v1, "name"

    invoke-static {p1, v1}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->d:Ljava/lang/String;

    const-string v1, "containerMetadata"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_9d

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_9e

    :cond_9d
    move-object v1, v4

    :goto_9e
    const/4 v2, 0x0

    if-eqz v1, :cond_147

    new-instance v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    invoke-direct {v5}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput v2, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    iput-object v4, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->b:Ljava/lang/String;

    iput-object v4, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->c:Ljava/util/List;

    iput-object v4, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->d:Ljava/util/List;

    const-wide/16 v6, 0x0

    iput-wide v6, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    const-string v4, "containerType"

    const-string v6, ""

    invoke-virtual {v1, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const v7, 0x69a7c1

    if-eq v6, v7, :cond_d4

    const v3, 0x316473d9

    if-eq v6, v3, :cond_c9

    goto :goto_de

    :cond_c9
    const-string v3, "GENERIC_CONTAINER"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_de

    iput v2, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    goto :goto_de

    :cond_d4
    const-string v6, "AUDIOBOOK_CONTAINER"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_de

    iput v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    :cond_de
    :goto_de
    const-string v3, "title"

    invoke-static {v1, v3}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->b:Ljava/lang/String;

    const-string v3, "sections"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_110

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->c:Ljava/util/List;

    const/4 v6, 0x0

    :goto_f6
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_110

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_10d

    new-instance v8, Lcom/google/android/gms/cast/MediaMetadata;

    invoke-direct {v8}, Lcom/google/android/gms/cast/MediaMetadata;-><init>()V

    invoke-virtual {v8, v7}, Lcom/google/android/gms/cast/MediaMetadata;->i(Lorg/json/JSONObject;)V

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10d
    add-int/lit8 v6, v6, 0x1

    goto :goto_f6

    :cond_110
    const-string v3, "containerImages"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_122

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->d:Ljava/util/List;

    invoke-static {v3, v4}, Lp7/b;->b(Lorg/json/JSONArray;Ljava/util/List;)V

    :cond_122
    const-string v3, "containerDuration"

    iget-wide v6, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    invoke-virtual {v1, v3, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    iput-wide v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    new-instance v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    invoke-direct {v1}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iget v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    iput v3, v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->a:I

    iget-object v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->b:Ljava/lang/String;

    iput-object v3, v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->b:Ljava/lang/String;

    iget-object v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->c:Ljava/util/List;

    iput-object v3, v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->c:Ljava/util/List;

    iget-object v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->d:Ljava/util/List;

    iput-object v3, v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->d:Ljava/util/List;

    iget-wide v3, v5, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    iput-wide v3, v1, Lcom/google/android/gms/cast/MediaQueueContainerMetadata;->e:D

    iput-object v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->e:Lcom/google/android/gms/cast/MediaQueueContainerMetadata;

    :cond_147
    const-string v1, "repeatMode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lp7/a;->a(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_159

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->f:I

    :cond_159
    const-string v1, "items"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_17f

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/google/android/gms/cast/MediaQueueData;->g:Ljava/util/ArrayList;

    :goto_168
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_17f

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_17c

    :try_start_174
    new-instance v5, Lcom/google/android/gms/cast/MediaQueueItem;

    invoke-direct {v5, v4}, Lcom/google/android/gms/cast/MediaQueueItem;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_17c
    .catch Lorg/json/JSONException; {:try_start_174 .. :try_end_17c} :catch_17c

    :catch_17c
    :cond_17c
    add-int/lit8 v2, v2, 0x1

    goto :goto_168

    :cond_17f
    const-string v1, "startIndex"

    iget v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->h:I

    const-string v1, "startTime"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a2

    iget-wide v2, v0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    long-to-double v2, v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    const-wide v3, 0x408f400000000000L    # 1000.0

    mul-double v1, v1, v3

    double-to-long v1, v1

    iput-wide v1, v0, Lcom/google/android/gms/cast/MediaQueueData;->i:J

    :cond_1a2
    :goto_1a2
    return-void

    nop

    :sswitch_data_1a4
    .sparse-switch
        -0x6b79e7ce -> :sswitch_7d
        -0x68d6bb50 -> :sswitch_73
        -0x61538e2e -> :sswitch_69
        -0x4ea9f461 -> :sswitch_5f
        -0x40e1912c -> :sswitch_55
        0x3b7864f -> :sswitch_4a
        0x4624710 -> :sswitch_3f
        0x176e3d36 -> :sswitch_35
        0x35c80eb5 -> :sswitch_28
    .end sparse-switch
.end method
