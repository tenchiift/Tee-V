###### Class ng.h (ng.h)
.class public final Lng/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:I

.field public h:I

.field public i:I

.field public j:Ljava/lang/String;

.field public transient k:Lfg/c;


# direct methods
.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lng/h;->g:I

    iput-object p2, p0, Lng/h;->b:Ljava/lang/String;

    iput p1, p0, Lng/h;->c:I

    iput p3, p0, Lng/h;->d:I

    iput-object p4, p0, Lng/h;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lfg/c;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lng/h;->g:I

    iget-object v0, p1, Lfg/c;->a:Ljava/lang/String;

    iput-object v0, p0, Lng/h;->b:Ljava/lang/String;

    iget-wide v0, p1, Lfg/c;->g:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lng/h;->c:I

    iget-wide v0, p1, Lfg/c;->h:J

    div-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lng/h;->d:I

    iget-object v0, p1, Lfg/c;->i:Ljava/lang/String;

    iput-object v0, p0, Lng/h;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lng/h;->e:Ljava/lang/String;

    iget v0, p1, Lfg/c;->j:I

    iput v0, p0, Lng/h;->h:I

    iget v0, p1, Lfg/c;->k:I

    iput v0, p0, Lng/h;->i:I

    iget-object v0, p1, Lfg/c;->l:Ljava/lang/String;

    iput-object v0, p0, Lng/h;->j:Ljava/lang/String;

    iput-object p1, p0, Lng/h;->k:Lfg/c;

    invoke-static {p0}, La4/b;->e(Lng/h;)V

    return-void
.end method


