###### Class com.google.android.gms.cast.framework.media.NotificationOptions (com.google.android.gms.cast.framework.media.NotificationOptions)
.class public Lcom/google/android/gms/cast/framework/media/NotificationOptions;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/cast/framework/media/NotificationOptions;",
            ">;"
        }
    .end annotation
.end field

.field public static final G:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final H:[I


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public final D:I

.field public final E:I

.field public final F:Lk7/p0;

.field public final a:Ljava/util/ArrayList;

.field public final b:[I

.field public final c:J

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:I

.field public final s:I

.field public final t:I

.field public final u:I

.field public final v:I

.field public final w:I

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK"

    const-string v1, "com.google.android.gms.cast.framework.action.STOP_CASTING"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->G:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x1

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->H:[I

    new-instance v0, Lk7/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;[IJLjava/lang/String;IIIIIIIIIIIIIIIIIIIIIIIIIIILandroid/os/IBinder;)V
    .registers 36
    .param p1    # Ljava/util/List;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # [I
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[IJ",
            "Ljava/lang/String;",
            "IIIIIIIIIIIIIIIIIIIIIIIIIII",
            "Landroid/os/IBinder;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p33

    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->a:Ljava/util/ArrayList;

    array-length p1, p2

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->b:[I

    iput-wide p3, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->c:J

    iput-object p5, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->d:Ljava/lang/String;

    iput p6, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->e:I

    iput p7, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->f:I

    iput p8, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->g:I

    iput p9, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->h:I

    iput p10, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->i:I

    iput p11, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->j:I

    iput p12, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->k:I

    iput p13, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->l:I

    move/from16 p1, p14

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->m:I

    move/from16 p1, p15

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->n:I

    move/from16 p1, p16

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->o:I

    move/from16 p1, p17

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->p:I

    move/from16 p1, p18

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->q:I

    move/from16 p1, p19

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->r:I

    move/from16 p1, p20

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->s:I

    move/from16 p1, p21

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->t:I

    move/from16 p1, p22

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->u:I

    move/from16 p1, p23

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->v:I

    move/from16 p1, p24

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->w:I

    move/from16 p1, p25

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->x:I

    move/from16 p1, p26

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->y:I

    move/from16 p1, p27

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->z:I

    move/from16 p1, p28

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->A:I

    move/from16 p1, p29

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->B:I

    move/from16 p1, p30

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->C:I

    move/from16 p1, p31

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->D:I

    move/from16 p1, p32

    iput p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->E:I

    if-nez v0, :cond_79

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->F:Lk7/p0;

    return-void

    :cond_79
    const-string p1, "com.google.android.gms.cast.framework.media.INotificationActionsProvider"

    invoke-interface {v0, p1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object p2

    instance-of p3, p2, Lk7/p0;

    if-eqz p3, :cond_86

    check-cast p2, Lk7/p0;

    goto :goto_8b

    :cond_86
    new-instance p2, Lk7/o0;

    invoke-direct {p2, v0, p1}, Lcom/google/android/gms/internal/cast/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    :goto_8b
    iput-object p2, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->F:Lk7/p0;

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 7
    .param p1    # Landroid/os/Parcel;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    const/16 p2, 0x4f45

    invoke-static {p1, p2}, La1/h;->A(Landroid/os/Parcel;I)I

    move-result p2

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->a:Ljava/util/ArrayList;

    invoke-static {p1, v0, v1}, La1/h;->x(Landroid/os/Parcel;ILjava/util/List;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->b:[I

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {p1, v1, v0}, La1/h;->t(Landroid/os/Parcel;I[I)V

    const/4 v0, 0x4

    const/16 v1, 0x8

    invoke-static {p1, v0, v1}, La1/h;->C(Landroid/os/Parcel;II)V

    iget-wide v2, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->c:J

    invoke-virtual {p1, v2, v3}, Landroid/os/Parcel;->writeLong(J)V

    const/4 v2, 0x5

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->d:Ljava/lang/String;

    invoke-static {p1, v2, v3}, La1/h;->w(Landroid/os/Parcel;ILjava/lang/String;)V

    const/4 v2, 0x6

    invoke-static {p1, v2, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v2, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->e:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v2, 0x7

    invoke-static {p1, v2, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v2, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->f:I

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->g:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x9

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->h:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xa

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->i:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xb

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->j:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xc

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->k:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xd

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->l:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xe

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->m:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xf

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->n:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x10

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->o:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x11

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->p:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x12

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->q:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x13

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->r:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x14

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->s:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x15

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->t:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x16

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->u:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x17

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->v:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x18

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->w:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x19

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->x:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1a

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->y:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1b

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->z:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1c

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->A:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1d

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->B:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1e

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->C:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x1f

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->D:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0x20

    invoke-static {p1, v1, v0}, La1/h;->C(Landroid/os/Parcel;II)V

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->E:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->F:Lk7/p0;

    if-nez v0, :cond_138

    const/4 v0, 0x0

    goto :goto_13c

    :cond_138
    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    :goto_13c
    const/16 v1, 0x21

    invoke-static {p1, v1, v0}, La1/h;->s(Landroid/os/Parcel;ILandroid/os/IBinder;)V

    invoke-static {p1, p2}, La1/h;->B(Landroid/os/Parcel;I)V

    return-void
.end method

###### Class com.google.android.gms.cast.framework.media.NotificationOptions.a (com.google.android.gms.cast.framework.media.NotificationOptions$a)
.class public final Lcom/google/android/gms/cast/framework/media/NotificationOptions$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Lcom/google/android/gms/cast/framework/media/internal/ResourceProvider;

    sget-object v2, Lcom/google/android/gms/cast/framework/media/internal/ResourceProvider;->a:Ljava/util/Map;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v0

    const-string v4, "findResourceByName"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v0

    const/4 p0, 0x0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_20

    goto :goto_25

    :cond_20
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_24
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_24} :catch_25
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_24} :catch_25
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_24} :catch_25
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_24} :catch_25

    return p0

    :catch_25
    :goto_25
    return v0
.end method
