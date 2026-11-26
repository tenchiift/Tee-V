###### Class com.google.android.gms.internal.cast.m7 (com.google.android.gms.internal.cast.m7)
.class public final Lcom/google/android/gms/internal/cast/m7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/cast/t7;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/i7;

.field public final b:Lcom/google/android/gms/internal/cast/f8;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/f8<",
            "**>;"
        }
    .end annotation
.end field

.field public final c:Z

.field public final d:Lcom/google/android/gms/internal/cast/z5;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/z5<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/i7;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cast/f8<",
            "**>;",
            "Lcom/google/android/gms/internal/cast/z5<",
            "*>;",
            "Lcom/google/android/gms/internal/cast/i7;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {p2, p3}, Lcom/google/android/gms/internal/cast/z5;->c(Lcom/google/android/gms/internal/cast/i7;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/cast/m7;->c:Z

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/m7;->a:Lcom/google/android/gms/internal/cast/i7;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->e(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->b(Ljava/lang/Object;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final c(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/android/gms/internal/cast/y5;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method

.method public final d(Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/f8;->b(Ljava/lang/Object;)I

    move-result v0

    iget-boolean v1, p0, Lcom/google/android/gms/internal/cast/m7;->c:Z

    if-nez v1, :cond_f

    return v0

    :cond_f
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method

.method public final e(Lcom/google/android/gms/internal/cast/i6;)I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p0, Lcom/google/android/gms/internal/cast/m7;->c:Z

    if-nez v0, :cond_11

    const p1, 0x7bc6f

    return p1

    :cond_11
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method

.method public final f(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)Z
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/google/android/gms/internal/cast/g8;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    const/4 p1, 0x0

    return p1

    :cond_12
    iget-boolean p2, p0, Lcom/google/android/gms/internal/cast/m7;->c:Z

    if-nez p2, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    iget-object p2, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method

.method public final g(Lcom/google/android/gms/internal/cast/i6;Lcom/google/android/gms/internal/cast/i6;)V
    .registers 6

    sget-object v0, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m7;->b:Lcom/google/android/gms/internal/cast/f8;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/cast/f8;->c(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/g8;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/f8;->d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/internal/cast/f8;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/google/android/gms/internal/cast/m7;->c:Z

    if-nez p1, :cond_18

    return-void

    :cond_18
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/m7;->d:Lcom/google/android/gms/internal/cast/z5;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/z5;->a(Ljava/lang/Object;)Lcom/google/android/gms/internal/cast/d6;

    const/4 p1, 0x0

    throw p1
.end method
