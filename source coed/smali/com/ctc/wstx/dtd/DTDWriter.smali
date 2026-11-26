###### Class com.ctc.wstx.dtd.DTDWriter (com.ctc.wstx.dtd.DTDWriter)
.class final Lcom/ctc/wstx/dtd/DTDWriter;
.super Ljava/lang/Object;


# instance fields
.field mFlattenStart:I

.field final mIncludeComments:Z

.field final mIncludeConditionals:Z

.field final mIncludePEs:Z

.field mIsFlattening:I

.field final mWriter:Ljava/io/Writer;


# direct methods
.method public constructor <init>(Ljava/io/Writer;ZZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mWriter:Ljava/io/Writer;

    iput-boolean p2, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludeComments:Z

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludeConditionals:Z

    iput-boolean p4, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludePEs:Z

    const/4 p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    return-void
.end method


# virtual methods
.method public disableOutput()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    return-void
.end method

.method public enableOutput(I)V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    iput p1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    return-void
.end method

.method public flush([CI)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    if-ge v0, p2, :cond_19

    iget v1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    if-lez v1, :cond_17

    :try_start_8
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mWriter:Ljava/io/Writer;

    sub-int v2, p2, v0

    invoke-virtual {v1, p1, v0, v2}, Ljava/io/Writer;->write([CII)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_f} :catch_10

    goto :goto_17

    :catch_10
    move-exception p1

    new-instance p2, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {p2, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw p2

    :cond_17
    :goto_17
    iput p2, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    :cond_19
    return-void
.end method

.method public getFlattenStart()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    return v0
.end method

.method public includeComments()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludeComments:Z

    return v0
.end method

.method public includeConditionals()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludeConditionals:Z

    return v0
.end method

.method public includeParamEntities()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIncludePEs:Z

    return v0
.end method

.method public output(C)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    if-lez v0, :cond_11

    :try_start_4
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mWriter:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(I)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_11
    return-void
.end method

.method public output(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mIsFlattening:I

    if-lez v0, :cond_11

    :try_start_4
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mWriter:Ljava/io/Writer;

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0

    :cond_11
    return-void
.end method

.method public setFlattenStart(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/dtd/DTDWriter;->mFlattenStart:I

    return-void
.end method
