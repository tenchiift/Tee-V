###### Class k7.b0 (k7.b0)
.class public final Lk7/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lo7/o;


# instance fields
.field public final synthetic a:Lk7/d0;


# direct methods
.method public constructor <init>(Lk7/d0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk7/b0;->a:Lk7/d0;

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 5

    :try_start_0
    iget-object p1, p0, Lk7/b0;->a:Lk7/d0;

    new-instance p2, Lcom/google/android/gms/common/api/Status;

    const/16 v0, 0x837

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    new-instance v0, Lk7/c0;

    invoke-direct {v0, p2}, Lk7/c0;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->f(Lr7/h;)V
    :try_end_12
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception p1

    const-string p2, "RemoteMediaClient"

    const-string v0, "Result already set when calling onRequestReplaced"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final e(Ljava/lang/Object;JI)V
    .registers 7

    const/4 p2, 0x1

    instance-of p3, p1, Lo7/m;

    const/4 v0, 0x0

    if-eq p2, p3, :cond_7

    move-object p1, v0

    :cond_7
    :try_start_7
    iget-object p2, p0, Lk7/b0;->a:Lk7/d0;

    new-instance p3, Lk7/e0;

    new-instance v1, Lcom/google/android/gms/common/api/Status;

    invoke-direct {v1, p4, v0}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    if-eqz p1, :cond_18

    move-object p4, p1

    check-cast p4, Lo7/m;

    goto :goto_18

    :catch_16
    move-exception p1

    goto :goto_23

    :cond_18
    :goto_18
    if-eqz p1, :cond_1c

    check-cast p1, Lo7/m;

    :cond_1c
    invoke-direct {p3, v1}, Lk7/e0;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {p2, p3}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->f(Lr7/h;)V
    :try_end_22
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_22} :catch_16

    return-void

    :goto_23
    const-string p2, "RemoteMediaClient"

    const-string p3, "Result already set when calling onRequestCompleted"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method
