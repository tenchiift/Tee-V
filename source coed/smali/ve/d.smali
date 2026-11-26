###### Class ve.d (ve.d)
.class public final Lve/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:[B

.field public final b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>(ILqe/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lve/d;->c:I

    iput v0, p0, Lve/d;->d:I

    iput v0, p0, Lve/d;->e:I

    iput v0, p0, Lve/d;->f:I

    iput v0, p0, Lve/d;->g:I

    iput v0, p0, Lve/d;->h:I

    iput p1, p0, Lve/d;->b:I

    invoke-virtual {p2, p1}, Lqe/a;->a(I)[B

    move-result-object p1

    iput-object p1, p0, Lve/d;->a:[B

    return-void
.end method


# virtual methods
.method public final a(II)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_4f

    iget v0, p0, Lve/d;->e:I

    if-ge p1, v0, :cond_4f

    iget v0, p0, Lve/d;->f:I

    iget v1, p0, Lve/d;->d:I

    sub-int/2addr v0, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr p2, v0

    iput p2, p0, Lve/d;->g:I

    iput p1, p0, Lve/d;->h:I

    iget p2, p0, Lve/d;->d:I

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    iget-object p1, p0, Lve/d;->a:[B

    if-gez p2, :cond_34

    iget v1, p0, Lve/d;->b:I

    add-int/2addr p2, v1

    sub-int/2addr v1, p2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lve/d;->d:I

    invoke-static {p1, p2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p2, p0, Lve/d;->d:I

    add-int/2addr p2, v1

    iput p2, p0, Lve/d;->d:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_33

    goto :goto_4e

    :cond_33
    const/4 p2, 0x0

    :cond_34
    iget v1, p0, Lve/d;->d:I

    sub-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lve/d;->d:I

    invoke-static {p1, p2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Lve/d;->d:I

    add-int/2addr v2, v1

    iput v2, p0, Lve/d;->d:I

    sub-int/2addr v0, v1

    if-gtz v0, :cond_34

    iget p1, p0, Lve/d;->e:I

    if-ge p1, v2, :cond_4e

    iput v2, p0, Lve/d;->e:I

    :cond_4e
    :goto_4e
    return-void

    :cond_4f
    new-instance p1, Lqe/f;

    invoke-direct {p1}, Lqe/f;-><init>()V

    throw p1
.end method
