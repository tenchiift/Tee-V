###### Class com.ctc.wstx.io.CharArraySource (com.ctc.wstx.io.CharArraySource)
.class public final Lcom/ctc/wstx/io/CharArraySource;
.super Lcom/ctc/wstx/io/BaseInputSource;


# instance fields
.field final mContentStart:Ljavax/xml/stream/Location;

.field mOffset:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;[CIILjavax/xml/stream/Location;Lcom/ctc/wstx/io/SystemId;)V
    .registers 9

    invoke-interface {p6}, Ljavax/xml/stream/Location;->getPublicId()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, p7}, Lcom/ctc/wstx/io/BaseInputSource;-><init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V

    iput-object p3, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iput p4, p0, Lcom/ctc/wstx/io/CharArraySource;->mOffset:I

    add-int/2addr p4, p5

    iput p4, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iput-object p6, p0, Lcom/ctc/wstx/io/CharArraySource;->mContentStart:Ljavax/xml/stream/Location;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    return-void
.end method

.method public closeCompletely()V
    .registers 1

    invoke-virtual {p0}, Lcom/ctc/wstx/io/CharArraySource;->close()V

    return-void
.end method

.method public doInitInputLocation(Lcom/ctc/wstx/io/WstxInputData;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/io/CharArraySource;->mContentStart:Ljavax/xml/stream/Location;

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getCharacterOffset()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputProcessed:J

    iget-object v0, p0, Lcom/ctc/wstx/io/CharArraySource;->mContentStart:Ljavax/xml/stream/Location;

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getLineNumber()I

    move-result v0

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRow:I

    iget-object v0, p0, Lcom/ctc/wstx/io/CharArraySource;->mContentStart:Ljavax/xml/stream/Location;

    invoke-interface {v0}, Ljavax/xml/stream/Location;->getColumnNumber()I

    move-result v0

    neg-int v0, v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mCurrInputRowStart:I

    return-void
.end method

.method public fromInternalEntity()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public readInto(Lcom/ctc/wstx/io/WstxInputData;)I
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget v2, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iget v3, p0, Lcom/ctc/wstx/io/CharArraySource;->mOffset:I

    sub-int v4, v2, v3

    const/4 v5, 0x1

    if-ge v4, v5, :cond_10

    return v1

    :cond_10
    iput-object v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputBuffer:[C

    iput v3, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iput v2, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    iput v2, p0, Lcom/ctc/wstx/io/CharArraySource;->mOffset:I

    return v4
.end method

.method public readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z
    .registers 6

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputEnd:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_16

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iget v1, p0, Lcom/ctc/wstx/io/CharArraySource;->mOffset:I

    sub-int/2addr v0, v1

    if-lt v0, p2, :cond_16

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/CharArraySource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result p1

    if-lez p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    return v2
.end method