# virtual methods
.method public final A()Lfg/c;
    .registers 9

    iget-object v0, p0, Lng/h;->k:Lfg/c;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    new-instance v1, Lfg/c;

    iget v0, p0, Lng/h;->c:I

    int-to-long v2, v0

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    iget v0, p0, Lng/h;->d:I

    int-to-long v6, v0

    mul-long v4, v4, v6

    iget-object v6, p0, Lng/h;->a:Ljava/lang/String;

    invoke-direct/range {v1 .. v6}, Lfg/c;-><init>(JJLjava/lang/String;)V

    invoke-virtual {p0}, Lng/h;->k()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lfg/c;->a:Ljava/lang/String;

    iget v0, p0, Lng/h;->h:I

    iput v0, v1, Lfg/c;->j:I

    iget v0, p0, Lng/h;->i:I

    iput v0, v1, Lfg/c;->k:I

    iget-object v0, p0, Lng/h;->j:Ljava/lang/String;

    iput-object v0, v1, Lfg/c;->l:Ljava/lang/String;

    return-object v1
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 2

    invoke-static {p0, p1}, Lvh/c0;->d(Lng/h;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_72

    const-class v2, Lng/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_11

    goto/16 :goto_72

    :cond_11
    check-cast p1, Lng/h;

    invoke-virtual {p0}, Lng/h;->u()J

    move-result-wide v2

    invoke-virtual {p1}, Lng/h;->u()J

    move-result-wide v4

    cmp-long v6, v2, v4

    if-eqz v6, :cond_20

    return v1

    :cond_20
    iget v2, p0, Lng/h;->g:I

    iget v3, p1, Lng/h;->g:I

    if-eq v2, v3, :cond_3a

    const/4 v4, 0x6

    if-eq v2, v4, :cond_2d

    if-eqz v2, :cond_2d

    const/4 v2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    if-eq v3, v4, :cond_34

    if-eqz v3, :cond_34

    const/4 v3, 0x1

    goto :goto_35

    :cond_34
    const/4 v3, 0x0

    :goto_35
    if-nez v2, :cond_72

    if-eqz v3, :cond_3a

    goto :goto_72

    :cond_3a
    iget-object v2, p0, Lng/h;->b:Ljava/lang/String;

    iget-object v3, p1, Lng/h;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_45

    goto :goto_72

    :cond_45
    iget v2, p0, Lng/h;->h:I

    iget v3, p1, Lng/h;->h:I

    if-eq v2, v3, :cond_4c

    goto :goto_72

    :cond_4c
    iget v2, p0, Lng/h;->i:I

    iget v3, p1, Lng/h;->i:I

    if-eq v2, v3, :cond_53

    goto :goto_72

    :cond_53
    iget-object v2, p0, Lng/h;->j:Ljava/lang/String;

    if-nez v2, :cond_5c

    iget-object v3, p1, Lng/h;->j:Ljava/lang/String;

    if-eqz v3, :cond_5c

    goto :goto_72

    :cond_5c
    if-eqz v2, :cond_67

    iget-object v3, p1, Lng/h;->j:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    goto :goto_72

    :cond_67
    invoke-virtual {p0}, Lng/h;->q()I

    move-result v2

    invoke-virtual {p1}, Lng/h;->q()I

    move-result p1

    if-ne v2, p1, :cond_72

    return v0

    :cond_72
    :goto_72
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lng/h;->g:I

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lng/h;->b:Ljava/lang/String;

    if-nez v1, :cond_a

    const/4 v1, 0x0

    goto :goto_e

    :cond_a
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_e
    add-int/2addr v0, v1

    return v0
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lng/h;->f:Ljava/lang/String;

    if-nez v0, :cond_6

    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    :cond_6
    return-object v0
.end method

.method public final p()J
    .registers 5

    invoke-virtual {p0}, Lng/h;->v()J

    move-result-wide v0

    invoke-virtual {p0}, Lng/h;->u()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public final q()I
    .registers 3

    iget v0, p0, Lng/h;->d:I

    iget v1, p0, Lng/h;->c:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final r()Ljava/lang/String;
    .registers 5

    sget-boolean v0, Ljg/d;->a:Z

    if-eqz v0, :cond_9

    invoke-static {}, Ljg/d;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Lng/h;->f:Ljava/lang/String;

    if-nez v0, :cond_64

    iget v0, p0, Lng/h;->h:I

    const-string v1, ""

    if-eqz v0, :cond_29

    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lng/h;->h:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5e

    :cond_29
    iget v0, p0, Lng/h;->i:I

    if-eqz v0, :cond_43

    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lng/h;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5e

    :cond_43
    iget-object v0, p0, Lng/h;->j:Ljava/lang/String;

    if-eqz v0, :cond_61

    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lng/h;->j:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5e

    goto :goto_61

    :cond_5e
    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    goto :goto_64

    :cond_61
    :goto_61
    iget-object v0, p0, Lng/h;->b:Ljava/lang/String;

    return-object v0

    :cond_64
    :goto_64
    iget-object v1, p0, Lng/h;->j:Ljava/lang/String;

    if-eqz v1, :cond_77

    const-string v1, " \u2014 "

    invoke-static {v0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lng/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_77
    iget v1, p0, Lng/h;->h:I

    const-string v2, "  \u2116"

    if-lez v1, :cond_99

    iget v3, p0, Lng/h;->i:I

    if-lez v3, :cond_99

    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lng/h;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lng/h;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_99
    if-lez v1, :cond_a9

    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lng/h;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a9
    iget v1, p0, Lng/h;->i:I

    if-lez v1, :cond_ba

    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lng/h;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_ba
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lng/h;->k:Lfg/c;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lfg/c;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SHOW{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lng/h;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lng/h;->h:I

    if-gtz v1, :cond_21

    iget v1, p0, Lng/h;->i:I

    if-lez v1, :cond_3a

    :cond_21
    const-string v1, " "

    invoke-static {v0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lng/h;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lng/h;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3a
    iget-object v1, p0, Lng/h;->j:Ljava/lang/String;

    if-eqz v1, :cond_4d

    const-string v1, "-"

    invoke-static {v0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lng/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_4d
    const-string v1, " +"

    invoke-static {v0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lng/h;->q()I

    move-result v1

    div-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "m"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()J
    .registers 5

    iget v0, p0, Lng/h;->c:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public final v()J
    .registers 5

    iget v0, p0, Lng/h;->d:I

    int-to-long v0, v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    return-wide v0
.end method

.method public final x()Z
    .registers 3

    iget v0, p0, Lng/h;->g:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method
