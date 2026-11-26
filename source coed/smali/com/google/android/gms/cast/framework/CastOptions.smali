###### Class com.google.android.gms.cast.framework.CastOptions (com.google.android.gms.cast.framework.CastOptions)
.class public Lcom/google/android/gms/cast/framework/CastOptions;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/framework/CastOptions;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/ArrayList;

.field public final c:Z

.field public final d:Lcom/google/android/gms/cast/LaunchOptions;

.field public final e:Z

.field public final f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

.field public final g:Z

.field public final h:D

.field public final i:Z

.field public final j:Z

.field public final k:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lj7/c0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/framework/CastOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/ArrayList;ZLcom/google/android/gms/cast/LaunchOptions;ZLcom/google/android/gms/cast/framework/media/CastMediaOptions;ZDZZZ)V
    .registers 15

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    const/4 v0, 0x1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-ne v0, v1, :cond_c

    const-string p1, ""

    :cond_c
    iput-object p1, p0, Lcom/google/android/gms/cast/framework/CastOptions;->a:Ljava/lang/String;

    if-nez p2, :cond_12

    const/4 p1, 0x0

    goto :goto_16

    :cond_12
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    :goto_16
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/CastOptions;->b:Ljava/util/ArrayList;

    if-lez p1, :cond_22

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_22
    iput-boolean p3, p0, Lcom/google/android/gms/cast/framework/CastOptions;->c:Z

    if-nez p4, :cond_2b

    new-instance p4, Lcom/google/android/gms/cast/LaunchOptions;

    invoke-direct {p4}, Lcom/google/android/gms/cast/LaunchOptions;-><init>()V

    :cond_2b
    iput-object p4, p0, Lcom/google/android/gms/cast/framework/CastOptions;->d:Lcom/google/android/gms/cast/LaunchOptions;

    iput-boolean p5, p0, Lcom/google/android/gms/cast/framework/CastOptions;->e:Z

    iput-object p6, p0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    iput-boolean p7, p0, Lcom/google/android/gms/cast/framework/CastOptions;->g:Z

    iput-wide p8, p0, Lcom/google/android/gms/cast/framework/CastOptions;->h:D

    iput-boolean p10, p0, Lcom/google/android/gms/cast/framework/CastOptions;->i:Z

    iput-boolean p11, p0, Lcom/google/android/gms/cast/framework/CastOptions;->j:Z

    iput-boolean p12, p0, Lcom/google/android/gms/cast/framework/CastOptions;->k:Z

    return-void
.end method


