###### Class studio.scillarium.ottnavigator.CastOptionsProvider (studio.scillarium.ottnavigator.CastOptionsProvider)
.class public Lstudio/scillarium/ottnavigator/CastOptionsProvider;
.super Ljava/lang/Object;

# interfaces
.implements Lj7/d;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAdditionalSessionProviders(Landroid/content/Context;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lj7/i;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public getCastOptions(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions;
    .registers 46

    new-instance v0, Lcom/google/android/gms/cast/framework/CastOptions$a;

    invoke-direct {v0}, Lcom/google/android/gms/cast/framework/CastOptions$a;-><init>()V

    const-string v1, "CC1AD845"

    iput-object v1, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->a:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->c:Z

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_dc

    sget-object v4, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->G:Ljava/util/List;

    sget-object v5, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->H:[I

    const-string v1, "smallIconDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v9

    const-string v1, "stopLiveStreamDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v10

    const-string v1, "pauseDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v11

    const-string v1, "playDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v12

    const-string v1, "skipNextDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v13

    const-string v1, "skipPrevDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v14

    const-string v1, "forwardDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v15

    const-string v1, "forward10DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v16

    const-string v1, "forward30DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v17

    const-string v1, "rewindDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v18

    const-string v1, "rewind10DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v19

    const-string v1, "rewind30DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v20

    const-string v1, "disconnectDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v21

    new-instance v3, Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    const-string v1, "notificationImageSizeDimenResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v22

    const-string v1, "castingToDeviceStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v23

    const-string v1, "stopLiveStreamStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v24

    const-string v1, "pauseStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v25

    const-string v1, "playStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v26

    const-string v1, "skipNextStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v27

    const-string v1, "skipPrevStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v28

    const-string v1, "forwardStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v29

    const-string v1, "forward10StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v30

    const-string v1, "forward30StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v31

    const-string v1, "rewindStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v32

    const-string v1, "rewind10StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v33

    const-string v1, "rewind30StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v34

    const-string v1, "disconnectStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v35

    const-wide/16 v6, 0x2710

    const/4 v8, 0x0

    const/16 v36, 0x0

    invoke-direct/range {v3 .. v36}, Lcom/google/android/gms/cast/framework/media/NotificationOptions;-><init>(Ljava/util/List;[IJLjava/lang/String;IIIIIIIIIIIIIIIIIIIIIIIIIIILandroid/os/IBinder;)V

    new-instance v37, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    const/16 v39, 0x0

    const/16 v42, 0x0

    const-string v38, "com.google.android.gms.cast.framework.media.MediaIntentReceiver"

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v43, 0x1

    invoke-direct/range {v37 .. v43}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;Lcom/google/android/gms/cast/framework/media/NotificationOptions;ZZ)V

    move-object/from16 v1, v37

    new-instance v2, Lcom/google/android/gms/internal/cast/l0;

    invoke-direct {v2, v1}, Lcom/google/android/gms/internal/cast/l0;-><init>(Lcom/google/android/gms/cast/framework/media/CastMediaOptions;)V

    iput-object v2, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->f:Lcom/google/android/gms/internal/cast/l0;

    :cond_dc
    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/CastOptions$a;->a()Lcom/google/android/gms/cast/framework/CastOptions;

    move-result-object v0

    return-object v0
.end method
