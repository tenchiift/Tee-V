###### Class com.google.android.exoplayer2.scheduler.Requirements (com.google.android.exoplayer2.scheduler.Requirements)
.class public final Lcom/google/android/exoplayer2/scheduler/Requirements;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/exoplayer2/scheduler/Requirements;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/exoplayer2/scheduler/Requirements$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/exoplayer2/scheduler/Requirements;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_9

    or-int/lit8 p1, p1, 0x1

    :cond_9
    iput p1, p0, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)I
    .registers 11

    iget v0, p0, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    and-int/lit8 v1, v0, 0x1

    const/16 v2, 0x10

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v1, :cond_49

    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v5

    if-eqz v5, :cond_4b

    invoke-virtual {v5}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_4b

    sget v5, Ld7/j0;->a:I

    const/16 v6, 0x18

    if-ge v5, v6, :cond_28

    goto :goto_3d

    :cond_28
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v5

    if-nez v5, :cond_2f

    goto :goto_4b

    :cond_2f
    :try_start_2f
    invoke-virtual {v1, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v5

    if-eqz v5, :cond_4b

    invoke-virtual {v5, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v5
    :try_end_39
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_39} :catch_3c

    if-eqz v5, :cond_4b

    goto :goto_3d

    :catch_3c
    nop

    :goto_3d
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_49

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v1

    if-eqz v1, :cond_49

    const/4 v1, 0x2

    goto :goto_4d

    :cond_49
    const/4 v1, 0x0

    goto :goto_4d

    :cond_4b
    :goto_4b
    and-int/lit8 v1, v0, 0x3

    :goto_4d
    and-int/lit8 v5, v0, 0x8

    const/4 v6, 0x0

    if-eqz v5, :cond_6f

    new-instance v5, Landroid/content/IntentFilter;

    const-string v7, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v5, v7}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v5

    if-nez v5, :cond_60

    goto :goto_6d

    :cond_60
    const-string v7, "status"

    const/4 v8, -0x1

    invoke-virtual {v5, v7, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v3, :cond_6f

    const/4 v3, 0x5

    if-ne v5, v3, :cond_6d

    goto :goto_6f

    :cond_6d
    :goto_6d
    or-int/lit8 v1, v1, 0x8

    :cond_6f
    :goto_6f
    and-int/lit8 v3, v0, 0x4

    const/4 v5, 0x1

    if-eqz v3, :cond_a3

    const-string v3, "power"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v3, Landroid/os/PowerManager;

    sget v7, Ld7/j0;->a:I

    const/16 v8, 0x17

    if-lt v7, v8, :cond_8a

    invoke-virtual {v3}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result v3

    goto :goto_9f

    :cond_8a
    const/16 v8, 0x14

    if-lt v7, v8, :cond_98

    invoke-virtual {v3}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v3

    if-nez v3, :cond_96

    :goto_94
    const/4 v3, 0x1

    goto :goto_9f

    :cond_96
    const/4 v3, 0x0

    goto :goto_9f

    :cond_98
    invoke-virtual {v3}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v3

    if-nez v3, :cond_96

    goto :goto_94

    :goto_9f
    if-nez v3, :cond_a3

    or-int/lit8 v1, v1, 0x4

    :cond_a3
    and-int/2addr v0, v2

    if-eqz v0, :cond_a8

    const/4 v0, 0x1

    goto :goto_a9

    :cond_a8
    const/4 v0, 0x0

    :goto_a9
    if-eqz v0, :cond_bd

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.DEVICE_STORAGE_LOW"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_b9

    const/4 v4, 0x1

    :cond_b9
    if-nez v4, :cond_bd

    or-int/lit8 v1, v1, 0x10

    :cond_bd
    return v1
.end method

.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_19

    const-class v2, Lcom/google/android/exoplayer2/scheduler/Requirements;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_19

    :cond_10
    check-cast p1, Lcom/google/android/exoplayer2/scheduler/Requirements;

    iget p1, p1, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    iget v2, p0, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    if-ne v2, p1, :cond_19

    return v0

    :cond_19
    :goto_19
    return v1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget p2, p0, Lcom/google/android/exoplayer2/scheduler/Requirements;->a:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class com.google.android.exoplayer2.scheduler.Requirements.a (com.google.android.exoplayer2.scheduler.Requirements$a)
.class public final Lcom/google/android/exoplayer2/scheduler/Requirements$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lcom/google/android/exoplayer2/scheduler/Requirements;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 3

    new-instance v0, Lcom/google/android/exoplayer2/scheduler/Requirements;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer2/scheduler/Requirements;-><init>(I)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/exoplayer2/scheduler/Requirements;

    return-object p1
.end method
