###### Class org.codehaus.stax2.ri.Stax2Util (org.codehaus.stax2.ri.Stax2Util)
.class public final Lorg/codehaus/stax2/ri/Stax2Util;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/XMLStreamConstants;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final _isSpace(C)Z
    .registers 2

    const/16 v0, 0x20

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static eventTypeDesc(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_2e

    :pswitch_3
    const-string v0, "["

    const-string v1, "]"

    invoke-static {p0, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_c
    const-string p0, "CDATA"

    return-object p0

    :pswitch_f
    const-string p0, "DTD"

    return-object p0

    :pswitch_12
    const-string p0, "ENTITY_REFERENCE"

    return-object p0

    :pswitch_15
    const-string p0, "END_DOCUMENT"

    return-object p0

    :pswitch_18
    const-string p0, "START_DOCUMENT"

    return-object p0

    :pswitch_1b
    const-string p0, "SPACE"

    return-object p0

    :pswitch_1e
    const-string p0, "COMMENT"

    return-object p0

    :pswitch_21
    const-string p0, "CHARACTERS"

    return-object p0

    :pswitch_24
    const-string p0, "PROCESSING_INSTRUCTION"

    return-object p0

    :pswitch_27
    const-string p0, "END_ELEMENT"

    return-object p0

    :pswitch_2a
    const-string p0, "START_ELEMENT"

    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_3
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method public static trimSpaces(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-lt v1, v0, :cond_9

    const/4 p0, 0x0

    return-object p0

    :cond_9
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/codehaus/stax2/ri/Stax2Util;->_isSpace(C)Z

    move-result v2

    if-nez v2, :cond_3c

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lorg/codehaus/stax2/ri/Stax2Util;->_isSpace(C)Z

    move-result v2

    if-nez v2, :cond_27

    if-nez v1, :cond_22

    return-object p0

    :cond_22
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    :goto_27
    add-int/lit8 v2, v0, -0x1

    if-le v2, v1, :cond_37

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lorg/codehaus/stax2/ri/Stax2Util;->_isSpace(C)Z

    move-result v3

    if-eqz v3, :cond_37

    move v0, v2

    goto :goto_27

    :cond_37
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3c
    add-int/lit8 v1, v1, 0x1

    goto :goto_5
.end method

###### Class org.codehaus.stax2.ri.Stax2Util.ByteAggregator (org.codehaus.stax2.ri.Stax2Util$ByteAggregator)
.class public final Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ByteAggregator"
.end annotation


# static fields
.field static final DEFAULT_BLOCK_ARRAY_SIZE:I = 0x64

.field private static final INITIAL_BLOCK_SIZE:I = 0x1f4

.field private static final NO_BYTES:[B


# instance fields
.field private mBlockCount:I

.field private mBlocks:[[B

.field private mSpareBlock:[B

.field private mTotalLen:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->NO_BYTES:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addFullBlock([B)[B
    .registers 7

    array-length v0, p1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    if-nez v1, :cond_c

    const/16 v1, 0x64

    new-array v1, v1, [[B

    iput-object v1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    goto :goto_1b

    :cond_c
    array-length v2, v1

    iget v3, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlockCount:I

    if-lt v3, v2, :cond_1b

    add-int v3, v2, v2

    new-array v3, v3, [[B

    iput-object v3, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1b
    :goto_1b
    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    iget v2, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlockCount:I

    aput-object p1, v1, v2

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlockCount:I

    iget p1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mTotalLen:I

    add-int/2addr p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mTotalLen:I

    shr-int/lit8 p1, p1, 0x1

    const/16 v0, 0x3e8

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    return-object p1
.end method

.method public aggregateAll([BI)[B
    .registers 10

    iget v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mTotalLen:I

    add-int/2addr v0, p2

    if-nez v0, :cond_8

    sget-object p1, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->NO_BYTES:[B

    return-object p1

    :cond_8
    new-array v1, v0, [B

    iget-object v2, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    const/4 v3, 0x0

    if-eqz v2, :cond_21

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_11
    iget v5, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlockCount:I

    if-ge v2, v5, :cond_22

    iget-object v5, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlocks:[[B

    aget-object v5, v5, v2

    array-length v6, v5

    invoke-static {v5, v3, v1, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v4, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_21
    const/4 v4, 0x0

    :cond_22
    invoke-static {p1, v3, v1, v4, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mSpareBlock:[B

    add-int/2addr v4, p2

    if-ne v4, v0, :cond_2b

    return-object v1

    :cond_2b
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, ", copied "

    const-string v1, " bytes"

    const-string v2, "Internal error: total len assumed to be "

    invoke-static {v2, v0, p2, v4, v1}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public startAggregation()[B
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mTotalLen:I

    iput v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mBlockCount:I

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mSpareBlock:[B

    if-nez v0, :cond_e

    const/16 v0, 0x1f4

    new-array v0, v0, [B

    return-object v0

    :cond_e
    const/4 v1, 0x0

    iput-object v1, p0, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->mSpareBlock:[B

    return-object v0
.end method

###### Class org.codehaus.stax2.ri.Stax2Util.TextBuffer (org.codehaus.stax2.ri.Stax2Util$TextBuffer)
.class public final Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TextBuffer"
.end annotation


# instance fields
.field private mBuilder:Ljava/lang/StringBuffer;

.field private mText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_28

    iget-object v1, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    if-eqz v1, :cond_1e

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v2, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    :cond_1e
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_26

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    :cond_26
    iput-object p1, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    :cond_28
    return-void
.end method

.method public get()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_e
    const-string v0, ""

    return-object v0
.end method

.method public isEmpty()Z
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    if-nez v0, :cond_a

    iget-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    if-nez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mText:Ljava/lang/String;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->mBuilder:Ljava/lang/StringBuffer;

    return-void
.end method
