###### Class v5.r (v5.r)
.class public final Lv5/r;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public b:Z

.field public c:Z

.field public d:[B

.field public e:I


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv5/r;->a:I

    const/16 p1, 0x83

    new-array p1, p1, [B

    iput-object p1, p0, Lv5/r;->d:[B

    const/4 v0, 0x2

    const/4 v1, 0x1

    aput-byte v1, p1, v0

    return-void
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 8

    iget-boolean v0, p0, Lv5/r;->b:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sub-int/2addr p3, p1

    iget-object v0, p0, Lv5/r;->d:[B

    array-length v1, v0

    iget v2, p0, Lv5/r;->e:I

    add-int v3, v2, p3

    if-ge v1, v3, :cond_18

    add-int/2addr v2, p3

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Lv5/r;->d:[B

    :cond_18
    iget-object v0, p0, Lv5/r;->d:[B

    iget v1, p0, Lv5/r;->e:I

    invoke-static {p2, p1, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lv5/r;->e:I

    add-int/2addr p1, p3

    iput p1, p0, Lv5/r;->e:I

    return-void
.end method

.method public final b(I)Z
    .registers 4

    iget-boolean v0, p0, Lv5/r;->b:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget v0, p0, Lv5/r;->e:I

    sub-int/2addr v0, p1

    iput v0, p0, Lv5/r;->e:I

    iput-boolean v1, p0, Lv5/r;->b:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/r;->c:Z

    return p1
.end method

.method public final c()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/r;->b:Z

    iput-boolean v0, p0, Lv5/r;->c:Z

    return-void
.end method

.method public final d(I)V
    .registers 5

    iget-boolean v0, p0, Lv5/r;->b:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget v0, p0, Lv5/r;->a:I

    const/4 v2, 0x0

    if-ne p1, v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    iput-boolean v1, p0, Lv5/r;->b:Z

    if-eqz v1, :cond_17

    const/4 p1, 0x3

    iput p1, p0, Lv5/r;->e:I

    iput-boolean v2, p0, Lv5/r;->c:Z

    :cond_17
    return-void
.end method