# virtual methods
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

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->a:Ljava/lang/String;

    invoke-static {p1, v1, v2}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/CastOptions;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x3

    invoke-static {p1, v2, v1}, La1/h;->x(Landroid/os/Parcel;ILjava/util/List;)V

    const/4 v1, 0x4

    invoke-static {p1, v1, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean v2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->c:Z

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/CastOptions;->d:Lcom/google/android/gms/cast/LaunchOptions;

    invoke-static {p1, v2, v3, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/4 v2, 0x6

    invoke-static {p1, v2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean v2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->e:Z

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x7

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-static {p1, v2, v3, p2}, La1/h;->v(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    const/16 p2, 0x8

    invoke-static {p1, p2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean v2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->g:Z

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v2, 0x9

    invoke-static {p1, v2, p2}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-wide v2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->h:D

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeDouble(D)V

    const/16 p2, 0xa

    invoke-static {p1, p2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->i:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p2, 0xb

    invoke-static {p1, p2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->j:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p2, 0xc

    invoke-static {p1, p2, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-boolean p2, p0, Lcom/google/android/gms/cast/framework/CastOptions;->k:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v0}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method

###### Class com.google.android.gms.cast.framework.CastOptions.a (com.google.android.gms.cast.framework.CastOptions$a)
.class public final Lcom/google/android/gms/cast/framework/CastOptions$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public final b:Ljava/util/ArrayList;

.field public c:Z

.field public final d:Lcom/google/android/gms/cast/LaunchOptions;

.field public e:Z

.field public f:Lcom/google/android/gms/internal/cast/l0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/l0;"
        }
    .end annotation
.end field

.field public g:Z

.field public final h:D


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->b:Ljava/util/ArrayList;

    new-instance v0, Lcom/google/android/gms/cast/LaunchOptions;

    invoke-direct {v0}, Lcom/google/android/gms/cast/LaunchOptions;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->d:Lcom/google/android/gms/cast/LaunchOptions;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->e:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->f:Lcom/google/android/gms/internal/cast/l0;

    iput-boolean v0, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->g:Z

    const-wide v0, 0x3fa99999a0000000L    # 0.05000000074505806

    iput-wide v0, p0, Lcom/google/android/gms/cast/framework/CastOptions$a;->h:D

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/gms/cast/framework/CastOptions;
    .registers 37
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->f:Lcom/google/android/gms/internal/cast/l0;

    if-eqz v1, :cond_b

    iget-object v1, v1, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    move-object v7, v1

    goto/16 :goto_ce

    :cond_b
    sget-object v3, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->G:Ljava/util/List;

    sget-object v4, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->H:[I

    const-string v1, "smallIconDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v8

    const-string v1, "stopLiveStreamDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v9

    const-string v1, "pauseDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v10

    const-string v1, "playDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v11

    const-string v1, "skipNextDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v12

    const-string v1, "skipPrevDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v13

    const-string v1, "forwardDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v14

    const-string v1, "forward10DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v15

    const-string v1, "forward30DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v16

    const-string v1, "rewindDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v17

    const-string v1, "rewind10DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v18

    const-string v1, "rewind30DrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v19

    const-string v1, "disconnectDrawableResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v20

    new-instance v2, Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    const-string v1, "notificationImageSizeDimenResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v21

    const-string v1, "castingToDeviceStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v22

    const-string v1, "stopLiveStreamStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v23

    const-string v1, "pauseStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v24

    const-string v1, "playStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v25

    const-string v1, "skipNextStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v26

    const-string v1, "skipPrevStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v27

    const-string v1, "forwardStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v28

    const-string v1, "forward10StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v29

    const-string v1, "forward30StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v30

    const-string v1, "rewindStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v31

    const-string v1, "rewind10StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v32

    const-string v1, "rewind30StringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v33

    const-string v1, "disconnectStringResId"

    invoke-static {v1}, Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;->a(Ljava/lang/String;)I

    move-result v34

    const-wide/16 v5, 0x2710

    const/4 v7, 0x0

    const/16 v35, 0x0

    invoke-direct/range {v2 .. v35}, Lcom/google/android/gms/cast/framework/media/NotificationOptions;-><init>(Ljava/util/List;[IJLjava/lang/String;IIIIIIIIIIIIIIIIIIIIIIIIIIILandroid/os/IBinder;)V

    new-instance v21, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    const/16 v23, 0x0

    const/16 v26, 0x0

    const-string v22, "com.google.android.gms.cast.framework.media.MediaIntentReceiver"

    const/16 v24, 0x0

    const/16 v27, 0x1

    move-object/from16 v25, v2

    invoke-direct/range {v21 .. v27}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;Lcom/google/android/gms/cast/framework/media/NotificationOptions;ZZ)V

    move-object/from16 v7, v21

    :goto_ce
    new-instance v1, Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v2, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->a:Ljava/lang/String;

    iget-boolean v4, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->c:Z

    iget-boolean v6, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->e:Z

    iget-boolean v8, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->g:Z

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->b:Ljava/util/ArrayList;

    iget-object v5, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->d:Lcom/google/android/gms/cast/LaunchOptions;

    iget-wide v9, v0, Lcom/google/android/gms/cast/framework/CastOptions$a;->h:D

    const/4 v11, 0x0

    invoke-direct/range {v1 .. v13}, Lcom/google/android/gms/cast/framework/CastOptions;-><init>(Ljava/lang/String;Ljava/util/ArrayList;ZLcom/google/android/gms/cast/LaunchOptions;ZLcom/google/android/gms/cast/framework/media/CastMediaOptions;ZDZZZ)V

    return-object v1
.end method
