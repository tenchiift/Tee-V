###### Class com.ctc.wstx.util.ElementId (com.ctc.wstx.util.ElementId)
.class public final Lcom/ctc/wstx/util/ElementId;
.super Ljava/lang/Object;


# instance fields
.field private mAttrName:Lcom/ctc/wstx/util/PrefixedName;

.field private mDefined:Z

.field private mElemName:Lcom/ctc/wstx/util/PrefixedName;

.field private final mIdValue:Ljava/lang/String;

.field private mLocation:Ljavax/xml/stream/Location;

.field private mNextColl:Lcom/ctc/wstx/util/ElementId;

.field private mNextUndefined:Lcom/ctc/wstx/util/ElementId;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljavax/xml/stream/Location;ZLcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/util/ElementId;->mLocation:Ljavax/xml/stream/Location;

    iput-boolean p3, p0, Lcom/ctc/wstx/util/ElementId;->mDefined:Z

    iput-object p4, p0, Lcom/ctc/wstx/util/ElementId;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    iput-object p5, p0, Lcom/ctc/wstx/util/ElementId;->mAttrName:Lcom/ctc/wstx/util/PrefixedName;

    return-void
.end method


# virtual methods
.method public getAttrName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mAttrName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public getElemName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mElemName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    return-object v0
.end method

.method public getLocation()Ljavax/xml/stream/Location;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mLocation:Ljavax/xml/stream/Location;

    return-object v0
.end method

.method public idMatches(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public idMatches([CII)Z
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p3, :cond_a

    return v1

    :cond_a
    aget-char v0, p1, p2

    iget-object v2, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v0, v2, :cond_15

    return v1

    :cond_15
    add-int/2addr p3, p2

    const/4 v0, 0x1

    const/4 v2, 0x1

    :goto_18
    add-int/2addr p2, v0

    if-ge p2, p3, :cond_29

    aget-char v3, p1, p2

    iget-object v4, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_26

    return v1

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_29
    return v0
.end method

.method public isDefined()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/util/ElementId;->mDefined:Z

    return v0
.end method

.method public linkUndefined(Lcom/ctc/wstx/util/ElementId;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mNextUndefined:Lcom/ctc/wstx/util/ElementId;

    if-nez v0, :cond_7

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementId;->mNextUndefined:Lcom/ctc/wstx/util/ElementId;

    return-void

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ElementId \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\' already had net undefined set (\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/util/ElementId;->mNextUndefined:Lcom/ctc/wstx/util/ElementId;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\')"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public markDefined(Ljavax/xml/stream/Location;)V
    .registers 3

    iget-boolean v0, p0, Lcom/ctc/wstx/util/ElementId;->mDefined:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/util/ElementId;->mDefined:Z

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementId;->mLocation:Ljavax/xml/stream/Location;

    return-void

    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_INTERNAL:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public nextColliding()Lcom/ctc/wstx/util/ElementId;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mNextColl:Lcom/ctc/wstx/util/ElementId;

    return-object v0
.end method

.method public nextUndefined()Lcom/ctc/wstx/util/ElementId;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mNextUndefined:Lcom/ctc/wstx/util/ElementId;

    return-object v0
.end method

.method public setNextColliding(Lcom/ctc/wstx/util/ElementId;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementId;->mNextColl:Lcom/ctc/wstx/util/ElementId;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementId;->mIdValue:Ljava/lang/String;

    return-object v0
.end method
