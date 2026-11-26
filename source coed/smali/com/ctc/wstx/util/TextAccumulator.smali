###### Class com.ctc.wstx.util.TextAccumulator (com.ctc.wstx.util.TextAccumulator)
.class public final Lcom/ctc/wstx/util/TextAccumulator;
.super Ljava/lang/Object;


# instance fields
.field private mBuilder:Ljava/lang/StringBuilder;

.field private mText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_28

    iget-object v1, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    if-eqz v1, :cond_1e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v2, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_26

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_26
    iput-object p1, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    :cond_28
    return-void
.end method

.method public addText([CII)V
    .registers 6

    sub-int/2addr p3, p2

    if-lez p3, :cond_2c

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    if-eqz v0, :cond_1c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p3

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v1, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    goto :goto_27

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    if-nez v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    :cond_27
    :goto_27
    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2, p3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_2c
    return-void
.end method

.method public getAndClear()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    iput-object v1, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    return-object v0

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v1, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    return-object v0

    :cond_13
    const-string v0, ""

    return-object v0
.end method

.method public hasText()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mBuilder:Ljava/lang/StringBuilder;

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/util/TextAccumulator;->mText:Ljava/lang/String;

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    const/4 v0, 0x1

    return v0
.end method
