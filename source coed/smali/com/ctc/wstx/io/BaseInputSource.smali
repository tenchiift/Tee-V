###### Class com.ctc.wstx.io.BaseInputSource (com.ctc.wstx.io.BaseInputSource)
.class public abstract Lcom/ctc/wstx/io/BaseInputSource;
.super Lcom/ctc/wstx/io/WstxInputSource;


# instance fields
.field protected mBuffer:[C

.field protected mInputLast:I

.field transient mParentLocation:Lcom/ctc/wstx/io/WstxInputLocation;

.field final mPublicId:Ljava/lang/String;

.field mSavedInputProcessed:J

.field mSavedInputPtr:I

.field mSavedInputRow:I

.field mSavedInputRowStart:I

.field mSystemId:Lcom/ctc/wstx/io/SystemId;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/io/WstxInputSource;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputProcessed:J

    const/4 p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRow:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRowStart:I

    iput p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputPtr:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mParentLocation:Lcom/ctc/wstx/io/WstxInputLocation;

    iput-object p4, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    iput-object p3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mPublicId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract doInitInputLocation(Lcom/ctc/wstx/io/WstxInputData;)V
.end method

.method public abstract fromInternalEntity()Z
.end method

.method public final getLocation()Lcom/ctc/wstx/io/WstxInputLocation;
    .registers 6

    iget-wide v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputProcessed:J

    iget v2, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputPtr:I

    int-to-long v3, v2

    add-long/2addr v0, v3

    const-wide/16 v3, 0x1

    sub-long/2addr v0, v3

    iget v3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRow:I

    iget v4, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRowStart:I

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v0, v1, v3, v2}, Lcom/ctc/wstx/io/BaseInputSource;->getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    return-object v0
.end method

.method public final getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;
    .registers 14

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mParent:Lcom/ctc/wstx/io/WstxInputSource;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    :goto_5
    move-object v2, v0

    goto :goto_18

    :cond_7
    iget-object v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mParentLocation:Lcom/ctc/wstx/io/WstxInputLocation;

    if-nez v1, :cond_11

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mParentLocation:Lcom/ctc/wstx/io/WstxInputLocation;

    :cond_11
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mParent:Lcom/ctc/wstx/io/WstxInputSource;

    invoke-virtual {v0}, Lcom/ctc/wstx/io/WstxInputSource;->getLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v0

    goto :goto_5

    :goto_18
    new-instance v1, Lcom/ctc/wstx/io/WstxInputLocation;

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseInputSource;->getPublicId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/io/BaseInputSource;->getSystemId()Ljava/lang/String;

    move-result-object v4

    move-wide v5, p1

    move v7, p3

    move v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Ljava/lang/String;JII)V

    return-object v1
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getSource()Ljava/net/URL;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/io/SystemId;->asURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/ctc/wstx/io/SystemId;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public overrideSource(Ljava/net/URL;)V
    .registers 2

    invoke-static {p1}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    return-void
.end method

.method public abstract readInto(Lcom/ctc/wstx/io/WstxInputData;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public restoreContext(Lcom/ctc/wstx/io/WstxInputData;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iput-object v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputPtr:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget-wide v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputProcessed:J

    iput-wide v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRow:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRowStart:I

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public saveContext(Lcom/ctc/wstx/io/WstxInputData;)V
    .registers 4

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputPtr:I

    iget-wide v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iput-wide v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputProcessed:J

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iput v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRow:I

    iget p1, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    iput p1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mSavedInputRowStart:I

    return-void
.end method
