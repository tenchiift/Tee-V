###### Class j7.i0 (j7.i0)
.class public abstract Lj7/i0;
.super Lcom/google/android/gms/internal/cast/o;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    if-eq p1, v0, :cond_8a

    const/4 v1, 0x2

    if-eq p1, v1, :cond_52

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2b

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1b

    const/4 p2, 0x5

    if-eq p1, p2, :cond_11

    const/4 p1, 0x0

    return p1

    :cond_11
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    :cond_1b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    move-object p2, p0

    check-cast p2, Lj7/d0;

    iget-object p2, p2, Lj7/d0;->a:Lj7/c;

    invoke-static {p2, p1}, Lj7/c;->k(Lj7/c;I)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :cond_2b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Lj7/d0;

    iget-object p2, p2, Lj7/d0;->a:Lj7/c;

    iget-object p2, p2, Lj7/c;->h:Li7/c0;

    if-eqz p2, :cond_4e

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v1

    new-instance v2, Landroidx/appcompat/widget/g;

    invoke-direct {v2, p2, p1}, Landroidx/appcompat/widget/g;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, v1, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 p1, 0x20d9

    iput p1, v1, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v1}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    :cond_4e
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :cond_52
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/google/android/gms/cast/LaunchOptions;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/cast/LaunchOptions;

    move-object v1, p0

    check-cast v1, Lj7/d0;

    iget-object v2, v1, Lj7/d0;->a:Lj7/c;

    iget-object v2, v2, Lj7/c;->h:Li7/c0;

    if-eqz v2, :cond_86

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v3

    new-instance v4, Li7/s;

    invoke-direct {v4, v2, p1, p2}, Li7/s;-><init>(Li7/c0;Ljava/lang/String;Lcom/google/android/gms/cast/LaunchOptions;)V

    iput-object v4, v3, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 p1, 0x20d6

    iput p1, v3, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, Lcom/google/android/gms/internal/cast/m;

    invoke-direct {p2, v1}, Lcom/google/android/gms/internal/cast/m;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :cond_86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :cond_8a
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    move-object v1, p0

    check-cast v1, Lj7/d0;

    iget-object v2, v1, Lj7/d0;->a:Lj7/c;

    iget-object v2, v2, Lj7/c;->h:Li7/c0;

    if-eqz v2, :cond_ba

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v3

    new-instance v4, Li7/t;

    invoke-direct {v4, v2, p1, p2}, Li7/t;-><init>(Li7/c0;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v3, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/16 p1, 0x20d7

    iput p1, v3, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v3}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance p2, Lag/l;

    invoke-direct {p2, v1}, Lag/l;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/Task;->addOnCompleteListener(Lcom/google/android/gms/tasks/OnCompleteListener;)Lcom/google/android/gms/tasks/Task;

    :cond_ba
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0
.end method

###### Class i7.s (i7.s)
.class public final synthetic Li7/s;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final synthetic a:Li7/c0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lcom/google/android/gms/cast/LaunchOptions;


# direct methods
.method public synthetic constructor <init>(Li7/c0;Ljava/lang/String;Lcom/google/android/gms/cast/LaunchOptions;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/s;->a:Li7/c0;

    iput-object p2, p0, Li7/s;->b:Ljava/lang/String;

    iput-object p3, p0, Li7/s;->c:Lcom/google/android/gms/cast/LaunchOptions;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    iget-object v0, p0, Li7/s;->a:Li7/c0;

    iget-object v1, p0, Li7/s;->b:Ljava/lang/String;

    iget-object v2, p0, Li7/s;->c:Lcom/google/android/gms/cast/LaunchOptions;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Li7/c0;->g()V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-static {v3, v2}, Lcom/google/android/gms/internal/cast/c0;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    const/16 v1, 0xd

    invoke-virtual {p1, v3, v1}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    iget-object p1, v0, Li7/c0;->q:Ljava/lang/Object;

    monitor-enter p1

    :try_start_25
    iget-object v1, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-eqz v1, :cond_31

    const/16 v1, 0x9ad

    invoke-virtual {v0, v1}, Li7/c0;->i(I)V

    goto :goto_31

    :catchall_2f
    move-exception p2

    goto :goto_35

    :cond_31
    :goto_31
    iput-object p2, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit p1

    return-void

    :goto_35
    monitor-exit p1
    :try_end_36
    .catchall {:try_start_25 .. :try_end_36} :catchall_2f

    throw p2
.end method

###### Class i7.t (i7.t)
.class public final synthetic Li7/t;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final synthetic a:Li7/c0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Li7/c0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/t;->a:Li7/c0;

    iput-object p2, p0, Li7/t;->b:Ljava/lang/String;

    iput-object p3, p0, Li7/t;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    iget-object v0, p0, Li7/t;->a:Li7/c0;

    iget-object v1, p0, Li7/t;->b:Ljava/lang/String;

    iget-object v2, p0, Li7/t;->c:Ljava/lang/String;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Li7/c0;->g()V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    sget v1, Lcom/google/android/gms/internal/cast/c0;->a:I

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v1, 0xe

    invoke-virtual {p1, v3, v1}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    iget-object p1, v0, Li7/c0;->q:Ljava/lang/Object;

    monitor-enter p1

    :try_start_2b
    iget-object v1, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    if-eqz v1, :cond_37

    const/16 v1, 0x9ad

    invoke-virtual {v0, v1}, Li7/c0;->i(I)V

    goto :goto_37

    :catchall_35
    move-exception p2

    goto :goto_3b

    :cond_37
    :goto_37
    iput-object p2, v0, Li7/c0;->n:Lcom/google/android/gms/tasks/TaskCompletionSource;

    monitor-exit p1

    return-void

    :goto_3b
    monitor-exit p1
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_35

    throw p2
.end method
