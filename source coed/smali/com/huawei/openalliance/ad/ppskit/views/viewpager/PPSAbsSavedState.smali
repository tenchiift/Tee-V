###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;",
            ">;"
        }
    .end annotation
.end field

.field public static final a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;


# instance fields
.field private final b:Landroid/os/Parcelable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$1;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$1;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->b:Landroid/os/Parcelable;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    if-eqz p1, :cond_a

    goto :goto_c

    :cond_a
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    :goto_c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->b:Landroid/os/Parcelable;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_e

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    if-eq p1, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->b:Landroid/os/Parcelable;

    return-void

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "superState must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Parcelable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->b:Landroid/os/Parcelable;

    return-object v0
.end method

.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->b:Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$1;
.super Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$1;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState$2)
.class final Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$ClassLoaderCreator<",
        "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;
    .registers 3

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    if-nez p1, :cond_9

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->a:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    return-object p1

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "superState should null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(I)[Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;
    .registers 2

    new-array p1, p1, [Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;->a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    move-result-object p1

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState$2;->a(I)[Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;

    move-result-object p1

    return-object p1
.end method
