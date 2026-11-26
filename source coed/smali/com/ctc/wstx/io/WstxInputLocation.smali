###### Class com.ctc.wstx.io.WstxInputLocation (com.ctc.wstx.io.WstxInputLocation)
.class public Lcom/ctc/wstx/io/WstxInputLocation;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Lorg/codehaus/stax2/XMLStreamLocation2;


# static fields
.field private static final sEmptyLocation:Lcom/ctc/wstx/io/WstxInputLocation;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final mCharOffset:J

.field protected final mCol:I

.field protected final mContext:Lcom/ctc/wstx/io/WstxInputLocation;

.field protected transient mDesc:Ljava/lang/String;

.field protected final mPublicId:Ljava/lang/String;

.field protected final mRow:I

.field protected final mSystemId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Lcom/ctc/wstx/io/WstxInputLocation;

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, ""

    const-wide/16 v4, -0x1

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/io/WstxInputLocation;-><init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Ljava/lang/String;JII)V

    sput-object v0, Lcom/ctc/wstx/io/WstxInputLocation;->sEmptyLocation:Lcom/ctc/wstx/io/WstxInputLocation;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;JII)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mDesc:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    iput-object p2, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    if-nez p3, :cond_f

    const-string p1, "N/A"

    goto :goto_13

    :cond_f
    invoke-virtual {p3}, Lcom/ctc/wstx/io/SystemId;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_13
    iput-object p1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    iput-wide p4, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCharOffset:J

    iput p7, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCol:I

    iput p6, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mRow:I

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputLocation;Ljava/lang/String;Ljava/lang/String;JII)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mDesc:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    iput-object p2, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    iput-wide p4, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCharOffset:J

    iput p7, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCol:I

    iput p6, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mRow:I

    return-void
.end method

.method private appendDesc(Ljava/lang/StringBuilder;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    if-eqz v0, :cond_c

    const-string v0, "[row,col,system-id]: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    goto :goto_1e

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    if-eqz v0, :cond_18

    const-string v0, "[row,col,public-id]: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    goto :goto_1e

    :cond_18
    const-string v0, "[row,col {unknown-source}]: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    :goto_1e
    const/16 v1, 0x5b

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mRow:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCol:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_42

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x22

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_42
    const/16 v0, 0x5d

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    if-eqz v0, :cond_58

    invoke-static {p1}, Lcom/ctc/wstx/util/StringUtil;->appendLF(Ljava/lang/StringBuilder;)V

    const-string v0, " from "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/io/WstxInputLocation;->appendDesc(Ljava/lang/StringBuilder;)V

    :cond_58
    return-void
.end method

.method public static getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/io/WstxInputLocation;->sEmptyLocation:Lcom/ctc/wstx/io/WstxInputLocation;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 8

    instance-of v0, p1, Lcom/ctc/wstx/io/WstxInputLocation;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Lcom/ctc/wstx/io/WstxInputLocation;

    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputLocation;->getCharacterOffsetLong()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputLocation;->getCharacterOffsetLong()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-eqz v0, :cond_15

    return v1

    :cond_15
    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputLocation;->getPublicId()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    if-nez v0, :cond_1e

    move-object v0, v2

    :cond_1e
    iget-object v3, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    return v1

    :cond_27
    invoke-virtual {p1}, Lcom/ctc/wstx/io/WstxInputLocation;->getSystemId()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v2, p1

    :goto_2f
    iget-object p1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getCharacterOffset()I
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCharOffset:J

    long-to-int v1, v0

    return v1
.end method

.method public getCharacterOffsetLong()J
    .registers 3

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCharOffset:J

    return-wide v0
.end method

.method public getColumnNumber()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCol:I

    return v0
.end method

.method public getContext()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    return-object v0
.end method

.method public getLineNumber()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mRow:I

    return v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    iget-wide v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCharOffset:J

    long-to-int v2, v0

    const/16 v3, 0x20

    shr-long/2addr v0, v3

    long-to-int v1, v0

    xor-int v0, v2, v1

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mRow:I

    xor-int/2addr v0, v1

    iget v1, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mCol:I

    shl-int/lit8 v2, v1, 0x3

    add-int/2addr v1, v2

    xor-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mDesc:Ljava/lang/String;

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mContext:Lcom/ctc/wstx/io/WstxInputLocation;

    if-eqz v0, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xc8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_17

    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    :goto_17
    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/WstxInputLocation;->appendDesc(Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mDesc:Ljava/lang/String;

    :cond_20
    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputLocation;->mDesc:Ljava/lang/String;

    return-object v0
.end method
