###### Class h3.k (h3.k)
.class public Lh3/k;
.super Ljava/lang/Object;

# interfaces
.implements Lh3/d;


# direct methods
.method public static a(Ljava/lang/Appendable;Ljava/lang/Object;Lpc/l;)V
    .registers 3

    if-eqz p2, :cond_c

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    return-void

    :cond_c
    if-nez p1, :cond_10

    const/4 p2, 0x1

    goto :goto_12

    :cond_10
    instance-of p2, p1, Ljava/lang/CharSequence;

    :goto_12
    if-eqz p2, :cond_1a

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    return-void

    :cond_1a
    instance-of p2, p1, Ljava/lang/Character;

    if-eqz p2, :cond_28

    check-cast p1, Ljava/lang/Character;

    invoke-virtual {p1}, Ljava/lang/Character;->charValue()C

    move-result p1

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    return-void

    :cond_28
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    return-void
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "TransportRuntime."

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Lsc/d;Luc/f;)I
    .registers 4

    invoke-virtual {p1}, Luc/f;->isEmpty()Z

    move-result v0

    iget v1, p1, Luc/d;->a:I

    if-nez v0, :cond_28

    iget p1, p1, Luc/d;->b:I

    const v0, 0x7fffffff

    if-ge p1, v0, :cond_16

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v1, p1}, Lsc/d;->t(II)I

    move-result p0

    return p0

    :cond_16
    const/high16 v0, -0x80000000

    if-le v1, v0, :cond_23

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1, p1}, Lsc/d;->t(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :cond_23
    invoke-virtual {p0}, Lsc/d;->r()I

    move-result p0

    return p0

    :cond_28
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot get random in empty range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final d(Lsc/d;Luc/i;)J
    .registers 11

    invoke-virtual {p1}, Luc/i;->isEmpty()Z

    move-result v0

    iget-wide v1, p1, Luc/g;->a:J

    if-nez v0, :cond_2d

    iget-wide v3, p1, Luc/g;->b:J

    const-wide v5, 0x7fffffffffffffffL

    const-wide/16 v7, 0x1

    cmp-long p1, v3, v5

    if-gez p1, :cond_1b

    add-long/2addr v3, v7

    invoke-virtual {p0, v1, v2, v3, v4}, Lsc/d;->w(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_1b
    const-wide/high16 v5, -0x8000000000000000L

    cmp-long p1, v1, v5

    if-lez p1, :cond_28

    sub-long/2addr v1, v7

    invoke-virtual {p0, v1, v2, v3, v4}, Lsc/d;->w(JJ)J

    move-result-wide p0

    add-long/2addr p0, v7

    return-wide p0

    :cond_28
    invoke-virtual {p0}, Lsc/d;->u()J

    move-result-wide p0

    return-wide p0

    :cond_2d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot get random in empty range: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static e(Lpc/a;Lic/c;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lzc/g1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lzc/g1;-><init>(Lpc/a;Lgc/d;)V

    sget-object p0, Lgc/g;->a:Lgc/g;

    invoke-static {p0, v0, p1}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final f(Lvd/f0;I)I
    .registers 6

    iget-object v0, p0, Lvd/f0;->f:[I

    add-int/lit8 p1, p1, 0x1

    iget-object p0, p0, Lvd/f0;->e:[[B

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    const/4 v1, 0x0

    :goto_a
    if-gt v1, p0, :cond_1c

    add-int v2, v1, p0

    ushr-int/lit8 v2, v2, 0x1

    aget v3, v0, v2

    if-ge v3, p1, :cond_17

    add-int/lit8 v1, v2, 0x1

    goto :goto_a

    :cond_17
    if-le v3, p1, :cond_1f

    add-int/lit8 p0, v2, -0x1

    goto :goto_a

    :cond_1c
    neg-int p0, v1

    add-int/lit8 v2, p0, -0x1

    :cond_1f
    if-ltz v2, :cond_22

    return v2

    :cond_22
    not-int p0, v2

    return p0
.end method

.method public static g(IIZ[[Lzb/e;)V
    .registers 12

    aget-object v0, p3, p0

    aget-object v1, v0, p1

    if-eqz v1, :cond_9

    iput-boolean p2, v1, Lzb/e;->a:Z

    return-void

    :cond_9
    new-instance v2, Lzb/e;

    array-length v6, p3

    new-instance v7, Lzb/f;

    sget-object p3, Lzb/g;->d:Lzb/g;

    sget-object v1, Lzb/d;->k:Lzb/d;

    invoke-direct {v7, p3, v1}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    move v4, p0

    move v5, p1

    move v3, p2

    invoke-direct/range {v2 .. v7}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v2, v0, v5

    return-void
.end method

.method public static h(II[[Lzb/e;)V
    .registers 15

    array-length v4, p2

    const/4 v6, -0x1

    const/4 v7, -0x1

    :goto_3
    const/4 v8, -0x1

    :goto_4
    add-int v2, v7, p0

    const/4 v9, 0x7

    if-ltz v2, :cond_7b

    if-ge v2, v4, :cond_7b

    add-int v3, v8, p1

    if-ltz v3, :cond_7b

    if-ge v3, v4, :cond_7b

    const/4 v0, 0x6

    if-ltz v8, :cond_1b

    if-ge v8, v9, :cond_1b

    if-eqz v7, :cond_2f

    if-ne v7, v0, :cond_1b

    goto :goto_2f

    :cond_1b
    if-ltz v7, :cond_24

    if-ge v7, v9, :cond_24

    if-eqz v8, :cond_2f

    if-ne v8, v0, :cond_24

    goto :goto_2f

    :cond_24
    const/4 v1, 0x2

    if-gt v1, v7, :cond_31

    const/4 v5, 0x5

    if-ge v7, v5, :cond_31

    if-gt v1, v8, :cond_31

    const/4 v1, 0x4

    if-gt v8, v1, :cond_31

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    goto :goto_32

    :cond_31
    const/4 v1, 0x0

    :goto_32
    sget-object v5, Lzb/d;->j:Lzb/d;

    if-nez v7, :cond_46

    if-nez v8, :cond_3b

    sget-object v5, Lzb/d;->a:Lzb/d;

    goto :goto_6a

    :cond_3b
    if-ne v8, v0, :cond_40

    sget-object v5, Lzb/d;->b:Lzb/d;

    goto :goto_6a

    :cond_40
    if-ne v8, v9, :cond_43

    goto :goto_6a

    :cond_43
    sget-object v5, Lzb/d;->c:Lzb/d;

    goto :goto_6a

    :cond_46
    if-ne v7, v0, :cond_58

    if-nez v8, :cond_4d

    sget-object v5, Lzb/d;->g:Lzb/d;

    goto :goto_6a

    :cond_4d
    if-ne v8, v0, :cond_52

    sget-object v5, Lzb/d;->h:Lzb/d;

    goto :goto_6a

    :cond_52
    if-ne v8, v9, :cond_55

    goto :goto_6a

    :cond_55
    sget-object v5, Lzb/d;->i:Lzb/d;

    goto :goto_6a

    :cond_58
    if-ne v7, v9, :cond_5b

    goto :goto_6a

    :cond_5b
    if-nez v8, :cond_60

    sget-object v5, Lzb/d;->d:Lzb/d;

    goto :goto_6a

    :cond_60
    if-ne v8, v0, :cond_65

    sget-object v5, Lzb/d;->e:Lzb/d;

    goto :goto_6a

    :cond_65
    if-ne v8, v9, :cond_68

    goto :goto_6a

    :cond_68
    sget-object v5, Lzb/d;->f:Lzb/d;

    :goto_6a
    aget-object v10, p2, v2

    move-object v0, v5

    new-instance v5, Lzb/f;

    sget-object v11, Lzb/g;->a:Lzb/g;

    invoke-direct {v5, v11, v0}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    new-instance v0, Lzb/e;

    invoke-direct/range {v0 .. v5}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v0, v10, v3

    :cond_7b
    if-eq v8, v9, :cond_80

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_80
    if-eq v7, v9, :cond_86

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_3

    :cond_86
    return-void
.end method
