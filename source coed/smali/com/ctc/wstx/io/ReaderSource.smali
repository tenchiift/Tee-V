###### Class com.ctc.wstx.io.ReaderSource (com.ctc.wstx.io.ReaderSource)
.class public Lcom/ctc/wstx/io/ReaderSource;
.super Lcom/ctc/wstx/io/BaseInputSource;


# instance fields
.field final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field final mDoRealClose:Z

.field mInputProcessed:I

.field mInputRow:I

.field mInputRowStart:I

.field protected mReader:Ljava/io/Reader;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)V
    .registers 8

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/ctc/wstx/io/BaseInputSource;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputProcessed:I

    const/4 p3, 0x1

    iput p3, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRow:I

    iput p2, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRowStart:I

    iput-object p1, p0, Lcom/ctc/wstx/io/ReaderSource;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    iput-object p6, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    iput-boolean p7, p0, Lcom/ctc/wstx/io/ReaderSource;->mDoRealClose:Z

    invoke-virtual {p1}, Lcom/ctc/wstx/api/ReaderConfig;->getInputBufferLength()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullCBuffer(I)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    return-void
.end method

.method private closeAndRecycle(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iput-object v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iget-object v2, p0, Lcom/ctc/wstx/io/ReaderSource;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v2, v0}, Lcom/ctc/wstx/api/ReaderConfig;->freeFullCBuffer([C)V

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    if-eqz v0, :cond_22

    instance-of v2, v0, Lcom/ctc/wstx/io/BaseReader;

    if-eqz v2, :cond_19

    check-cast v0, Lcom/ctc/wstx/io/BaseReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/BaseReader;->freeBuffers()V

    :cond_19
    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    iput-object v1, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    invoke-virtual {p1}, Ljava/io/Reader;->close()V

    :cond_22
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mDoRealClose:Z

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/ReaderSource;->closeAndRecycle(Z)V

    :cond_9
    return-void
.end method

.method public closeCompletely()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/ReaderSource;->closeAndRecycle(Z)V

    :cond_8
    return-void
.end method

.method public doInitInputLocation(Lcom/ctc/wstx/io/WstxInputData;)V
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputProcessed:I

    int-to-long v0, v0

    iput-wide v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRow:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRowStart:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public fromInternalEntity()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public readInto(Lcom/ctc/wstx/io/WstxInputData;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v2, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    array-length v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_47

    iput v4, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    if-eqz v0, :cond_1a

    return v1

    :cond_1a
    new-instance p1, Lcom/ctc/wstx/exc/WstxException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reader (of type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") returned 0 characters, even when asked to read up to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseInputSource;->getLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw p1

    :cond_47
    iget-object v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iput-object v1, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iput v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    return v0
.end method

.method public readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget v2, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    sub-int/2addr v3, v2

    iget-wide v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    int-to-long v6, v2

    add-long/2addr v4, v6

    iput-wide v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    sub-int/2addr v4, v2

    iput v4, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    if-lez v3, :cond_1c

    invoke-static {v0, v2, v0, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr p2, v3

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iput-object v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iput v1, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    :goto_24
    const/4 v0, 0x1

    if-lez p2, :cond_67

    iget-object v2, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    array-length v4, v2

    sub-int/2addr v4, v3

    iget-object v5, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    invoke-virtual {v5, v2, v3, v4}, Ljava/io/Reader;->read([CII)I

    move-result v2

    if-ge v2, v0, :cond_64

    if-eqz v2, :cond_3a

    iput v3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput v3, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    return v1

    :cond_3a
    new-instance p1, Lcom/ctc/wstx/exc/WstxException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Reader (of type "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/io/ReaderSource;->mReader:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") returned 0 characters, even when asked to read up to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseInputSource;->getLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw p1

    :cond_64
    add-int/2addr v3, v2

    sub-int/2addr p2, v2

    goto :goto_24

    :cond_67
    iput v3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput v3, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    return v0
.end method

.method public setInputOffsets(III)V
    .registers 4

    iput p1, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputProcessed:I

    iput p2, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRow:I

    iput p3, p0, Lcom/ctc/wstx/io/ReaderSource;->mInputRowStart:I

    return-void
.end method
