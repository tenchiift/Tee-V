###### Class l5.g (l5.g)
.class public final Ll5/g;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/w;


# instance fields
.field public final a:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    iput-object v0, p0, Ll5/g;->a:[B

    return-void
.end method


# virtual methods
.method public final a(ILd7/x;)V
    .registers 3

    invoke-virtual {p2, p1}, Ld7/x;->B(I)V

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/Format;)V
    .registers 2

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 3

    invoke-virtual {p2, p1}, Ld7/x;->B(I)V

    return-void
.end method

.method public final d(JIIILl5/w$a;)V
    .registers 7

    return-void
.end method

.method public final e(Lc7/g;IZ)I
    .registers 6

    iget-object v0, p0, Ll5/g;->a:[B

    array-length v1, v0

    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, p2}, Lc7/g;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_19

    if-eqz p3, :cond_13

    const/4 p1, -0x1

    goto :goto_19

    :cond_13
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_19
    :goto_19
    return p1
.end method
