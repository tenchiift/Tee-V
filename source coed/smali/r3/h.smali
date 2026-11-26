###### Class r3.h (r3.h)
.class public final Lr3/h;
.super Lr3/a;


# instance fields
.field public final a:Ljava/lang/Integer;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    invoke-direct {p0}, Lr3/a;-><init>()V

    iput-object p1, p0, Lr3/h;->a:Ljava/lang/Integer;

    iput-object p2, p0, Lr3/h;->b:Ljava/lang/String;

    iput-object p3, p0, Lr3/h;->c:Ljava/lang/String;

    iput-object p4, p0, Lr3/h;->d:Ljava/lang/String;

    iput-object p5, p0, Lr3/h;->e:Ljava/lang/String;

    iput-object p6, p0, Lr3/h;->f:Ljava/lang/String;

    iput-object p7, p0, Lr3/h;->g:Ljava/lang/String;

    iput-object p8, p0, Lr3/h;->h:Ljava/lang/String;

    iput-object p9, p0, Lr3/h;->i:Ljava/lang/String;

    iput-object p10, p0, Lr3/h;->j:Ljava/lang/String;

    iput-object p11, p0, Lr3/h;->k:Ljava/lang/String;

    iput-object p12, p0, Lr3/h;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->l:Ljava/lang/String;

    return-object v0
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p0, :cond_4

    goto/16 :goto_106

    :cond_4
    instance-of v0, p1, Lr3/a;

    if-eqz v0, :cond_108

    check-cast p1, Lr3/a;

    iget-object v0, p0, Lr3/h;->a:Ljava/lang/Integer;

    if-nez v0, :cond_15

    invoke-virtual {p1}, Lr3/a;->l()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_1f

    :cond_15
    invoke-virtual {p1}, Lr3/a;->l()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_1f
    iget-object v0, p0, Lr3/h;->b:Ljava/lang/String;

    if-nez v0, :cond_2a

    invoke-virtual {p1}, Lr3/a;->i()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_34

    :cond_2a
    invoke-virtual {p1}, Lr3/a;->i()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_34
    iget-object v0, p0, Lr3/h;->c:Ljava/lang/String;

    if-nez v0, :cond_3f

    invoke-virtual {p1}, Lr3/a;->e()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_49

    :cond_3f
    invoke-virtual {p1}, Lr3/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_49
    iget-object v0, p0, Lr3/h;->d:Ljava/lang/String;

    if-nez v0, :cond_54

    invoke-virtual {p1}, Lr3/a;->c()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_5e

    :cond_54
    invoke-virtual {p1}, Lr3/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_5e
    iget-object v0, p0, Lr3/h;->e:Ljava/lang/String;

    if-nez v0, :cond_69

    invoke-virtual {p1}, Lr3/a;->k()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_73

    :cond_69
    invoke-virtual {p1}, Lr3/a;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_73
    iget-object v0, p0, Lr3/h;->f:Ljava/lang/String;

    if-nez v0, :cond_7e

    invoke-virtual {p1}, Lr3/a;->j()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_88

    :cond_7e
    invoke-virtual {p1}, Lr3/a;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_88
    iget-object v0, p0, Lr3/h;->g:Ljava/lang/String;

    if-nez v0, :cond_93

    invoke-virtual {p1}, Lr3/a;->g()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_9d

    :cond_93
    invoke-virtual {p1}, Lr3/a;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_9d
    iget-object v0, p0, Lr3/h;->h:Ljava/lang/String;

    if-nez v0, :cond_a8

    invoke-virtual {p1}, Lr3/a;->d()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_b2

    :cond_a8
    invoke-virtual {p1}, Lr3/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_b2
    iget-object v0, p0, Lr3/h;->i:Ljava/lang/String;

    if-nez v0, :cond_bd

    invoke-virtual {p1}, Lr3/a;->f()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_c7

    :cond_bd
    invoke-virtual {p1}, Lr3/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_c7
    iget-object v0, p0, Lr3/h;->j:Ljava/lang/String;

    if-nez v0, :cond_d2

    invoke-virtual {p1}, Lr3/a;->b()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_dc

    :cond_d2
    invoke-virtual {p1}, Lr3/a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_dc
    iget-object v0, p0, Lr3/h;->k:Ljava/lang/String;

    if-nez v0, :cond_e7

    invoke-virtual {p1}, Lr3/a;->h()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_108

    goto :goto_f1

    :cond_e7
    invoke-virtual {p1}, Lr3/a;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_108

    :goto_f1
    iget-object v0, p0, Lr3/h;->l:Ljava/lang/String;

    if-nez v0, :cond_fc

    invoke-virtual {p1}, Lr3/a;->a()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_108

    goto :goto_106

    :cond_fc
    invoke-virtual {p1}, Lr3/a;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_108

    :goto_106
    const/4 p1, 0x1

    return p1

    :cond_108
    const/4 p1, 0x0

    return p1
.end method

.method public final f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final hashCode()I
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Lr3/h;->a:Ljava/lang/Integer;

    if-nez v1, :cond_7

    const/4 v1, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v1}, Ljava/lang/Integer;->hashCode()I

    move-result v1

    :goto_b
    const v2, 0xf4243

    xor-int/2addr v1, v2

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->b:Ljava/lang/String;

    if-nez v3, :cond_17

    const/4 v3, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_1b
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->c:Ljava/lang/String;

    if-nez v3, :cond_24

    const/4 v3, 0x0

    goto :goto_28

    :cond_24
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_28
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->d:Ljava/lang/String;

    if-nez v3, :cond_31

    const/4 v3, 0x0

    goto :goto_35

    :cond_31
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_35
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->e:Ljava/lang/String;

    if-nez v3, :cond_3e

    const/4 v3, 0x0

    goto :goto_42

    :cond_3e
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_42
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->f:Ljava/lang/String;

    if-nez v3, :cond_4b

    const/4 v3, 0x0

    goto :goto_4f

    :cond_4b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_4f
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->g:Ljava/lang/String;

    if-nez v3, :cond_58

    const/4 v3, 0x0

    goto :goto_5c

    :cond_58
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_5c
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->h:Ljava/lang/String;

    if-nez v3, :cond_65

    const/4 v3, 0x0

    goto :goto_69

    :cond_65
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_69
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->i:Ljava/lang/String;

    if-nez v3, :cond_72

    const/4 v3, 0x0

    goto :goto_76

    :cond_72
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_76
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->j:Ljava/lang/String;

    if-nez v3, :cond_7f

    const/4 v3, 0x0

    goto :goto_83

    :cond_7f
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_83
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v3, p0, Lr3/h;->k:Ljava/lang/String;

    if-nez v3, :cond_8c

    const/4 v3, 0x0

    goto :goto_90

    :cond_8c
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    :goto_90
    xor-int/2addr v1, v3

    mul-int v1, v1, v2

    iget-object v2, p0, Lr3/h;->l:Ljava/lang/String;

    if-nez v2, :cond_98

    goto :goto_9c

    :cond_98
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_9c
    xor-int/2addr v0, v1

    return v0
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lr3/h;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lr3/h;->a:Ljava/lang/Integer;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AndroidClientInfo{sdkVersion="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lr3/h;->a:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", model="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", hardware="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", product="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", osBuild="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", manufacturer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", fingerprint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", locale="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", country="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mccMnc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", applicationBuild="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lr3/h;->l:Ljava/lang/String;

    const-string v2, "}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
