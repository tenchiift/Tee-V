###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.SavedStatePPS (com.huawei.openalliance.ad.ppskit.views.viewpager.SavedStatePPS)
.class public Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;
.super Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field b:I

.field c:Landroid/os/Parcelable;

.field d:Ljava/lang/ClassLoader;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    if-nez p2, :cond_d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    :cond_d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->c:Landroid/os/Parcelable;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->d:Ljava/lang/ClassLoader;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSAbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->b:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;->c:Landroid/os/Parcelable;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.viewpager.SavedStatePPS.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.viewpager.SavedStatePPS$1)
.class final Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;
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
        "Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;",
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
.method public a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public a(I)[Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;
    .registers 2

    new-array p1, p1, [Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;->a(Landroid/os/Parcel;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    move-result-object p1

    return-object p1
.end method

.method public synthetic createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;->a(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    move-result-object p1

    return-object p1
.end method

.method public synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS$1;->a(I)[Lcom/huawei/openalliance/ad/ppskit/views/viewpager/SavedStatePPS;

    move-result-object p1

    return-object p1
.end method
