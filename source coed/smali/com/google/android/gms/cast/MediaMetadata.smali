###### Class com.google.android.gms.cast.MediaMetadata (com.google.android.gms.cast.MediaMetadata)
.class public Lcom/google/android/gms/cast/MediaMetadata;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/MediaMetadata;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:[Ljava/lang/String;

.field public static final e:Li7/i0;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/gms/common/images/WebImage;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Landroid/os/Bundle;

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-string v4, "ISO-8601 date String"

    const-string v5, "Time in milliseconds as long"

    const-string v0, "none"

    const-string v1, "String"

    const-string v2, "int"

    const-string v3, "double"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/cast/MediaMetadata;->d:[Ljava/lang/String;

    new-instance v0, Li7/k0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/MediaMetadata;->CREATOR:Landroid/os/Parcelable$Creator;

    new-instance v0, Li7/i0;

    invoke-direct {v0}, Li7/i0;-><init>()V

    const/4 v1, 0x4

    const-string v2, "com.google.android.gms.cast.metadata.CREATION_DATE"

    const-string v3, "creationDateTime"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.RELEASE_DATE"

    const-string v3, "releaseDate"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.BROADCAST_DATE"

    const-string v3, "originalAirdate"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    const-string v2, "com.google.android.gms.cast.metadata.TITLE"

    const-string v3, "title"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.SUBTITLE"

    const-string v3, "subtitle"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.ARTIST"

    const-string v3, "artist"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.ALBUM_ARTIST"

    const-string v3, "albumArtist"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.ALBUM_TITLE"

    const-string v3, "albumName"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.COMPOSER"

    const-string v3, "composer"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    const-string v3, "com.google.android.gms.cast.metadata.DISC_NUMBER"

    const-string v4, "discNumber"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.TRACK_NUMBER"

    const-string v4, "trackNumber"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.SEASON_NUMBER"

    const-string v4, "season"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.EPISODE_NUMBER"

    const-string v4, "episode"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.SERIES_TITLE"

    const-string v4, "seriesTitle"

    invoke-virtual {v0, v1, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.STUDIO"

    const-string v4, "studio"

    invoke-virtual {v0, v1, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.WIDTH"

    const-string v4, "width"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.HEIGHT"

    const-string v4, "height"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.LOCATION_NAME"

    const-string v4, "location"

    invoke-virtual {v0, v1, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x3

    const-string v4, "com.google.android.gms.cast.metadata.LOCATION_LATITUDE"

    const-string v5, "latitude"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE"

    const-string v5, "longitude"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x5

    const-string v4, "com.google.android.gms.cast.metadata.SECTION_DURATION"

    const-string v5, "sectionDuration"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA"

    const-string v5, "sectionStartTimeInMedia"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME"

    const-string v5, "sectionStartAbsoluteTime"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v4, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER"

    const-string v5, "sectionStartTimeInContainer"

    invoke-virtual {v0, v3, v4, v5}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID"

    const-string v4, "queueItemId"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.BOOK_TITLE"

    const-string v4, "bookTitle"

    invoke-virtual {v0, v1, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.CHAPTER_NUMBER"

    const-string v4, "chapterNumber"

    invoke-virtual {v0, v2, v3, v4}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.google.android.gms.cast.metadata.CHAPTER_TITLE"

    const-string v3, "chapterTitle"

    invoke-virtual {v0, v1, v2, v3}, Li7/i0;->a(ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/cast/MediaMetadata;->e:Li7/i0;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/google/android/gms/cast/MediaMetadata;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    invoke-direct {p0, v0, v1, p1}, Lcom/google/android/gms/cast/MediaMetadata;-><init>(Ljava/util/ArrayList;Landroid/os/Bundle;I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Landroid/os/Bundle;I)V
    .registers 4

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    iput-object p2, p0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    iput p3, p0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    return-void
.end method

.method public static g(ILjava/lang/String;)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_44

    sget-object v0, Lcom/google/android/gms/cast/MediaMetadata;->e:Li7/i0;

    iget-object v0, v0, Li7/i0;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    if-eq v0, p0, :cond_43

    if-nez v0, :cond_1d

    goto :goto_43

    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    sget-object v1, Lcom/google/android/gms/cast/MediaMetadata;->d:[Ljava/lang/String;

    aget-object p0, v1, p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x15

    add-int/2addr v1, v2

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Value for "

    const-string v2, " must be a "

    invoke-static {v3, v1, p1, v2, p0}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_43
    :goto_43
    return-void

    :cond_44
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null and empty keys are not allowed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static j(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .registers 8

    invoke-virtual {p0}, Landroid/os/BaseBundle;->size()I

    move-result v0

    invoke-virtual {p1}, Landroid/os/BaseBundle;->size()I

    move-result v1

    if-eq v0, v1, :cond_b

    goto :goto_4c

    :cond_b
    invoke-virtual {p0}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v2, Landroid/os/Bundle;

    if-eqz v4, :cond_3b

    instance-of v4, v3, Landroid/os/Bundle;

    if-eqz v4, :cond_3b

    move-object v4, v2

    check-cast v4, Landroid/os/Bundle;

    move-object v5, v3

    check-cast v5, Landroid/os/Bundle;

    invoke-static {v4, v5}, Lcom/google/android/gms/cast/MediaMetadata;->j(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v4

    if-eqz v4, :cond_4c

    :cond_3b
    if-nez v2, :cond_46

    if-nez v3, :cond_4c

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_4c

    :cond_46
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    :cond_4c
    :goto_4c
    const/4 p0, 0x0

    return p0

    :cond_4e
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_1e

    :cond_3
    instance-of v0, p1, Lcom/google/android/gms/cast/MediaMetadata;

    if-nez v0, :cond_8

    goto :goto_20

    :cond_8
    check-cast p1, Lcom/google/android/gms/cast/MediaMetadata;

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    iget-object v1, p1, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    invoke-static {v0, v1}, Lcom/google/android/gms/cast/MediaMetadata;->j(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    iget-object p1, p1, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    :goto_1e
    const/4 p1, 0x1

    return p1

    :cond_20
    :goto_20
    const/4 p1, 0x0

    return p1
.end method

.method public final f(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const/4 v0, 0x1

    invoke-static {v0, p1}, Lcom/google/android/gms/cast/MediaMetadata;->g(ILjava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    invoke-virtual {v0, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final h()Lorg/json/JSONObject;
    .registers 20
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_7
    const-string v2, "metadataType"

    iget v3, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_e} :catch_e

    :catch_e
    sget-object v2, Lp7/b;->a:Lo7/b;

    iget-object v2, v0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/common/images/WebImage;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_32
    const-string v6, "url"

    iget-object v7, v4, Lcom/google/android/gms/common/images/WebImage;->b:Landroid/net/Uri;

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "width"

    iget v7, v4, Lcom/google/android/gms/common/images/WebImage;->c:I

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v6, "height"

    iget v4, v4, Lcom/google/android/gms/common/images/WebImage;->d:I

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_4b
    .catch Lorg/json/JSONException; {:try_start_32 .. :try_end_4b} :catch_4b

    :catch_4b
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1e

    :cond_4f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-eqz v2, :cond_5c

    :try_start_55
    const-string v2, "images"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5a
    .catch Lorg/json/JSONException; {:try_start_55 .. :try_end_5a} :catch_5b

    goto :goto_5c

    :catch_5b
    nop

    :cond_5c
    :goto_5c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget v3, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    const-string v4, "com.google.android.gms.cast.metadata.RELEASE_DATE"

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const-string v9, "com.google.android.gms.cast.metadata.SUBTITLE"

    const/4 v10, 0x1

    const-string v11, "com.google.android.gms.cast.metadata.TITLE"

    if-eqz v3, :cond_d3

    if-eq v3, v10, :cond_c9

    if-eq v3, v8, :cond_b9

    if-eq v3, v7, :cond_a1

    if-eq v3, v6, :cond_89

    if-eq v3, v5, :cond_7b

    goto :goto_dc

    :cond_7b
    const-string v3, "com.google.android.gms.cast.metadata.CHAPTER_NUMBER"

    const-string v4, "com.google.android.gms.cast.metadata.BOOK_TITLE"

    const-string v12, "com.google.android.gms.cast.metadata.CHAPTER_TITLE"

    filled-new-array {v12, v3, v11, v4, v9}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_89
    const-string v17, "com.google.android.gms.cast.metadata.HEIGHT"

    const-string v18, "com.google.android.gms.cast.metadata.CREATION_DATE"

    const-string v11, "com.google.android.gms.cast.metadata.TITLE"

    const-string v12, "com.google.android.gms.cast.metadata.ARTIST"

    const-string v13, "com.google.android.gms.cast.metadata.LOCATION_NAME"

    const-string v14, "com.google.android.gms.cast.metadata.LOCATION_LATITUDE"

    const-string v15, "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE"

    const-string v16, "com.google.android.gms.cast.metadata.WIDTH"

    filled-new-array/range {v11 .. v18}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_a1
    const-string v17, "com.google.android.gms.cast.metadata.DISC_NUMBER"

    const-string v18, "com.google.android.gms.cast.metadata.RELEASE_DATE"

    const-string v11, "com.google.android.gms.cast.metadata.TITLE"

    const-string v12, "com.google.android.gms.cast.metadata.ARTIST"

    const-string v13, "com.google.android.gms.cast.metadata.ALBUM_TITLE"

    const-string v14, "com.google.android.gms.cast.metadata.ALBUM_ARTIST"

    const-string v15, "com.google.android.gms.cast.metadata.COMPOSER"

    const-string v16, "com.google.android.gms.cast.metadata.TRACK_NUMBER"

    filled-new-array/range {v11 .. v18}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_b9
    const-string v3, "com.google.android.gms.cast.metadata.EPISODE_NUMBER"

    const-string v4, "com.google.android.gms.cast.metadata.BROADCAST_DATE"

    const-string v9, "com.google.android.gms.cast.metadata.SERIES_TITLE"

    const-string v12, "com.google.android.gms.cast.metadata.SEASON_NUMBER"

    filled-new-array {v11, v9, v12, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_c9
    const-string v3, "com.google.android.gms.cast.metadata.STUDIO"

    filled-new-array {v11, v3, v9, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_dc

    :cond_d3
    const-string v3, "com.google.android.gms.cast.metadata.ARTIST"

    filled-new-array {v11, v3, v9, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :goto_dc
    const-string v3, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER"

    const-string v4, "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID"

    const-string v9, "com.google.android.gms.cast.metadata.SECTION_DURATION"

    const-string v11, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA"

    const-string v12, "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME"

    filled-new-array {v9, v11, v12, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :try_start_ed
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3
    :try_end_f1
    .catch Lorg/json/JSONException; {:try_start_ed .. :try_end_f1} :catch_18f

    const/4 v4, 0x0

    const/4 v9, 0x0

    :cond_f3
    :goto_f3
    iget-object v11, v0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    if-ge v9, v3, :cond_157

    :try_start_f7
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v9, v9, 0x1

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_f3

    invoke-virtual {v11, v12}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_f3

    sget-object v13, Lcom/google/android/gms/cast/MediaMetadata;->e:Li7/i0;

    iget-object v14, v13, Li7/i0;->a:Ljava/util/HashMap;

    invoke-virtual {v14, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_f3

    iget-object v13, v13, Li7/i0;->c:Ljava/util/HashMap;

    invoke-virtual {v13, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    if-eqz v13, :cond_122

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_123

    :cond_122
    const/4 v13, 0x0

    :goto_123
    if-eq v13, v10, :cond_14f

    if-eq v13, v8, :cond_147

    if-eq v13, v7, :cond_13f

    if-eq v13, v6, :cond_14f

    if-eq v13, v5, :cond_12e

    goto :goto_f3

    :cond_12e
    invoke-virtual {v11, v12}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    sget-object v13, Lo7/a;->a:Ljava/util/regex/Pattern;

    long-to-double v11, v11

    const-wide v15, 0x408f400000000000L    # 1000.0

    div-double/2addr v11, v15

    invoke-virtual {v1, v14, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_f3

    :cond_13f
    invoke-virtual {v11, v12}, Landroid/os/BaseBundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v11

    invoke-virtual {v1, v14, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_f3

    :cond_147
    invoke-virtual {v11, v12}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v1, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_f3

    :cond_14f
    invoke-virtual {v11, v12}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_f3

    :cond_157
    invoke-virtual {v11}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15f
    :goto_15f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_18f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "com.google."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_15f

    invoke-virtual {v11, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_17f

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_15f

    :cond_17f
    instance-of v5, v4, Ljava/lang/Integer;

    if-eqz v5, :cond_187

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_15f

    :cond_187
    instance-of v5, v4, Ljava/lang/Double;

    if-eqz v5, :cond_15f

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_18e
    .catch Lorg/json/JSONException; {:try_start_f7 .. :try_end_18e} :catch_18f

    goto :goto_15f

    :catch_18f
    :cond_18f
    return-object v1
.end method

.method public final hashCode()I
    .registers 5

    const/16 v0, 0x11

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    mul-int/lit8 v0, v0, 0x1f

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto :goto_28

    :cond_27
    const/4 v3, 0x0

    :goto_28
    add-int/2addr v0, v3

    goto :goto_e

    :cond_2a
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final i(Lorg/json/JSONObject;)V
    .registers 23
    .param p1    # Lorg/json/JSONObject;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "metadataType"

    iget-object v3, v0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    invoke-virtual {v3}, Landroid/os/Bundle;->clear()V

    iget-object v4, v0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    const/4 v5, 0x0

    iput v5, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    :try_start_13
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I
    :try_end_19
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_19} :catch_1a

    goto :goto_1b

    :catch_1a
    nop

    :goto_1b
    const-string v6, "images"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_26

    invoke-static {v6, v4}, Lp7/b;->b(Lorg/json/JSONArray;Ljava/util/List;)V

    :cond_26
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget v6, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    const-string v7, "com.google.android.gms.cast.metadata.RELEASE_DATE"

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x1

    const-string v13, "com.google.android.gms.cast.metadata.SUBTITLE"

    const-string v14, "com.google.android.gms.cast.metadata.TITLE"

    if-eqz v6, :cond_9d

    if-eq v6, v12, :cond_93

    if-eq v6, v11, :cond_83

    if-eq v6, v10, :cond_6b

    if-eq v6, v9, :cond_53

    if-eq v6, v8, :cond_45

    goto :goto_a6

    :cond_45
    const-string v6, "com.google.android.gms.cast.metadata.CHAPTER_NUMBER"

    const-string v7, "com.google.android.gms.cast.metadata.BOOK_TITLE"

    const-string v15, "com.google.android.gms.cast.metadata.CHAPTER_TITLE"

    filled-new-array {v15, v6, v14, v7, v13}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_a6

    :cond_53
    const-string v19, "com.google.android.gms.cast.metadata.HEIGHT"

    const-string v20, "com.google.android.gms.cast.metadata.CREATION_DATE"

    const-string v13, "com.google.android.gms.cast.metadata.TITLE"

    const-string v14, "com.google.android.gms.cast.metadata.ARTIST"

    const-string v15, "com.google.android.gms.cast.metadata.LOCATION_NAME"

    const-string v16, "com.google.android.gms.cast.metadata.LOCATION_LATITUDE"

    const-string v17, "com.google.android.gms.cast.metadata.LOCATION_LONGITUDE"

    const-string v18, "com.google.android.gms.cast.metadata.WIDTH"

    filled-new-array/range {v13 .. v20}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_a6

    :cond_6b
    const-string v19, "com.google.android.gms.cast.metadata.DISC_NUMBER"

    const-string v20, "com.google.android.gms.cast.metadata.RELEASE_DATE"

    const-string v13, "com.google.android.gms.cast.metadata.TITLE"

    const-string v14, "com.google.android.gms.cast.metadata.ALBUM_TITLE"

    const-string v15, "com.google.android.gms.cast.metadata.ARTIST"

    const-string v16, "com.google.android.gms.cast.metadata.ALBUM_ARTIST"

    const-string v17, "com.google.android.gms.cast.metadata.COMPOSER"

    const-string v18, "com.google.android.gms.cast.metadata.TRACK_NUMBER"

    filled-new-array/range {v13 .. v20}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_a6

    :cond_83
    const-string v6, "com.google.android.gms.cast.metadata.EPISODE_NUMBER"

    const-string v7, "com.google.android.gms.cast.metadata.BROADCAST_DATE"

    const-string v13, "com.google.android.gms.cast.metadata.SERIES_TITLE"

    const-string v15, "com.google.android.gms.cast.metadata.SEASON_NUMBER"

    filled-new-array {v14, v13, v15, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_a6

    :cond_93
    const-string v6, "com.google.android.gms.cast.metadata.STUDIO"

    filled-new-array {v14, v6, v13, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_a6

    :cond_9d
    const-string v6, "com.google.android.gms.cast.metadata.ARTIST"

    filled-new-array {v14, v6, v13, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :goto_a6
    const-string v6, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_CONTAINER"

    const-string v7, "com.google.android.gms.cast.metadata.QUEUE_ITEM_ID"

    const-string v13, "com.google.android.gms.cast.metadata.SECTION_DURATION"

    const-string v14, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA"

    const-string v15, "com.google.android.gms.cast.metadata.SECTION_START_ABSOLUTE_TIME"

    filled-new-array {v13, v14, v15, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    :try_start_bc
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :cond_c0
    :goto_c0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_187

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_c0

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_c0

    sget-object v13, Lcom/google/android/gms/cast/MediaMetadata;->e:Li7/i0;

    iget-object v14, v13, Li7/i0;->b:Ljava/util/HashMap;

    invoke-virtual {v14, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_15b

    invoke-virtual {v6, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v15
    :try_end_e4
    .catch Lorg/json/JSONException; {:try_start_bc .. :try_end_e4} :catch_187

    if-eqz v15, :cond_c0

    :try_start_e6
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    if-eqz v15, :cond_c0

    iget-object v13, v13, Li7/i0;->c:Ljava/util/HashMap;

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    if-eqz v13, :cond_fb

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_fc

    :cond_fb
    const/4 v13, 0x0

    :goto_fc
    if-eq v13, v12, :cond_14f

    if-eq v13, v11, :cond_13f

    if-eq v13, v10, :cond_12f

    if-eq v13, v9, :cond_11d

    if-eq v13, v8, :cond_107

    goto :goto_c0

    :cond_107
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v15

    sget-object v7, Lo7/a;->a:Ljava/util/regex/Pattern;
    :try_end_10d
    .catch Lorg/json/JSONException; {:try_start_e6 .. :try_end_10d} :catch_11a

    const-wide/16 v17, 0x3e8

    move-object/from16 v19, v6

    mul-long v5, v15, v17

    :try_start_113
    invoke-virtual {v3, v14, v5, v6}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    :catch_116
    :cond_116
    :goto_116
    move-object/from16 v6, v19

    const/4 v5, 0x0

    goto :goto_c0

    :catch_11a
    move-object/from16 v19, v6

    goto :goto_116

    :cond_11d
    move-object/from16 v19, v6

    instance-of v5, v15, Ljava/lang/String;

    if-eqz v5, :cond_116

    check-cast v15, Ljava/lang/String;

    invoke-static {v15}, Lp7/b;->a(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v5

    if-eqz v5, :cond_116

    invoke-virtual {v3, v14, v15}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_116

    :cond_12f
    move-object/from16 v19, v6

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_116

    invoke-virtual {v3, v14, v5, v6}, Landroid/os/BaseBundle;->putDouble(Ljava/lang/String;D)V

    goto :goto_116

    :cond_13f
    move-object/from16 v19, v6

    instance-of v5, v15, Ljava/lang/Integer;

    if-eqz v5, :cond_116

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v14, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_116

    :cond_14f
    move-object/from16 v19, v6

    instance-of v5, v15, Ljava/lang/String;

    if-eqz v5, :cond_116

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v3, v14, v15}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15a
    .catch Lorg/json/JSONException; {:try_start_113 .. :try_end_15a} :catch_116

    goto :goto_116

    :cond_15b
    move-object/from16 v19, v6

    :try_start_15d
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_16b

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v7, v5}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_116

    :cond_16b
    instance-of v6, v5, Ljava/lang/Integer;

    if-eqz v6, :cond_179

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v3, v7, v5}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_116

    :cond_179
    instance-of v6, v5, Ljava/lang/Double;

    if-eqz v6, :cond_116

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    invoke-virtual {v3, v7, v5, v6}, Landroid/os/BaseBundle;->putDouble(Ljava/lang/String;D)V
    :try_end_186
    .catch Lorg/json/JSONException; {:try_start_15d .. :try_end_186} :catch_187

    goto :goto_116

    :catch_187
    :cond_187
    return-void
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    invoke-static {p1, v0, v1}, La1/h;->z(Landroid/os/Parcel;ILjava/util/List;)V

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    invoke-static {p1, v0, v1}, La1/h;->r(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    iget v0, p0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    const/4 v1, 0x4

    invoke-static {p1, v1, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, p2}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method
