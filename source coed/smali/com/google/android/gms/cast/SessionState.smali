###### Class com.google.android.gms.cast.SessionState (com.google.android.gms.cast.SessionState)
.class public Lcom/google/android/gms/cast/SessionState;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/SessionState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Lcom/google/android/gms/cast/MediaLoadRequestData;

.field public b:Ljava/lang/String;

.field public final c:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/r0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/SessionState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/cast/MediaLoadRequestData;Lorg/json/JSONObject;)V
    .registers 3

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/cast/SessionState;->a:Lcom/google/android/gms/cast/MediaLoadRequestData;

    iput-object p2, p0, Lcom/google/android/gms/cast/SessionState;->c:Lorg/json/JSONObject;

    return-void
.end method

.method public static f(Lorg/json/JSONObject;)Lcom/google/android/gms/cast/SessionState;
    .registers 39
    .param p0    # Lorg/json/JSONObject;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "loadRequestData"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "customData"

    const/4 v3, 0x0

    if-eqz v1, :cond_23f

    sget-object v4, Lcom/google/android/gms/cast/MediaLoadRequestData;->CREATOR:Landroid/os/Parcelable$Creator;

    const-string v4, "currentTime"

    const-string v5, "autoplay"

    const-string v6, "queueData"

    const-string v7, "media"

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-wide/16 v9, 0x0

    const-wide/16 v11, -0x1

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    :try_start_1f
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_4b

    new-instance v15, Lcom/google/android/gms/cast/MediaInfo;

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-direct {v15, v7}, Lcom/google/android/gms/cast/MediaInfo;-><init>(Lorg/json/JSONObject;)V
    :try_end_2e
    .catch Lorg/json/JSONException; {:try_start_1f .. :try_end_2e} :catch_31

    move-object/from16 v17, v15

    goto :goto_4d

    :catch_31
    move-object/from16 v23, v3

    move-object/from16 v24, v23

    move-object/from16 v30, v24

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-object/from16 v25, v8

    move-wide/from16 v36, v9

    move-wide/from16 v26, v11

    move-wide/from16 v28, v13

    goto/16 :goto_238

    :cond_4b
    move-object/from16 v17, v3

    :goto_4d
    :try_start_4d
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_80

    new-instance v7, Lcom/google/android/gms/cast/MediaQueueData$a;

    invoke-direct {v7}, Lcom/google/android/gms/cast/MediaQueueData$a;-><init>()V

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v7, v6}, Lcom/google/android/gms/cast/MediaQueueData$a;->b(Lorg/json/JSONObject;)V

    invoke-virtual {v7}, Lcom/google/android/gms/cast/MediaQueueData$a;->a()Lcom/google/android/gms/cast/MediaQueueData;

    move-result-object v6
    :try_end_63
    .catch Lorg/json/JSONException; {:try_start_4d .. :try_end_63} :catch_66

    move-object/from16 v18, v6

    goto :goto_82

    :catch_66
    move-object/from16 v24, v3

    move-object/from16 v30, v24

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-object/from16 v25, v8

    move-wide/from16 v36, v9

    move-wide/from16 v26, v11

    move-wide/from16 v28, v13

    :goto_7c
    move-object/from16 v23, v17

    goto/16 :goto_238

    :cond_80
    move-object/from16 v18, v3

    :goto_82
    :try_start_82
    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_ad

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5
    :try_end_90
    .catch Lorg/json/JSONException; {:try_start_82 .. :try_end_90} :catch_93

    move-object/from16 v19, v5

    goto :goto_af

    :catch_93
    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-object/from16 v25, v8

    move-wide/from16 v36, v9

    move-wide/from16 v26, v11

    move-wide/from16 v28, v13

    :goto_a7
    move-object/from16 v23, v17

    move-object/from16 v24, v18

    goto/16 :goto_238

    :cond_ad
    move-object/from16 v19, v3

    :goto_af
    :try_start_af
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c3

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v4

    sget-object v6, Lo7/a;->a:Ljava/util/regex/Pattern;
    :try_end_bb
    .catch Lorg/json/JSONException; {:try_start_af .. :try_end_bb} :catch_c6

    const-wide v6, 0x408f400000000000L    # 1000.0

    mul-double v4, v4, v6

    double-to-long v11, v4

    :cond_c3
    move-wide/from16 v20, v11

    goto :goto_e0

    :catch_c6
    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-wide/from16 v36, v9

    move-wide/from16 v26, v11

    move-wide/from16 v28, v13

    :goto_d8
    move-object/from16 v23, v17

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    goto/16 :goto_238

    :goto_e0
    :try_start_e0
    const-string v4, "playbackRate"

    invoke-virtual {v1, v4, v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Double;->compare(DD)I

    move-result v6

    if-gtz v6, :cond_218

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Double;->compare(DD)I

    move-result v6
    :try_end_f4
    .catch Lorg/json/JSONException; {:try_start_e0 .. :try_end_f4} :catch_220

    if-ltz v6, :cond_218

    :try_start_f6
    const-string v6, "credentials"

    invoke-static {v1, v6}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26
    :try_end_fc
    .catch Lorg/json/JSONException; {:try_start_f6 .. :try_end_fc} :catch_203

    :try_start_fc
    const-string v6, "credentialsType"

    invoke-static {v1, v6}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27
    :try_end_102
    .catch Lorg/json/JSONException; {:try_start_fc .. :try_end_102} :catch_1ec

    :try_start_102
    const-string v6, "atvCredentials"

    invoke-static {v1, v6}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28
    :try_end_108
    .catch Lorg/json/JSONException; {:try_start_102 .. :try_end_108} :catch_1d2

    :try_start_108
    const-string v6, "atvCredentialsType"

    invoke-static {v1, v6}, Lo7/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29
    :try_end_10e
    .catch Lorg/json/JSONException; {:try_start_108 .. :try_end_10e} :catch_1bd

    :try_start_10e
    const-string v6, "requestId"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v30
    :try_end_114
    .catch Lorg/json/JSONException; {:try_start_10e .. :try_end_114} :catch_1a8

    :try_start_114
    const-string v6, "activeTrackIds"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6
    :try_end_11a
    .catch Lorg/json/JSONException; {:try_start_114 .. :try_end_11a} :catch_18e

    if-eqz v6, :cond_14f

    :try_start_11c
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    new-array v7, v7, [J

    const/4 v8, 0x0

    :goto_123
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_14c

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v9

    aput-wide v9, v7, v8
    :try_end_12f
    .catch Lorg/json/JSONException; {:try_start_11c .. :try_end_12f} :catch_132

    add-int/lit8 v8, v8, 0x1

    goto :goto_123

    :catch_132
    move-object/from16 v23, v17

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    move-object/from16 v35, v29

    move-wide/from16 v36, v30

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-wide/from16 v28, v4

    :goto_148
    move-wide/from16 v26, v20

    goto/16 :goto_238

    :cond_14c
    move-object/from16 v24, v7

    goto :goto_151

    :cond_14f
    move-object/from16 v24, v3

    :goto_151
    :try_start_151
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v25
    :try_end_155
    .catch Lorg/json/JSONException; {:try_start_151 .. :try_end_155} :catch_176

    :try_start_155
    new-instance v16, Lcom/google/android/gms/cast/MediaLoadRequestData;
    :try_end_157
    .catch Lorg/json/JSONException; {:try_start_155 .. :try_end_157} :catch_160

    move-wide/from16 v22, v4

    :try_start_159
    invoke-direct/range {v16 .. v31}, Lcom/google/android/gms/cast/MediaLoadRequestData;-><init>(Lcom/google/android/gms/cast/MediaInfo;Lcom/google/android/gms/cast/MediaQueueData;Ljava/lang/Boolean;JD[JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_15c
    .catch Lorg/json/JSONException; {:try_start_159 .. :try_end_15c} :catch_162

    move-object/from16 v3, v16

    goto/16 :goto_23f

    :catch_160
    move-wide/from16 v22, v4

    :catch_162
    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    move-object/from16 v35, v29

    move-wide/from16 v36, v30

    move-wide/from16 v26, v20

    move-wide/from16 v28, v22

    move-object/from16 v30, v24

    move-object/from16 v31, v25

    goto/16 :goto_d8

    :catch_176
    move-wide/from16 v22, v4

    move-object/from16 v25, v19

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    move-object/from16 v35, v29

    move-wide/from16 v36, v30

    move-object/from16 v31, v3

    move-wide/from16 v26, v20

    move-wide/from16 v28, v22

    move-object/from16 v30, v24

    goto/16 :goto_a7

    :catch_18e
    move-wide/from16 v22, v4

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    move-object/from16 v35, v29

    move-wide/from16 v36, v30

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    :goto_1a2
    move-wide/from16 v26, v20

    move-wide/from16 v28, v22

    goto/16 :goto_7c

    :catch_1a8
    move-wide/from16 v22, v4

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-wide/from16 v36, v9

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    move-object/from16 v35, v29

    goto :goto_1a2

    :catch_1bd
    move-wide/from16 v22, v4

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v35, v31

    move-wide/from16 v36, v9

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    move-object/from16 v34, v28

    goto :goto_1a2

    :catch_1d2
    move-wide/from16 v22, v4

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v34, v31

    move-object/from16 v35, v34

    move-wide/from16 v36, v9

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-wide/from16 v28, v22

    move-object/from16 v32, v26

    move-object/from16 v33, v27

    :goto_1e8
    move-object/from16 v23, v17

    goto/16 :goto_148

    :catch_1ec
    move-wide/from16 v22, v4

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v33, v31

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-wide/from16 v36, v9

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    move-wide/from16 v28, v22

    move-object/from16 v32, v26

    goto :goto_1e8

    :catch_203
    move-wide/from16 v22, v4

    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-wide/from16 v36, v9

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    goto :goto_1a2

    :cond_218
    :try_start_218
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v4, "playbackRate must be between PLAYBACK_RATE_MIN and PLAYBACK_RATE_MAX"

    invoke-direct {v1, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_220
    .catch Lorg/json/JSONException; {:try_start_218 .. :try_end_220} :catch_220

    :catch_220
    move-object/from16 v30, v3

    move-object/from16 v31, v30

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-wide/from16 v36, v9

    move-wide/from16 v28, v13

    move-object/from16 v23, v17

    move-object/from16 v24, v18

    move-object/from16 v25, v19

    goto/16 :goto_148

    :goto_238
    new-instance v22, Lcom/google/android/gms/cast/MediaLoadRequestData;

    invoke-direct/range {v22 .. v37}, Lcom/google/android/gms/cast/MediaLoadRequestData;-><init>(Lcom/google/android/gms/cast/MediaInfo;Lcom/google/android/gms/cast/MediaQueueData;Ljava/lang/Boolean;JD[JLorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    move-object/from16 v3, v22

    :cond_23f
    :goto_23f
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/cast/SessionState;

    invoke-direct {v1, v3, v0}, Lcom/google/android/gms/cast/SessionState;-><init>(Lcom/google/android/gms/cast/MediaLoadRequestData;Lorg/json/JSONObject;)V

    return-object v1
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lcom/google/android/gms/cast/SessionState;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    check-cast p1, Lcom/google/android/gms/cast/SessionState;

    iget-object v0, p0, Lcom/google/android/gms/cast/SessionState;->c:Lorg/json/JSONObject;

    iget-object v2, p1, Lcom/google/android/gms/cast/SessionState;->c:Lorg/json/JSONObject;

    invoke-static {v0, v2}, Lx7/b;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    :cond_17
    iget-object v0, p0, Lcom/google/android/gms/cast/SessionState;->a:Lcom/google/android/gms/cast/MediaLoadRequestData;

    iget-object p1, p1, Lcom/google/android/gms/cast/SessionState;->a:Lcom/google/android/gms/cast/MediaLoadRequestData;

    invoke-static {v0, p1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/cast/SessionState;->c:Lorg/json/JSONObject;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/google/android/gms/cast/SessionState;->a:Lcom/google/android/gms/cast/MediaLoadRequestData;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    iget-object v0, p0, Lcom/google/android/gms/cast/SessionState;->c:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a
    iput-object v0, p0, Lcom/google/android/gms/cast/SessionState;->b:Ljava/lang/String;

    const/16 v0, 0x4f45

    invoke-static {p1, v0}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, Lcom/google/android/gms/cast/SessionState;->a:Lcom/google/android/gms/cast/MediaLoadRequestData;

    invoke-static {p1, v1, v2, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 p2, 0x3

    iget-object v1, p0, Lcom/google/android/gms/cast/SessionState;->b:Ljava/lang/String;

    invoke-static {p1, p2, v1}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    invoke-static {p1, v0}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method
