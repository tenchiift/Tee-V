###### Class com.google.android.gms.internal.cast.y5 (com.google.android.gms.internal.cast.y5)
.class public final Lcom/google/android/gms/internal/cast/y5;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/v5;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/cast/v5;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    iput-object p0, p1, Lcom/google/android/gms/internal/cast/x5;->c:Lcom/google/android/gms/internal/cast/y5;

    return-void
.end method


# virtual methods
.method public final a(IJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-long v0, p2, p2

    const/16 v2, 0x3f

    shr-long/2addr p2, v2

    xor-long/2addr p2, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/cast/v5;->u(IJ)V

    return-void
.end method

.method public final b(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p2, Lcom/google/android/gms/internal/cast/i7;

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v1, p1, v0}, Lcom/google/android/gms/internal/cast/v5;->r(II)V

    iget-object v0, v1, Lcom/google/android/gms/internal/cast/x5;->c:Lcom/google/android/gms/internal/cast/y5;

    invoke-interface {p3, p2, v0}, Lcom/google/android/gms/internal/cast/t7;->c(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    const/4 p2, 0x4

    invoke-virtual {v1, p1, p2}, Lcom/google/android/gms/internal/cast/v5;->r(II)V

    return-void
.end method

.method public final c(ILjava/lang/Object;Lcom/google/android/gms/internal/cast/t7;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p2, Lcom/google/android/gms/internal/cast/i7;

    shl-int/lit8 p1, p1, 0x3

    or-int/lit8 p1, p1, 0x2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    move-object p1, p2

    check-cast p1, Lcom/google/android/gms/internal/cast/n5;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/n5;->b()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1c

    invoke-interface {p3, p1}, Lcom/google/android/gms/internal/cast/t7;->d(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/cast/n5;->c(I)V

    :cond_1c
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/v5;->t(I)V

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/x5;->c:Lcom/google/android/gms/internal/cast/y5;

    invoke-interface {p3, p2, p1}, Lcom/google/android/gms/internal/cast/t7;->c(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    return-void
.end method

.method public final d(II)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int v0, p2, p2

    shr-int/lit8 p2, p2, 0x1f

    xor-int/2addr p2, v0

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y5;->a:Lcom/google/android/gms/internal/cast/v5;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/cast/v5;->s(II)V

    return-void
.end method
