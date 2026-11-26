###### Class com.ctc.wstx.util.TextBuffer (com.ctc.wstx.util.TextBuffer)
.class public final Lcom/ctc/wstx/util/TextBuffer;
.super Ljava/lang/Object;


# static fields
.field static final DEF_INITIAL_BUFFER_SIZE:I = 0x1f4

.field static final INT_SPACE:I = 0x20

.field public static final MAX_INDENT_SPACES:I = 0x20

.field public static final MAX_INDENT_TABS:I = 0x8

.field static final MAX_SEGMENT_LENGTH:I = 0x40000

.field private static final sIndSpaces:Ljava/lang/String; = "\n                                 "

.field private static final sIndSpacesArray:[C

.field private static final sIndSpacesStrings:[Ljava/lang/String;

.field private static final sIndTabs:Ljava/lang/String; = "\n\t\t\t\t\t\t\t\t\t"

.field private static final sIndTabsArray:[C

.field private static final sIndTabsStrings:[Ljava/lang/String;


# instance fields
.field private final mConfig:Lcom/ctc/wstx/api/ReaderConfig;

.field private mCurrentSegment:[C

.field private mCurrentSize:I

.field private mHasSegments:Z

.field private mInputBuffer:[C

.field private mInputLen:I

.field private mInputStart:I

.field private mResultArray:[C

.field private mResultString:Ljava/lang/String;

.field private mSegmentSize:I

.field private mSegments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[C>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\n                                 "

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/util/TextBuffer;->sIndSpacesArray:[C

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/ctc/wstx/util/TextBuffer;->sIndSpacesStrings:[Ljava/lang/String;

    const-string v0, "\n\t\t\t\t\t\t\t\t\t"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/util/TextBuffer;->sIndTabsArray:[C

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/ctc/wstx/util/TextBuffer;->sIndTabsStrings:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/ctc/wstx/api/ReaderConfig;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    return-void
.end method

.method private final allocBuffer(I)[C
    .registers 3

    const/16 v0, 0x1f4

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->allocMediumCBuffer(I)[C

    move-result-object v0

    if-eqz v0, :cond_11

    return-object v0

    :cond_11
    new-array p1, p1, [C

    return-object p1
.end method

.method private buildResultArray()[C
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    return-object v0

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_20

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    if-ge v3, v1, :cond_18

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->getEmptyCharArray()[C

    move-result-object v0

    return-object v0

    :cond_18
    new-array v1, v3, [C

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    invoke-static {v4, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :cond_20
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v0

    if-ge v0, v1, :cond_2b

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->getEmptyCharArray()[C

    move-result-object v0

    return-object v0

    :cond_2b
    new-array v0, v0, [C

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v1, :cond_49

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_37
    if-ge v3, v1, :cond_4a

    iget-object v5, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [C

    array-length v6, v5

    invoke-static {v5, v2, v0, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    :cond_49
    const/4 v4, 0x0

    :cond_4a
    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-static {v1, v2, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private calcNewSize(I)I
    .registers 3

    const/16 v0, 0x1f40

    if-ge p1, v0, :cond_6

    move v0, p1

    goto :goto_8

    :cond_6
    shr-int/lit8 v0, p1, 0x1

    :goto_8
    add-int/2addr p1, v0

    const/high16 v0, 0x40000

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private final clearSegments()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public static createRecyclableBuffer(Lcom/ctc/wstx/api/ReaderConfig;)Lcom/ctc/wstx/util/TextBuffer;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/util/TextBuffer;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/util/TextBuffer;-><init>(Lcom/ctc/wstx/api/ReaderConfig;)V

    return-object v0
.end method

.method public static createTemporaryBuffer()Lcom/ctc/wstx/util/TextBuffer;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/util/TextBuffer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/util/TextBuffer;-><init>(Lcom/ctc/wstx/api/ReaderConfig;)V

    return-object v0
.end method

.method private expand(I)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->calcNewSize(I)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [C

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    return-void
.end method


# virtual methods
.method public append(C)V
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_9

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->unshare(I)V

    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    array-length v2, v0

    if-lt v1, v2, :cond_1b

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->expand(I)V

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    :cond_1b
    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    aput-char p1, v0, v1

    return-void
.end method

.method public append(Ljava/lang/String;)V
    .registers 7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v1, :cond_b

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->unshare(I)V

    :cond_b
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    array-length v2, v1

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    if-lt v2, v0, :cond_22

    invoke-virtual {p1, v4, v0, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void

    :cond_22
    if-lez v2, :cond_28

    invoke-virtual {p1, v4, v2, v1, v3}, Ljava/lang/String;->getChars(II[CI)V

    sub-int/2addr v0, v2

    :cond_28
    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->expand(I)V

    add-int v1, v2, v0

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-virtual {p1, v2, v1, v3, v4}, Ljava/lang/String;->getChars(II[CI)V

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public append([CII)V
    .registers 7

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_7

    invoke-virtual {p0, p3}, Lcom/ctc/wstx/util/TextBuffer;->unshare(I)V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    array-length v1, v0

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    sub-int/2addr v1, v2

    if-lt v1, p3, :cond_1d

    invoke-static {p1, p2, v0, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void

    :cond_1d
    if-lez v1, :cond_24

    invoke-static {p1, p2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    :cond_24
    invoke-direct {p0, p3}, Lcom/ctc/wstx/util/TextBuffer;->expand(I)V

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public contentsAsArray()[C
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->buildResultArray()[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    :cond_a
    return-object v0
.end method

.method public contentsAsString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-nez v0, :cond_69

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    if-eqz v0, :cond_10

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    goto :goto_69

    :cond_10
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const-string v1, ""

    if-ltz v0, :cond_28

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1e

    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    return-object v1

    :cond_1e
    new-instance v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    invoke-direct {v1, v3, v0, v2}, Ljava/lang/String;-><init>([CII)V

    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    goto :goto_69

    :cond_28
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    const/4 v3, 0x0

    if-nez v0, :cond_3c

    if-nez v2, :cond_32

    goto :goto_39

    :cond_32
    new-instance v1, Ljava/lang/String;

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-direct {v1, v0, v3, v2}, Ljava/lang/String;-><init>([CII)V

    :goto_39
    iput-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    goto :goto_69

    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    add-int/2addr v0, v2

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_4b
    if-ge v2, v0, :cond_5c

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    array-length v5, v4

    invoke-virtual {v1, v4, v3, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    :cond_5c
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-virtual {v1, v0, v3, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    :cond_69
    :goto_69
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    return-object v0
.end method

.method public contentsAsStringBuilder(I)Ljava/lang/StringBuilder;
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-eqz v0, :cond_a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    new-instance v2, Ljava/lang/StringBuilder;

    array-length v0, v0

    add-int/2addr v0, p1

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    array-length v0, p1

    invoke-virtual {v2, p1, v1, v0}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-object v2

    :cond_1d
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_3c

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_2c

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    return-object p1

    :cond_2c
    new-instance v1, Ljava/lang/StringBuilder;

    add-int/2addr v0, p1

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-virtual {v1, p1, v0, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-object v1

    :cond_3c
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/2addr v0, v2

    add-int/2addr v0, p1

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz p1, :cond_61

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_50
    if-ge v0, p1, :cond_61

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    array-length v5, v4

    invoke-virtual {v3, v4, v1, v5}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_50

    :cond_61
    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-virtual {v3, p1, v1, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-object v3
.end method

.method public contentsToArray(I[CII)I
    .registers 13

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x0

    if-ltz v0, :cond_19

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    sub-int/2addr v2, p1

    if-le v2, p4, :cond_b

    goto :goto_10

    :cond_b
    if-gez v2, :cond_f

    const/4 p4, 0x0

    goto :goto_10

    :cond_f
    move p4, v2

    :goto_10
    if-lez p4, :cond_18

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    add-int/2addr v0, p1

    invoke-static {v1, v0, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_18
    return p4

    :cond_19
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_23
    if-ge v2, v0, :cond_46

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    array-length v5, v4

    sub-int v6, v5, p1

    const/4 v7, 0x1

    if-ge v6, v7, :cond_35

    sub-int/2addr p1, v5

    goto :goto_43

    :cond_35
    if-lt v6, p4, :cond_3c

    invoke-static {v4, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, p4

    return v3

    :cond_3c
    invoke-static {v4, p1, p2, p3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v3, v6

    add-int/2addr p3, v6

    sub-int/2addr p4, v6

    const/4 p1, 0x0

    :goto_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_46
    move v1, v3

    :cond_47
    if-lez p4, :cond_57

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    sub-int/2addr v0, p1

    if-le p4, v0, :cond_4f

    move p4, v0

    :cond_4f
    if-lez p4, :cond_57

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-static {v0, p1, p2, p3, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, p4

    :cond_57
    return v1
.end method

.method public contentsToStringBuilder(Ljava/lang/StringBuilder;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-eqz v0, :cond_8

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    if-eqz v0, :cond_10

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append([C)Ljava/lang/StringBuilder;

    return-void

    :cond_10
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_1e

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    if-lez v1, :cond_1d

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    invoke-virtual {p1, v2, v0, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    :cond_1d
    return-void

    :cond_1e
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_28
    if-ge v2, v0, :cond_39

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [C

    array-length v4, v3

    invoke-virtual {p1, v3, v1, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_39
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    return-void
.end method

.method public decode(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_a

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    add-int/2addr v2, v0

    goto :goto_14

    :cond_a
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->getTextBuffer()[C

    move-result-object v1

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr v2, v0

    const/4 v0, 0x0

    :goto_14
    if-lt v0, v2, :cond_1a

    invoke-virtual {p1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->handleEmptyValue()V

    return-void

    :cond_1a
    aget-char v3, v1, v0

    invoke-static {v3}, Lcom/ctc/wstx/util/StringUtil;->isSpace(C)Z

    move-result v3

    if-nez v3, :cond_34

    :goto_22
    add-int/lit8 v3, v2, -0x1

    if-le v3, v0, :cond_30

    aget-char v4, v1, v3

    invoke-static {v4}, Lcom/ctc/wstx/util/StringUtil;->isSpace(C)Z

    move-result v4

    if-eqz v4, :cond_30

    move v2, v3

    goto :goto_22

    :cond_30
    invoke-virtual {p1, v1, v0, v2}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->decode([CII)V

    return-void

    :cond_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_14
.end method

.method public decodeElements(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Lcom/ctc/wstx/sr/InputProblemReporter;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/codehaus/stax2/typed/TypedXMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x0

    if-gez v0, :cond_20

    iget-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->buildResultArray()[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    array-length v0, v0

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->clearSegments()V

    goto :goto_1e

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    :goto_1e
    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    :cond_20
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    add-int/2addr v2, v0

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    move v1, v0

    const/4 v4, 0x0

    :goto_29
    if-ge v0, v2, :cond_7f

    :cond_2b
    :try_start_2b
    aget-char v5, v3, v0
    :try_end_2d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2b .. :try_end_2d} :catch_61
    .catchall {:try_start_2b .. :try_end_2d} :catchall_5f

    const/16 v6, 0x20

    if-gt v5, v6, :cond_36

    add-int/lit8 v0, v0, 0x1

    if-lt v0, v2, :cond_2b

    goto :goto_7f

    :cond_36
    add-int/lit8 v1, v0, 0x1

    :goto_38
    if-ge v1, v2, :cond_49

    :try_start_3a
    aget-char v5, v3, v1
    :try_end_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3a .. :try_end_3c} :catch_44
    .catchall {:try_start_3a .. :try_end_3c} :catchall_41

    if-le v5, v6, :cond_49

    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    :catchall_41
    move-exception p1

    move v0, v1

    goto :goto_79

    :catch_44
    move-exception p1

    move v7, v1

    move v1, v0

    move v0, v7

    goto :goto_62

    :cond_49
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v1, 0x1

    :try_start_4d
    invoke-virtual {p1, v3, v0, v1}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;->decodeValue([CII)Z

    move-result v1
    :try_end_51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4d .. :try_end_51} :catch_5b
    .catchall {:try_start_4d .. :try_end_51} :catchall_58

    if-eqz v1, :cond_55

    move v0, v5

    goto :goto_7f

    :cond_55
    move v1, v0

    move v0, v5

    goto :goto_29

    :catchall_58
    move-exception p1

    move v0, v5

    goto :goto_79

    :catch_5b
    move-exception p1

    move v1, v0

    move v0, v5

    goto :goto_62

    :catchall_5f
    move-exception p1

    goto :goto_79

    :catch_61
    move-exception p1

    :goto_62
    :try_start_62
    invoke-interface {p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    new-instance v4, Ljava/lang/String;

    sub-int v5, v0, v1

    add-int/lit8 v5, v5, -0x1

    invoke-direct {v4, v3, v1, v5}, Ljava/lang/String;-><init>([CII)V

    new-instance v1, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v3, p2, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    throw v1
    :try_end_79
    .catchall {:try_start_62 .. :try_end_79} :catchall_5f

    :goto_79
    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    throw p1

    :cond_7f
    :goto_7f
    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    return v4
.end method

.method public ensureNotShared()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_9

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->unshare(I)V

    :cond_9
    return-void
.end method

.method public equalsString(Ljava/lang/String;)Z
    .registers 9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_24

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    if-eq v1, v0, :cond_f

    return v3

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_23

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    iget-object v5, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v6, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    add-int/2addr v6, v1

    aget-char v5, v5, v6

    if-eq v4, v5, :cond_20

    return v3

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_23
    return v2

    :cond_24
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->size()I

    move-result v1

    if-eq v0, v1, :cond_2b

    return v3

    :cond_2b
    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_36

    goto :goto_3b

    :cond_36
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object v1

    goto :goto_3d

    :cond_3b
    :goto_3b
    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    :goto_3d
    const/4 v4, 0x0

    :goto_3e
    if-ge v4, v0, :cond_4c

    aget-char v5, v1, v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_49

    return v3

    :cond_49
    add-int/lit8 v4, v4, 0x1

    goto :goto_3e

    :cond_4c
    return v2
.end method

.method public finishCurrentSegment()[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->calcNewSize(I)I

    move-result v0

    new-array v0, v0, [C

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    return-object v0
.end method

.method public fireDtdCommentEvent(Lcom/ctc/wstx/dtd/DTDEventListener;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdComment([CII)V

    return-void

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_16

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-interface {p1, v1, v0, v2}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdComment([CII)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_29

    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object v0

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdComment([CII)V

    return-void

    :cond_29
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-interface {p1, v0, v1, v2}, Lcom/ctc/wstx/dtd/DTDEventListener;->dtdComment([CII)V

    return-void
.end method

.method public fireSaxCharacterEvents(Lorg/xml/sax/ContentHandler;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    return-void

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_16

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-interface {p1, v1, v0, v2}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v0, :cond_30

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [C

    array-length v4, v3

    invoke-interface {p1, v3, v1, v4}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_30
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    if-lez v0, :cond_39

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-interface {p1, v2, v1, v0}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    :cond_39
    return-void
.end method

.method public fireSaxCommentEvent(Lorg/xml/sax/ext/LexicalHandler;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V

    return-void

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_16

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-interface {p1, v1, v0, v2}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_29

    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object v0

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V

    return-void

    :cond_29
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-interface {p1, v0, v1, v2}, Lorg/xml/sax/ext/LexicalHandler;->comment([CII)V

    return-void
.end method

.method public fireSaxSpaceEvents(Lorg/xml/sax/ContentHandler;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    array-length v2, v0

    invoke-interface {p1, v0, v1, v2}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    return-void

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_16

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-interface {p1, v1, v0, v2}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_1f
    if-ge v2, v0, :cond_30

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [C

    array-length v4, v3

    invoke-interface {p1, v3, v1, v4}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_30
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    if-lez v0, :cond_39

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-interface {p1, v2, v1, v0}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    :cond_39
    return-void
.end method

.method public getCurrentSegment()[C
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x1

    if-ltz v0, :cond_9

    invoke-virtual {p0, v1}, Lcom/ctc/wstx/util/TextBuffer;->unshare(I)V

    goto :goto_1d

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    if-nez v0, :cond_15

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->allocBuffer(I)[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    goto :goto_1d

    :cond_15
    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    array-length v0, v0

    if-lt v2, v0, :cond_1d

    invoke-direct {p0, v1}, Lcom/ctc/wstx/util/TextBuffer;->expand(I)V

    :cond_1d
    :goto_1d
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    return-object v0
.end method

.method public getCurrentSegmentSize()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return v0
.end method

.method public getTextBuffer()[C
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_7

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_12

    goto :goto_17

    :cond_12
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsArray()[C

    move-result-object v0

    return-object v0

    :cond_17
    :goto_17
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    return-object v0
.end method

.method public getTextStart()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_5

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public initBinaryChunks(Lorg/codehaus/stax2/typed/Base64Variant;Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;Z)V
    .registers 16

    iget v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-gez v4, :cond_12

    iget-object v8, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v10, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    iget-object v11, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    const/4 v9, 0x0

    move-object v6, p1

    move-object v5, p2

    move v7, p3

    invoke-virtual/range {v5 .. v11}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;Z[CIILjava/util/List;)V

    return-void

    :cond_12
    move-object v1, p1

    move-object v0, p2

    move v2, p3

    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lorg/codehaus/stax2/ri/typed/CharArrayBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;Z[CIILjava/util/List;)V

    return-void
.end method

.method public isAllWhitespace()Z
    .registers 10

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/16 v1, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v0, :cond_18

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v5, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    add-int/2addr v5, v0

    :goto_d
    if-ge v0, v5, :cond_17

    aget-char v6, v4, v0

    if-le v6, v1, :cond_14

    return v3

    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_17
    return v2

    :cond_18
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :goto_21
    if-ge v4, v0, :cond_3a

    iget-object v5, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [C

    array-length v6, v5

    const/4 v7, 0x0

    :goto_2d
    if-ge v7, v6, :cond_37

    aget-char v8, v5, v7

    if-le v8, v1, :cond_34

    return v3

    :cond_34
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    :cond_37
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    :cond_3a
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    const/4 v5, 0x0

    :goto_3f
    if-ge v5, v4, :cond_49

    aget-char v6, v0, v5

    if-le v6, v1, :cond_46

    return v3

    :cond_46
    add-int/lit8 v5, v5, 0x1

    goto :goto_3f

    :cond_49
    return v2
.end method

.method public rawContentsTo(Ljava/io/Writer;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    if-eqz v0, :cond_b

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write([C)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    array-length p1, p1

    return p1

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-eqz v0, :cond_19

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    return p1

    :cond_19
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_29

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    if-lez v1, :cond_26

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    invoke-virtual {p1, v2, v0, v1}, Ljava/io/Writer;->write([CII)V

    :cond_26
    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    return p1

    :cond_29
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_34
    if-ge v2, v0, :cond_47

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    invoke-virtual {p1, v4}, Ljava/io/Writer;->write([C)V

    array-length v4, v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_34

    :cond_46
    const/4 v3, 0x0

    :cond_47
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    if-lez v0, :cond_53

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-virtual {p1, v2, v1, v0}, Ljava/io/Writer;->write([CII)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr v3, p1

    :cond_53
    return v3
.end method

.method public rawContentsViaReader()Ljava/io/Reader;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    if-eqz v0, :cond_c

    new-instance v0, Ljava/io/CharArrayReader;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    invoke-direct {v0, v1}, Ljava/io/CharArrayReader;-><init>([C)V

    return-object v0

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    if-eqz v0, :cond_18

    new-instance v0, Ljava/io/StringReader;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_18
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_34

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    if-lez v0, :cond_2c

    new-instance v0, Ljava/io/CharArrayReader;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    invoke-direct {v0, v1, v2, v3}, Ljava/io/CharArrayReader;-><init>([CII)V

    return-object v0

    :cond_2c
    new-instance v0, Ljava/io/StringReader;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_34
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz v0, :cond_4b

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_3f

    goto :goto_4b

    :cond_3f
    new-instance v0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-direct {v0, v1, v2, v3}, Lcom/ctc/wstx/util/TextBuffer$BufferReader;-><init>(Ljava/util/ArrayList;[CI)V

    return-object v0

    :cond_4b
    :goto_4b
    new-instance v0, Ljava/io/CharArrayReader;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    const/4 v2, 0x0

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-direct {v0, v1, v2, v3}, Ljava/io/CharArrayReader;-><init>([CII)V

    return-object v0
.end method

.method public recycle(Z)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    if-eqz v0, :cond_36

    if-eqz p1, :cond_e

    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    goto :goto_2c

    :cond_e
    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-gez p1, :cond_1a

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr p1, v0

    if-lez p1, :cond_1a

    goto :goto_36

    :cond_1a
    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_2c

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    :cond_2c
    :goto_2c
    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mConfig:Lcom/ctc/wstx/api/ReaderConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ReaderConfig;->freeMediumCBuffer([C)V

    :cond_36
    :goto_36
    return-void
.end method

.method public resetInitialized()V
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->resetWithEmpty()V

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    if-nez v0, :cond_e

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuffer;->allocBuffer(I)[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    :cond_e
    return-void
.end method

.method public resetWithCopy([CII)V
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    const/4 v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->clearSegments()V

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    if-nez v0, :cond_1e

    invoke-direct {p0, p3}, Lcom/ctc/wstx/util/TextBuffer;->allocBuffer(I)[C

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    :cond_1e
    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    invoke-virtual {p0, p1, p2, p3}, Lcom/ctc/wstx/util/TextBuffer;->append([CII)V

    return-void
.end method

.method public resetWithEmpty()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    const/4 v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->clearSegments()V

    :cond_14
    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public resetWithEmptyString()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    const/4 v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const-string v2, ""

    iput-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-boolean v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->clearSegments()V

    :cond_16
    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public resetWithIndentation(IC)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/16 v2, 0x9

    if-ne p2, v2, :cond_1e

    sget-object p2, Lcom/ctc/wstx/util/TextBuffer;->sIndTabsArray:[C

    iput-object p2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    sget-object p2, Lcom/ctc/wstx/util/TextBuffer;->sIndTabsStrings:[Ljava/lang/String;

    aget-object v2, p2, p1

    if-nez v2, :cond_30

    const-string v2, "\n\t\t\t\t\t\t\t\t\t"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, p1

    goto :goto_30

    :cond_1e
    sget-object p2, Lcom/ctc/wstx/util/TextBuffer;->sIndSpacesArray:[C

    iput-object p2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    sget-object p2, Lcom/ctc/wstx/util/TextBuffer;->sIndSpacesStrings:[Ljava/lang/String;

    aget-object v2, p2, p1

    if-nez v2, :cond_30

    const-string v2, "\n                                 "

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p2, p1

    :cond_30
    :goto_30
    iput-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    if-eqz p1, :cond_48

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_48

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegments:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    :cond_48
    return-void
.end method

.method public resetWithShared([CII)V
    .registers 4

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iput p2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    iput p3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultString:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mResultArray:[C

    iget-boolean p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mHasSegments:Z

    if-eqz p1, :cond_12

    invoke-direct {p0}, Lcom/ctc/wstx/util/TextBuffer;->clearSegments()V

    :cond_12
    return-void
.end method

.method public setCurrentLength(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public size()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_7

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    return v0

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unshare(I)V
    .registers 7

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    iget-object v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    const/4 v4, -0x1

    iput v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    add-int/2addr p1, v0

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    if-eqz v4, :cond_17

    array-length v4, v4

    if-le p1, v4, :cond_1d

    :cond_17
    invoke-direct {p0, p1}, Lcom/ctc/wstx/util/TextBuffer;->allocBuffer(I)[C

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    :cond_1d
    if-lez v0, :cond_24

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSegment:[C

    invoke-static {v2, v3, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_24
    iput v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mSegmentSize:I

    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mCurrentSize:I

    return-void
.end method

.method public validateText(Lorg/codehaus/stax2/validation/XMLValidator;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputStart:I

    if-ltz v0, :cond_d

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputBuffer:[C

    iget v2, p0, Lcom/ctc/wstx/util/TextBuffer;->mInputLen:I

    add-int/2addr v2, v0

    invoke-virtual {p1, v1, v0, v2, p2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText([CIIZ)V

    return-void

    :cond_d
    invoke-virtual {p0}, Lcom/ctc/wstx/util/TextBuffer;->contentsAsString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lorg/codehaus/stax2/validation/XMLValidator;->validateText(Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.ctc.wstx.util.TextBuffer.BufferReader (com.ctc.wstx.util.TextBuffer$BufferReader)
.class final Lcom/ctc/wstx/util/TextBuffer$BufferReader;
.super Ljava/io/Reader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BufferReader"
.end annotation


# instance fields
.field final _currentLength:I

.field _currentOffset:I

.field _currentSegment:[C

.field _segmentIndex:I

.field _segmentOffset:I

.field _segments:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[C>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;[CI)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[C>;[CI)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    iput p3, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentLength:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    return-void
.end method

.method public mark(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/IOException;

    const-string v0, "mark() not supported"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public markSupported()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public read([CII)I
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge p3, v1, :cond_5

    return v0

    :cond_5
    move v2, p2

    :goto_6
    iget-object v3, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    const/4 v4, 0x0

    if-eqz v3, :cond_3e

    iget v5, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [C

    array-length v5, v3

    iget v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    sub-int/2addr v5, v6

    if-gt p3, v5, :cond_24

    invoke-static {v3, v6, p1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    add-int/2addr v2, p3

    sub-int/2addr v2, p2

    return v2

    :cond_24
    if-lez v5, :cond_2b

    invoke-static {v3, v6, p1, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v5

    sub-int/2addr p3, v5

    :cond_2b
    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    iget-object v5, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v3, v5, :cond_3b

    iput-object v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    goto :goto_6

    :cond_3b
    iput v0, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    goto :goto_6

    :cond_3e
    if-lez p3, :cond_5b

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    if-eqz v0, :cond_5b

    iget v1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentLength:I

    iget v3, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    sub-int/2addr v1, v3

    if-lt p3, v1, :cond_52

    invoke-static {v0, v3, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    move p3, v1

    goto :goto_5a

    :cond_52
    invoke-static {v0, v3, p1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    :goto_5a
    add-int/2addr v2, p3

    :cond_5b
    if-ne p2, v2, :cond_5f

    const/4 p1, -0x1

    return p1

    :cond_5f
    sub-int/2addr v2, p2

    return v2
.end method

.method public ready()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public reset()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/IOException;

    const-string v1, "reset() not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public skip(J)J
    .registers 12

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_7

    return-wide v0

    :cond_7
    move-wide v2, p1

    :goto_8
    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    const/4 v5, 0x0

    if-eqz v4, :cond_39

    iget v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [C

    array-length v4, v4

    iget v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    sub-int/2addr v4, v6

    int-to-long v7, v4

    cmp-long v4, v7, v2

    if-ltz v4, :cond_23

    long-to-int v0, v2

    add-int/2addr v6, v0

    iput v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    return-wide p1

    :cond_23
    sub-long/2addr v2, v7

    iget v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentIndex:I

    iget-object v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-lt v4, v6, :cond_35

    iput-object v5, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segments:Ljava/util/ArrayList;

    goto :goto_8

    :cond_35
    const/4 v4, 0x0

    iput v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_segmentOffset:I

    goto :goto_8

    :cond_39
    cmp-long v4, v2, v0

    if-lez v4, :cond_55

    iget-object v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    if-eqz v4, :cond_55

    iget v4, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentLength:I

    iget v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    sub-int/2addr v4, v6

    int-to-long v7, v4

    cmp-long v4, v2, v7

    if-ltz v4, :cond_50

    sub-long v0, v2, v7

    iput-object v5, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentSegment:[C

    goto :goto_56

    :cond_50
    long-to-int v2, v0

    add-int/2addr v6, v2

    iput v6, p0, Lcom/ctc/wstx/util/TextBuffer$BufferReader;->_currentOffset:I

    goto :goto_56

    :cond_55
    move-wide v0, v2

    :goto_56
    cmp-long v2, v0, p1

    if-nez v2, :cond_5d

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_5d
    sub-long/2addr p1, v0

    return-wide p1
.end method
