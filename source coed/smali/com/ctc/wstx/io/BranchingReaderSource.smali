###### Class com.ctc.wstx.io.BranchingReaderSource (com.ctc.wstx.io.BranchingReaderSource)
.class public final Lcom/ctc/wstx/io/BranchingReaderSource;
.super Lcom/ctc/wstx/io/ReaderSource;


# instance fields
.field mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

.field mBranchStartOffset:I

.field mConvertLFs:Z

.field mGotCR:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)V
    .registers 14

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/io/ReaderSource;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Z)V

    const/4 p1, 0x0

    iput-object p1, v0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    const/4 p1, 0x0

    iput p1, v0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    iput-boolean p1, v0, Lcom/ctc/wstx/io/BranchingReaderSource;->mConvertLFs:Z

    iput-boolean p1, v0, Lcom/ctc/wstx/io/BranchingReaderSource;->mGotCR:Z

    return-void
.end method

.method private appendBranched(II)V
    .registers 10

    iget-boolean v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mConvertLFs:Z

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    iget-object v1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegment()[C

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v2}, Lcom/ctc/wstx/util/TextBuffer;->getCurrentSegmentSize()I

    move-result v2

    iget-boolean v3, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mGotCR:Z

    const/16 v4, 0xa

    if-eqz v3, :cond_1e

    aget-char v3, v0, p1

    if-ne v3, v4, :cond_1e

    add-int/lit8 p1, p1, 0x1

    :cond_1e
    :goto_1e
    if-ge p1, p2, :cond_48

    add-int/lit8 v3, p1, 0x1

    aget-char v5, v0, p1

    const/16 v6, 0xd

    if-ne v5, v6, :cond_36

    if-ge v3, p2, :cond_31

    aget-char v5, v0, v3

    if-ne v5, v4, :cond_34

    add-int/lit8 v3, p1, 0x2

    goto :goto_34

    :cond_31
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mGotCR:Z

    :cond_34
    :goto_34
    const/16 v5, 0xa

    :cond_36
    move p1, v3

    add-int/lit8 v3, v2, 0x1

    aput-char v5, v1, v2

    array-length v2, v1

    if-lt v3, v2, :cond_46

    iget-object v1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/util/TextBuffer;->finishCurrentSegment()[C

    move-result-object v1

    const/4 v2, 0x0

    goto :goto_1e

    :cond_46
    move v2, v3

    goto :goto_1e

    :cond_48
    iget-object p1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/util/TextBuffer;->setCurrentLength(I)V

    return-void

    :cond_4e
    iget-object v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mBuffer:[C

    sub-int/2addr p2, p1

    invoke-virtual {v0, v1, p1, p2}, Lcom/ctc/wstx/util/TextBuffer;->append([CII)V

    return-void
.end method


# virtual methods
.method public endBranch(I)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    if-le p1, v0, :cond_b

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/io/BranchingReaderSource;->appendBranched(II)V

    :cond_b
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    :cond_e
    return-void
.end method

.method public readInto(Lcom/ctc/wstx/io/WstxInputData;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    iget v1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    if-le v0, v1, :cond_d

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/io/BranchingReaderSource;->appendBranched(II)V

    :cond_d
    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    :cond_10
    invoke-super {p0, p1}, Lcom/ctc/wstx/io/ReaderSource;->readInto(Lcom/ctc/wstx/io/WstxInputData;)I

    move-result p1

    return p1
.end method

.method public readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    if-eqz v0, :cond_15

    iget v0, p1, Lcom/ctc/wstx/io/WstxInputData;->mInputPtr:I

    iget v1, p0, Lcom/ctc/wstx/io/BaseInputSource;->mInputLast:I

    sub-int/2addr v1, v0

    if-lez v1, :cond_15

    iget v1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    if-le v0, v1, :cond_12

    invoke-direct {p0, v1, v0}, Lcom/ctc/wstx/io/BranchingReaderSource;->appendBranched(II)V

    :cond_12
    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    :cond_15
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/io/ReaderSource;->readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z

    move-result p1

    return p1
.end method

.method public startBranch(Lcom/ctc/wstx/util/TextBuffer;IZ)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchBuffer:Lcom/ctc/wstx/util/TextBuffer;

    iput p2, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mBranchStartOffset:I

    iput-boolean p3, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mConvertLFs:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/io/BranchingReaderSource;->mGotCR:Z

    return-void
.end method
