###### Class com.google.android.gms.internal.cast.g6 (com.google.android.gms.internal.cast.g6)
.class public Lcom/google/android/gms/internal/cast/g6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;
.implements Lcom/google/android/gms/internal/cast/j7;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/i6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMessageType;"
        }
    .end annotation
.end field

.field public b:Lcom/google/android/gms/internal/cast/i6;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMessageType;"
        }
    .end annotation
.end field

.field public c:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/i6;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/g6;->a:Lcom/google/android/gms/internal/cast/i6;

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/cast/i6;->e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/i6;

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    return-void
.end method

.method public static final b(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TMessageType;TMessageType;)V"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/q7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v0

    invoke-interface {v0, p0, p1}, Lcom/google/android/gms/internal/cast/t7;->g(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method


# virtual methods
.method public final synthetic a()Lcom/google/android/gms/internal/cast/i7;
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final c(Lcom/google/android/gms/internal/cast/i6;)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_a
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/cast/g6;->b(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V

    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    const/4 v0, 0x5

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/g6;->a:Lcom/google/android/gms/internal/cast/i6;

    invoke-virtual {v2, v0, v1}, Lcom/google/android/gms/internal/cast/i6;->e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/g6;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/g6;->e()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/g6;->c(Lcom/google/android/gms/internal/cast/i6;)V

    return-object v0
.end method

.method public final d()Lcom/google/android/gms/internal/cast/i6;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/g6;->e()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/i6;->e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Byte;

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    if-ne v3, v1, :cond_13

    goto :goto_2e

    :cond_13
    if-nez v3, :cond_17

    const/4 v1, 0x0

    goto :goto_2e

    :cond_17
    sget-object v3, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/cast/q7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v3

    invoke-interface {v3, v0}, Lcom/google/android/gms/internal/cast/t7;->a(Ljava/lang/Object;)Z

    move-result v3

    if-eq v1, v3, :cond_28

    goto :goto_29

    :cond_28
    move-object v2, v0

    :goto_29
    const/4 v1, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/i6;->e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;

    move v1, v3

    :goto_2e
    if-eqz v1, :cond_31

    return-object v0

    :cond_31
    new-instance v0, Lcom/google/android/gms/internal/cast/e8;

    const-string v1, "Message was missing required fields.  (Lite runtime could not determine which fields were missing)."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final e()Lcom/google/android/gms/internal/cast/i6;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TMessageType;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    sget-object v1, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/cast/q7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/google/android/gms/internal/cast/t7;->b(Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    return-object v0
.end method

.method public final f()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/i6;->e(ILcom/google/android/gms/internal/cast/i6;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/cast/i6;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cast/g6;->b(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    return-void
.end method
