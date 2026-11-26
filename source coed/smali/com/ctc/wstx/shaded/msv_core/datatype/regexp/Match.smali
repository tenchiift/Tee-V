###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.Match (com.ctc.wstx.shaded.msv_core.datatype.regexp.Match)
.class final Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field beginpos:[I

.field charSource:[C

.field ciSource:Ljava/text/CharacterIterator;

.field endpos:[I

.field nofgroups:I

.field strSource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->charSource:[C

    return-void
.end method


# virtual methods
.method public declared-synchronized clone()Ljava/lang/Object;
    .registers 4

    monitor-enter p0

    :try_start_1
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;-><init>()V

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-lez v1, :cond_34

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setNumberOfGroups(I)V

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    if-eqz v1, :cond_17

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setSource(Ljava/text/CharacterIterator;)V

    goto :goto_17

    :catchall_15
    move-exception v0

    goto :goto_36

    :cond_17
    :goto_17
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    if-eqz v1, :cond_1e

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setSource(Ljava/lang/String;)V

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-ge v1, v2, :cond_34

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getBeginning(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setBeginning(II)V

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->getEnd(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->setEnd(II)V
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_15

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_34
    monitor-exit p0

    return-object v0

    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_15

    throw v0
.end method

.method public getBeginning(I)I
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    if-eqz v0, :cond_2b

    if-ltz p1, :cond_d

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-le v1, p1, :cond_d

    aget p1, v0, p1

    return p1

    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The parameter must be less than "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "A result is not set."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getCapturedText(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    if-eqz v0, :cond_50

    if-ltz p1, :cond_32

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-le v1, p1, :cond_32

    aget v0, v0, p1

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    aget p1, v1, p1

    if-ltz v0, :cond_30

    if-gez p1, :cond_15

    goto :goto_30

    :cond_15
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    if-eqz v1, :cond_1e

    invoke-static {v1, v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/REUtil;->substring(Ljava/text/CharacterIterator;II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    if-eqz v1, :cond_27

    invoke-virtual {v1, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->charSource:[C

    sub-int/2addr p1, v0

    invoke-direct {v1, v2, v0, p1}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    :cond_30
    :goto_30
    const/4 p1, 0x0

    return-object p1

    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The parameter must be less than "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_50
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "match() has never been called."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getEnd(I)I
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    if-eqz v0, :cond_2b

    if-ltz p1, :cond_d

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-le v1, p1, :cond_d

    aget p1, v0, p1

    return p1

    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The parameter must be less than "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "A result is not set."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getNumberOfGroups()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-lez v0, :cond_5

    return v0

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A result is not set."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setBeginning(II)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    aput p2, v0, p1

    return-void
.end method

.method public setEnd(II)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    aput p2, v0, p1

    return-void
.end method

.method public setNumberOfGroups(I)V
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->nofgroups:I

    if-lez v0, :cond_c

    if-lt v0, p1, :cond_c

    mul-int/lit8 v1, p1, 0x2

    if-ge v1, v0, :cond_14

    :cond_c
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    :cond_14
    const/4 v0, 0x0

    :goto_15
    if-ge v0, p1, :cond_23

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->beginpos:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->endpos:[I

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_23
    return-void
.end method

.method public setSource(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->charSource:[C

    return-void
.end method

.method public setSource(Ljava/text/CharacterIterator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->charSource:[C

    return-void
.end method

.method public setSource([C)V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->ciSource:Ljava/text/CharacterIterator;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->strSource:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Match;->charSource:[C

    return-void
.end method
