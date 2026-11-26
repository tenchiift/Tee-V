###### Class o7.u (o7.u)
.class public final synthetic Lo7/u;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lo7/z;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lo7/u;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lqd/d;Ljava/lang/Iterable;Lld/h;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lpd/n;

    invoke-direct {v0, p1, p3}, Lpd/n;-><init>(Lqd/d;Lld/h;)V

    new-instance v1, Lpd/o;

    invoke-direct {v1, p1, p3}, Lpd/o;-><init>(Lqd/d;Lld/h;)V

    invoke-static {p2, v0, v1}, La1/h;->h(Ljava/lang/Iterable;Lpc/l;Lpc/l;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lo7/u;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lo7/u;->a:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    check-cast p1, Lo7/a0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    new-instance v1, Lo7/y;

    invoke-direct {v1, p2}, Lo7/y;-><init>(Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/h;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object p2

    invoke-static {p2, v1}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    const/4 v0, 0x7

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    return-void
.end method
