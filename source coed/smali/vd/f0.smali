###### Class vd.f0 (vd.f0)
.class public final Lvd/f0;
.super Lvd/h;


# instance fields
.field public final transient e:[[B

.field public final transient f:[I


# direct methods
.method public constructor <init>([[B[I)V
    .registers 4

    sget-object v0, Lvd/h;->d:Lvd/h;

    iget-object v0, v0, Lvd/h;->a:[B

    invoke-direct {p0, v0}, Lvd/h;-><init>([B)V

    iput-object p1, p0, Lvd/f0;->e:[[B

    iput-object p2, p0, Lvd/f0;->f:[I

    return-void
.end method


# virtual methods
.method public final C()Lvd/h;
    .registers 2

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0}, Lvd/h;->C()Lvd/h;

    move-result-object v0

    return-object v0
.end method

.method public final F(ILvd/e;)V
    .registers 16

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lh3/k;->f(Lvd/f0;I)I

    move-result v1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, p1, :cond_44

    iget-object v3, p0, Lvd/f0;->f:[I

    if-nez v1, :cond_e

    const/4 v4, 0x0

    goto :goto_12

    :cond_e
    add-int/lit8 v4, v1, -0x1

    aget v4, v3, v4

    :goto_12
    aget v5, v3, v1

    sub-int/2addr v5, v4

    iget-object v6, p0, Lvd/f0;->e:[[B

    array-length v7, v6

    add-int/2addr v7, v1

    aget v3, v3, v7

    add-int/2addr v5, v4

    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, v2

    sub-int v4, v2, v4

    add-int v9, v4, v3

    aget-object v8, v6, v1

    new-instance v7, Lvd/d0;

    add-int v10, v9, v5

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v12}, Lvd/d0;-><init>([BIIZZ)V

    iget-object v3, p2, Lvd/e;->a:Lvd/d0;

    if-nez v3, :cond_3b

    iput-object v7, v7, Lvd/d0;->g:Lvd/d0;

    iput-object v7, v7, Lvd/d0;->f:Lvd/d0;

    iput-object v7, p2, Lvd/e;->a:Lvd/d0;

    goto :goto_40

    :cond_3b
    iget-object v3, v3, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v3, v7}, Lvd/d0;->b(Lvd/d0;)V

    :goto_40
    add-int/2addr v2, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_44
    iget-wide v0, p2, Lvd/e;->b:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p2, Lvd/e;->b:J

    return-void
.end method

.method public final G()[B
    .registers 11

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v0

    new-array v0, v0, [B

    iget-object v1, p0, Lvd/f0;->e:[[B

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    if-ge v3, v2, :cond_24

    add-int v6, v2, v3

    iget-object v7, p0, Lvd/f0;->f:[I

    aget v6, v7, v6

    aget v7, v7, v3

    aget-object v8, v1, v3

    sub-int v4, v7, v4

    add-int v9, v6, v4

    invoke-static {v8, v5, v6, v0, v9}, La8/d;->c([BII[BI)V

    add-int/2addr v5, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v7

    goto :goto_c

    :cond_24
    return-object v0
.end method

.method public final H()Lvd/h;
    .registers 3

    new-instance v0, Lvd/h;

    invoke-virtual {p0}, Lvd/f0;->G()[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    if-ne p1, p0, :cond_3

    goto :goto_1e

    :cond_3
    instance-of v0, p1, Lvd/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    check-cast p1, Lvd/h;

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v0

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v2

    if-ne v0, v2, :cond_20

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v0

    invoke-virtual {p0, v1, p1, v0}, Lvd/f0;->x(ILvd/h;I)Z

    move-result p1

    if-eqz p1, :cond_20

    :goto_1e
    const/4 p1, 0x1

    return p1

    :cond_20
    return v1
.end method

.method public final hashCode()I
    .registers 10

    iget v0, p0, Lvd/h;->b:I

    if-eqz v0, :cond_5

    return v0

    :cond_5
    iget-object v0, p0, Lvd/f0;->e:[[B

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    :goto_c
    if-ge v2, v1, :cond_29

    add-int v5, v1, v2

    iget-object v6, p0, Lvd/f0;->f:[I

    aget v5, v6, v5

    aget v6, v6, v2

    aget-object v7, v0, v2

    sub-int v3, v6, v3

    add-int/2addr v3, v5

    :goto_1b
    if-ge v5, v3, :cond_25

    mul-int/lit8 v4, v4, 0x1f

    aget-byte v8, v7, v5

    add-int/2addr v4, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    :cond_25
    add-int/lit8 v2, v2, 0x1

    move v3, v6

    goto :goto_c

    :cond_29
    iput v4, p0, Lvd/h;->b:I

    return v4
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0}, Lvd/h;->k()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m(Ljava/lang/String;)Lvd/h;
    .registers 9

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    iget-object v0, p0, Lvd/f0;->e:[[B

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_9
    if-ge v2, v1, :cond_1e

    add-int v4, v1, v2

    iget-object v5, p0, Lvd/f0;->f:[I

    aget v4, v5, v4

    aget v5, v5, v2

    aget-object v6, v0, v2

    sub-int v3, v5, v3

    invoke-virtual {p1, v6, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_9

    :cond_1e
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    new-instance v0, Lvd/h;

    invoke-direct {v0, p1}, Lvd/h;-><init>([B)V

    return-object v0
.end method

.method public final p()I
    .registers 3

    iget-object v0, p0, Lvd/f0;->e:[[B

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lvd/f0;->f:[I

    aget v0, v1, v0

    return v0
.end method

.method public final q()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0}, Lvd/h;->q()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final r([BI)I
    .registers 4

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lvd/h;->r([BI)I

    move-result p1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0}, Lvd/h;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()[B
    .registers 2

    invoke-virtual {p0}, Lvd/f0;->G()[B

    move-result-object v0

    return-object v0
.end method

.method public final v(I)B
    .registers 11

    iget-object v0, p0, Lvd/f0;->e:[[B

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lvd/f0;->f:[I

    aget v1, v2, v1

    int-to-long v3, v1

    int-to-long v5, p1

    const-wide/16 v7, 0x1

    invoke-static/range {v3 .. v8}, Lvd/b;->b(JJJ)V

    invoke-static {p0, p1}, Lh3/k;->f(Lvd/f0;I)I

    move-result v1

    if-nez v1, :cond_18

    const/4 v3, 0x0

    goto :goto_1c

    :cond_18
    add-int/lit8 v3, v1, -0x1

    aget v3, v2, v3

    :goto_1c
    array-length v4, v0

    add-int/2addr v4, v1

    aget v2, v2, v4

    aget-object v0, v0, v1

    sub-int/2addr p1, v3

    add-int/2addr p1, v2

    aget-byte p1, v0, p1

    return p1
.end method

.method public final w([BI)I
    .registers 4

    invoke-virtual {p0}, Lvd/f0;->H()Lvd/h;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lvd/h;->w([BI)I

    move-result p1

    return p1
.end method

.method public final x(ILvd/h;I)Z
    .registers 12

    const/4 v0, 0x0

    if-ltz p1, :cond_3f

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v1

    sub-int/2addr v1, p3

    if-le p1, v1, :cond_b

    goto :goto_3f

    :cond_b
    add-int/2addr p3, p1

    invoke-static {p0, p1}, Lh3/k;->f(Lvd/f0;I)I

    move-result v1

    const/4 v2, 0x0

    :goto_11
    if-ge p1, p3, :cond_3d

    iget-object v3, p0, Lvd/f0;->f:[I

    if-nez v1, :cond_19

    const/4 v4, 0x0

    goto :goto_1d

    :cond_19
    add-int/lit8 v4, v1, -0x1

    aget v4, v3, v4

    :goto_1d
    aget v5, v3, v1

    sub-int/2addr v5, v4

    iget-object v6, p0, Lvd/f0;->e:[[B

    array-length v7, v6

    add-int/2addr v7, v1

    aget v3, v3, v7

    add-int/2addr v5, v4

    invoke-static {p3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v5, p1

    sub-int v4, p1, v4

    add-int/2addr v4, v3

    aget-object v3, v6, v1

    invoke-virtual {p2, v2, v3, v4, v5}, Lvd/h;->y(I[BII)Z

    move-result v3

    if-nez v3, :cond_38

    goto :goto_3f

    :cond_38
    add-int/2addr v2, v5

    add-int/2addr p1, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_3d
    const/4 p1, 0x1

    return p1

    :cond_3f
    :goto_3f
    return v0
.end method

.method public final y(I[BII)Z
    .registers 12

    const/4 v0, 0x0

    if-ltz p1, :cond_44

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v1

    sub-int/2addr v1, p4

    if-gt p1, v1, :cond_44

    if-ltz p3, :cond_44

    array-length v1, p2

    sub-int/2addr v1, p4

    if-le p3, v1, :cond_11

    goto :goto_44

    :cond_11
    add-int/2addr p4, p1

    invoke-static {p0, p1}, Lh3/k;->f(Lvd/f0;I)I

    move-result v1

    :goto_16
    if-ge p1, p4, :cond_42

    iget-object v2, p0, Lvd/f0;->f:[I

    if-nez v1, :cond_1e

    const/4 v3, 0x0

    goto :goto_22

    :cond_1e
    add-int/lit8 v3, v1, -0x1

    aget v3, v2, v3

    :goto_22
    aget v4, v2, v1

    sub-int/2addr v4, v3

    iget-object v5, p0, Lvd/f0;->e:[[B

    array-length v6, v5

    add-int/2addr v6, v1

    aget v2, v2, v6

    add-int/2addr v4, v3

    invoke-static {p4, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int/2addr v4, p1

    sub-int v3, p1, v3

    add-int/2addr v3, v2

    aget-object v2, v5, v1

    invoke-static {v2, v3, p2, p3, v4}, Lvd/b;->a([BI[BII)Z

    move-result v2

    if-nez v2, :cond_3d

    return v0

    :cond_3d
    add-int/2addr p3, v4

    add-int/2addr p1, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_42
    const/4 p1, 0x1

    return p1

    :cond_44
    :goto_44
    return v0
.end method

.method public final z(II)Lvd/h;
    .registers 14

    sget v0, Lvd/b;->b:I

    if-ne p2, v0, :cond_8

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result p2

    :cond_8
    if-ltz p1, :cond_a5

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v0

    const-string v1, "endIndex="

    if-gt p2, v0, :cond_85

    sub-int v0, p2, p1

    if-ltz v0, :cond_75

    if-nez p1, :cond_1f

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result v1

    if-ne p2, v1, :cond_1f

    return-object p0

    :cond_1f
    if-ne p1, p2, :cond_24

    sget-object p1, Lvd/h;->d:Lvd/h;

    return-object p1

    :cond_24
    invoke-static {p0, p1}, Lh3/k;->f(Lvd/f0;I)I

    move-result v1

    add-int/lit8 p2, p2, -0x1

    invoke-static {p0, p2}, Lh3/k;->f(Lvd/f0;I)I

    move-result p2

    add-int/lit8 v2, p2, 0x1

    iget-object v3, p0, Lvd/f0;->e:[[B

    array-length v4, v3

    invoke-static {v2, v4}, La8/d;->h(II)V

    invoke-static {v3, v1, v2}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[B

    array-length v4, v2

    mul-int/lit8 v4, v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x0

    iget-object v6, p0, Lvd/f0;->f:[I

    if-gt v1, p2, :cond_61

    move v8, v1

    const/4 v7, 0x0

    :goto_48
    aget v9, v6, v8

    sub-int/2addr v9, p1

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v9

    aput v9, v4, v7

    add-int/lit8 v9, v7, 0x1

    array-length v10, v2

    add-int/2addr v7, v10

    array-length v10, v3

    add-int/2addr v10, v8

    aget v10, v6, v10

    aput v10, v4, v7

    if-eq v8, p2, :cond_61

    add-int/lit8 v8, v8, 0x1

    move v7, v9

    goto :goto_48

    :cond_61
    if-nez v1, :cond_64

    goto :goto_68

    :cond_64
    add-int/lit8 v1, v1, -0x1

    aget v5, v6, v1

    :goto_68
    array-length p2, v2

    aget v0, v4, p2

    sub-int/2addr p1, v5

    add-int/2addr p1, v0

    aput p1, v4, p2

    new-instance p1, Lvd/f0;

    invoke-direct {p1, v2, v4}, Lvd/f0;-><init>([[B[I)V

    return-object p1

    :cond_75
    const-string v0, " < beginIndex="

    invoke-static {p2, v1, p1, v0}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_85
    const-string p1, " > length("

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lvd/f0;->p()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p2, 0x29

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_a5
    const-string p2, "beginIndex="

    const-string v0, " < 0"

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
