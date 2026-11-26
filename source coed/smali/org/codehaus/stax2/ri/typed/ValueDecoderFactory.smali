###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory (org.codehaus.stax2.ri.typed.ValueDecoderFactory)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;
.super Ljava/lang/Object;


# instance fields
.field protected mBooleanDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

.field protected mDoubleDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

.field protected mFloatDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

.field protected mIntDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

.field protected mLongDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mBooleanDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mIntDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mLongDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mFloatDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mDoubleDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    return-void
.end method


# virtual methods
.method public getBooleanDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mBooleanDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mBooleanDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mBooleanDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    return-object v0
.end method

.method public getDecimalDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;
    .registers 2

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;-><init>()V

    return-object v0
.end method

.method public getDoubleArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;-><init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;)V

    return-object v0
.end method

.method public getDoubleArrayDecoder([DII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v1

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;-><init>([DIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;)V

    return-object v0
.end method

.method public getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mDoubleDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mDoubleDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mDoubleDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    return-object v0
.end method

.method public getFloatArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;-><init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;)V

    return-object v0
.end method

.method public getFloatArrayDecoder([FII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v1

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;-><init>([FIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;)V

    return-object v0
.end method

.method public getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mFloatDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mFloatDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mFloatDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    return-object v0
.end method

.method public getIntArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;-><init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;)V

    return-object v0
.end method

.method public getIntArrayDecoder([III)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v1

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;-><init>([IIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;)V

    return-object v0
.end method

.method public getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mIntDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mIntDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mIntDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    return-object v0
.end method

.method public getIntegerDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;
    .registers 2

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;-><init>()V

    return-object v0
.end method

.method public getLongArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;-><init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;)V

    return-object v0
.end method

.method public getLongArrayDecoder([JII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;
    .registers 6

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v1

    invoke-direct {v0, p1, p2, p3, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;-><init>([JIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;)V

    return-object v0
.end method

.method public getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mLongDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mLongDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->mLongDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    return-object v0
.end method

.method public getQNameDecoder(Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;
    .registers 3

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;

    invoke-direct {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;-><init>(Ljavax/xml/namespace/NamespaceContext;)V

    return-object v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.BaseArrayDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$BaseArrayDecoder)
.class public abstract Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;
.super Lorg/codehaus/stax2/typed/TypedArrayDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseArrayDecoder"
.end annotation


# static fields
.field protected static final INITIAL_RESULT_BUFFER_SIZE:I = 0x28

.field protected static final SMALL_RESULT_BUFFER_SIZE:I = 0xfa0


# instance fields
.field protected mCount:I

.field protected mEnd:I

.field protected mStart:I


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 p1, 0x1

    if-lt p2, p1, :cond_e

    iput p2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    return-void

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Number of elements to read can not be less than 1"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public calcNewSize(I)I
    .registers 3

    const/16 v0, 0xfa0

    if-ge p1, v0, :cond_7

    shl-int/lit8 p1, p1, 0x2

    return p1

    :cond_7
    add-int/2addr p1, p1

    return p1
.end method

.method public abstract expand()V
.end method

.method public final getCount()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    return v0
.end method

.method public final hasRoom()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.BooleanDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$BooleanDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BooleanDecoder"
.end annotation


# instance fields
.field protected mValue:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x74

    const/16 v4, 0x65

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    if-ne v2, v3, :cond_2e

    if-ne v0, v7, :cond_68

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_68

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x75

    if-ne v0, v1, :cond_68

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_68

    iput-boolean v8, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_2e
    const/16 v3, 0x66

    if-ne v2, v3, :cond_56

    const/4 v2, 0x5

    if-ne v0, v2, :cond_68

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x61

    if-ne v0, v2, :cond_68

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x6c

    if-ne v0, v2, :cond_68

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x73

    if-ne v0, v2, :cond_68

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_68

    iput-boolean v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_56
    const/16 v3, 0x30

    if-ne v2, v3, :cond_5f

    if-ne v0, v8, :cond_68

    iput-boolean v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_5f
    const/16 v1, 0x31

    if-ne v2, v1, :cond_68

    if-ne v0, v8, :cond_68

    iput-boolean v8, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_68
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public decode([CII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    sub-int v0, p3, p2

    aget-char v1, p1, p2

    const/16 v2, 0x74

    const/16 v3, 0x65

    const/4 v4, 0x1

    if-ne v1, v2, :cond_27

    const/4 v1, 0x4

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    const/16 v1, 0x72

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    const/16 v1, 0x75

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x3

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_62

    iput-boolean v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_27
    const/16 v2, 0x66

    const/4 v5, 0x0

    if-ne v1, v2, :cond_50

    const/4 v1, 0x5

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    const/16 v1, 0x6c

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x3

    aget-char v0, p1, v0

    const/16 v1, 0x73

    if-ne v0, v1, :cond_62

    add-int/lit8 v0, p2, 0x4

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_62

    iput-boolean v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_50
    const/16 v2, 0x30

    if-ne v1, v2, :cond_59

    if-ne v0, v4, :cond_62

    iput-boolean v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_59
    const/16 v2, 0x31

    if-ne v1, v2, :cond_62

    if-ne v0, v4, :cond_62

    iput-boolean v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return-void

    :cond_62
    invoke-virtual {p0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue([CII)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "boolean"

    return-object v0
.end method

.method public getValue()Z
    .registers 2

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->mValue:Z

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecimalDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$DecimalDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DecimalDecoder"
.end annotation


# instance fields
.field protected mValue:Ljava/math/BigDecimal;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->mValue:Ljava/math/BigDecimal;
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public decode([CII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    sub-int/2addr p3, p2

    :try_start_1
    new-instance v0, Ljava/math/BigDecimal;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-direct {v0, v1}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->mValue:Ljava/math/BigDecimal;
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_d} :catch_e

    return-void

    :catch_e
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "decimal"

    return-object v0
.end method

.method public getValue()Ljava/math/BigDecimal;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->mValue:Ljava/math/BigDecimal;

    return-object v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase (org.codehaus.stax2.ri.typed.ValueDecoderFactory$DecoderBase)
.class public abstract Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;
.super Lorg/codehaus/stax2/typed/TypedValueDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DecoderBase"
.end annotation


# static fields
.field static final BD_MAX_LONG:Ljava/math/BigInteger;

.field static final BD_MIN_LONG:Ljava/math/BigInteger;

.field static final L_BILLION:J = 0x3b9aca00L

.field static final L_MAX_INT:J = 0x7fffffffL

.field static final L_MIN_INT:J = -0x80000000L


# instance fields
.field protected mNextPtr:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->BD_MIN_LONG:Ljava/math/BigInteger;

    const-wide v0, 0x7fffffffffffffffL

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->BD_MAX_LONG:Ljava/math/BigInteger;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/typed/TypedValueDecoder;-><init>()V

    return-void
.end method

.method public static final parseInt(ILjava/lang/String;II)I
    .registers 5

    mul-int/lit8 p0, p0, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x1

    if-ge p0, p3, :cond_6b

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x2

    if-ge v0, p3, :cond_6a

    mul-int/lit8 p0, p0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x3

    if-ge p0, p3, :cond_69

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x4

    if-ge v0, p3, :cond_68

    mul-int/lit8 p0, p0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x5

    if-ge p0, p3, :cond_67

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x6

    if-ge v0, p3, :cond_66

    mul-int/lit8 p0, p0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p2, p2, 0x7

    if-ge p2, p3, :cond_65

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    return p0

    :cond_65
    return v0

    :cond_66
    return p0

    :cond_67
    return v0

    :cond_68
    return p0

    :cond_69
    return v0

    :cond_6a
    return p0

    :cond_6b
    return v0
.end method

.method public static final parseInt(I[CII)I
    .registers 5

    mul-int/lit8 p0, p0, 0xa

    aget-char v0, p1, p2

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x1

    if-ge p0, p3, :cond_5b

    mul-int/lit8 v0, v0, 0xa

    aget-char p0, p1, p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x2

    if-ge v0, p3, :cond_5a

    mul-int/lit8 p0, p0, 0xa

    aget-char v0, p1, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x3

    if-ge p0, p3, :cond_59

    mul-int/lit8 v0, v0, 0xa

    aget-char p0, p1, p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x4

    if-ge v0, p3, :cond_58

    mul-int/lit8 p0, p0, 0xa

    aget-char v0, p1, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p0, p2, 0x5

    if-ge p0, p3, :cond_57

    mul-int/lit8 v0, v0, 0xa

    aget-char p0, p1, p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    add-int/lit8 v0, p2, 0x6

    if-ge v0, p3, :cond_56

    mul-int/lit8 p0, p0, 0xa

    aget-char v0, p1, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, p0

    add-int/lit8 p2, p2, 0x7

    if-ge p2, p3, :cond_55

    mul-int/lit8 v0, v0, 0xa

    aget-char p0, p1, p2

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v0

    return p0

    :cond_55
    return v0

    :cond_56
    return p0

    :cond_57
    return v0

    :cond_58
    return p0

    :cond_59
    return v0

    :cond_5a
    return p0

    :cond_5b
    return v0
.end method

.method public static final parseInt(Ljava/lang/String;II)I
    .registers 5

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/lit8 v1, p1, 0x1

    if-ge v1, p2, :cond_76

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x2

    if-ge v0, p2, :cond_75

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    if-ge v1, p2, :cond_74

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x4

    if-ge v0, p2, :cond_73

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x5

    if-ge v1, p2, :cond_72

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x6

    if-ge v0, p2, :cond_71

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x7

    if-ge v1, p2, :cond_70

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 p1, p1, 0x8

    if-ge p1, p2, :cond_6f

    mul-int/lit8 v1, v1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v1

    return p0

    :cond_6f
    return v1

    :cond_70
    return v0

    :cond_71
    return v1

    :cond_72
    return v0

    :cond_73
    return v1

    :cond_74
    return v0

    :cond_75
    return v1

    :cond_76
    return v0
.end method

.method public static final parseInt([CII)I
    .registers 5

    aget-char v0, p0, p1

    add-int/lit8 v0, v0, -0x30

    add-int/lit8 v1, p1, 0x1

    if-ge v1, p2, :cond_64

    mul-int/lit8 v0, v0, 0xa

    aget-char v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x2

    if-ge v0, p2, :cond_63

    mul-int/lit8 v1, v1, 0xa

    aget-char v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    if-ge v1, p2, :cond_62

    mul-int/lit8 v0, v0, 0xa

    aget-char v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x4

    if-ge v0, p2, :cond_61

    mul-int/lit8 v1, v1, 0xa

    aget-char v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x5

    if-ge v1, p2, :cond_60

    mul-int/lit8 v0, v0, 0xa

    aget-char v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 v0, p1, 0x6

    if-ge v0, p2, :cond_5f

    mul-int/lit8 v1, v1, 0xa

    aget-char v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    add-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x7

    if-ge v1, p2, :cond_5e

    mul-int/lit8 v0, v0, 0xa

    aget-char v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v1, v0

    add-int/lit8 p1, p1, 0x8

    if-ge p1, p2, :cond_5d

    mul-int/lit8 v1, v1, 0xa

    aget-char p0, p0, p1

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v1

    return p0

    :cond_5d
    return v1

    :cond_5e
    return v0

    :cond_5f
    return v1

    :cond_60
    return v0

    :cond_61
    return v1

    :cond_62
    return v0

    :cond_63
    return v1

    :cond_64
    return v0
.end method

.method public static final parseLong(Ljava/lang/String;II)J
    .registers 8

    add-int/lit8 v0, p2, -0x9

    invoke-static {p0, p1, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(Ljava/lang/String;II)I

    move-result p1

    int-to-long v1, p1

    const-wide/32 v3, 0x3b9aca00

    mul-long v1, v1, v3

    invoke-static {p0, v0, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(Ljava/lang/String;II)I

    move-result p0

    int-to-long p0, p0

    add-long/2addr v1, p0

    return-wide v1
.end method

.method public static final parseLong([CII)J
    .registers 8

    add-int/lit8 v0, p2, -0x9

    invoke-static {p0, p1, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt([CII)I

    move-result p1

    int-to-long v1, p1

    const-wide/32 v3, 0x3b9aca00

    mul-long v1, v1, v3

    invoke-static {p0, v0, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt([CII)I

    move-result p0

    int-to-long p0, p0

    add-long/2addr v1, p0

    return-wide v1
.end method


# virtual methods
.method public _clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Value \""

    const-string v2, "\" not a valid lexical representation of "

    invoke-static {v1, p1, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public constructInvalidValue([CII)Ljava/lang/IllegalArgumentException;
    .registers 7

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Value \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->lexicalDesc([CII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" not a valid lexical representation of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public handleEmptyValue()V
    .registers 4

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Empty value (all white space) not a valid lexical representation of "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public lexicalDesc(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->_clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public lexicalDesc([CII)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/String;

    sub-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->_clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public skipSignAndZeroes(Ljava/lang/String;CZI)I
    .registers 7

    const/4 v0, 0x1

    if-eqz p3, :cond_10

    if-ge v0, p4, :cond_b

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    const/4 v0, 0x2

    goto :goto_10

    :cond_b
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_10
    :goto_10
    add-int/lit8 p2, p2, -0x30

    if-ltz p2, :cond_2e

    const/16 p3, 0x9

    if-gt p2, p3, :cond_2e

    :goto_18
    if-nez p2, :cond_2b

    if-ge v0, p4, :cond_2b

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    if-ltz v1, :cond_2b

    if-le v1, p3, :cond_27

    goto :goto_2b

    :cond_27
    add-int/lit8 v0, v0, 0x1

    move p2, v1

    goto :goto_18

    :cond_2b
    :goto_2b
    iput v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    return p2

    :cond_2e
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public skipSignAndZeroes([CCZII)I
    .registers 7

    add-int/lit8 v0, p4, 0x1

    if-eqz p3, :cond_12

    if-ge v0, p5, :cond_d

    add-int/lit8 p2, p4, 0x2

    aget-char p3, p1, v0

    move v0, p2

    move p2, p3

    goto :goto_12

    :cond_d
    invoke-virtual {p0, p1, p4, p5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue([CII)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_12
    :goto_12
    add-int/lit8 p2, p2, -0x30

    if-ltz p2, :cond_2e

    const/16 p3, 0x9

    if-gt p2, p3, :cond_2e

    :goto_1a
    if-nez p2, :cond_2b

    if-ge v0, p5, :cond_2b

    aget-char p4, p1, v0

    add-int/lit8 p4, p4, -0x30

    if-ltz p4, :cond_2b

    if-le p4, p3, :cond_27

    goto :goto_2b

    :cond_27
    add-int/lit8 v0, v0, 0x1

    move p2, p4

    goto :goto_1a

    :cond_2b
    :goto_2b
    iput v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    return p2

    :cond_2e
    invoke-virtual {p0, p1, p4, p5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue([CII)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public verifyDigits(Ljava/lang/String;II)V
    .registers 6

    :goto_0
    if-ge p2, p3, :cond_16

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x39

    if-gt v0, v1, :cond_11

    const/16 v1, 0x30

    if-lt v0, v1, :cond_11

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_11
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_16
    return-void
.end method

.method public verifyDigits([CIII)V
    .registers 7

    :goto_0
    if-ge p4, p3, :cond_14

    aget-char v0, p1, p4

    const/16 v1, 0x39

    if-gt v0, v1, :cond_f

    const/16 v1, 0x30

    if-lt v0, v1, :cond_f

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_f
    invoke-virtual {p0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue([CII)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1

    :cond_14
    return-void
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.DoubleArrayDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$DoubleArrayDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DoubleArrayDecoder"
.end annotation


# instance fields
.field final mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

.field mResult:[D


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x28

    invoke-direct {p0, v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    new-array v0, v1, [D

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    return-void
.end method

.method public constructor <init>([DIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iput-object p4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    return-void
.end method


# virtual methods
.method public decodeValue(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->decode(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v1

    aput-wide v1, p1, v0

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, v1, :cond_1f

    return v0

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public decodeValue([CII)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->decode([CII)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iget p2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr p2, p3

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v0

    aput-wide v0, p1, p2

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, p3, :cond_1f

    return p2

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public expand()V
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    array-length v1, v0

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->calcNewSize(I)I

    move-result v2

    new-array v3, v2, [D

    iput-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iget v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    return-void
.end method

.method public getValues()[D
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    new-array v1, v0, [D

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->mResult:[D

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.DoubleDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$DoubleDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DoubleDecoder"
.end annotation


# instance fields
.field protected mValue:D


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x46

    const/16 v2, 0x49

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/16 v6, 0x4e

    const/4 v7, 0x3

    if-ne v0, v7, :cond_3c

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_27

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_5e

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_27
    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_3c
    const/4 v8, 0x4

    if-ne v0, v8, :cond_5e

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2d

    if-ne v0, v3, :cond_5e

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_5e

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_5e
    :try_start_5e
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D
    :try_end_64
    .catch Ljava/lang/NumberFormatException; {:try_start_5e .. :try_end_64} :catch_65

    return-void

    :catch_65
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public decode([CII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    sub-int/2addr p3, p2

    const/4 v0, 0x3

    const/16 v1, 0x46

    const/16 v2, 0x49

    const/16 v3, 0x4e

    if-ne p3, v0, :cond_34

    aget-char v0, p1, p2

    if-ne v0, v2, :cond_1f

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v1, :cond_54

    const-wide/high16 p1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_1f
    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    const-wide/high16 p1, 0x7ff8000000000000L    # Double.NaN

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_34
    const/4 v0, 0x4

    if-ne p3, v0, :cond_54

    aget-char v0, p1, p2

    const/16 v4, 0x2d

    if-ne v0, v4, :cond_54

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    if-ne v0, v2, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x3

    aget-char v0, p1, v0

    if-ne v0, v1, :cond_54

    const-wide/high16 p1, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-void

    :cond_54
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    :try_start_59
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p1

    iput-wide p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D
    :try_end_5f
    .catch Ljava/lang/NumberFormatException; {:try_start_59 .. :try_end_5f} :catch_60

    return-void

    :catch_60
    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "double"

    return-object v0
.end method

.method public getValue()D
    .registers 3

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->mValue:D

    return-wide v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.FloatArrayDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$FloatArrayDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FloatArrayDecoder"
.end annotation


# instance fields
.field final mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

.field mResult:[F


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x28

    invoke-direct {p0, v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    new-array v0, v1, [F

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    return-void
.end method

.method public constructor <init>([FIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iput-object p4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    return-void
.end method


# virtual methods
.method public decodeValue(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->decode(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result v1

    aput v1, p1, v0

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, v1, :cond_1f

    return v0

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public decodeValue([CII)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->decode([CII)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iget p2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr p2, p3

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result p3

    aput p3, p1, p2

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, p3, :cond_1f

    return p2

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public expand()V
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    array-length v1, v0

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->calcNewSize(I)I

    move-result v2

    new-array v3, v2, [F

    iput-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iget v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    return-void
.end method

.method public getValues()[F
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    new-array v1, v0, [F

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->mResult:[F

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.FloatDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$FloatDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FloatDecoder"
.end annotation


# instance fields
.field protected mValue:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x46

    const/16 v2, 0x49

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/16 v6, 0x4e

    const/4 v7, 0x3

    if-ne v0, v7, :cond_3c

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_27

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_5e

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_27
    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_3c
    const/4 v8, 0x4

    if-ne v0, v8, :cond_5e

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2d

    if-ne v0, v3, :cond_5e

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v2, :cond_5e

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v6, :cond_5e

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_5e

    const/high16 p1, -0x800000    # Float.NEGATIVE_INFINITY

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_5e
    :try_start_5e
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F
    :try_end_64
    .catch Ljava/lang/NumberFormatException; {:try_start_5e .. :try_end_64} :catch_65

    return-void

    :catch_65
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public decode([CII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    sub-int/2addr p3, p2

    const/4 v0, 0x3

    const/16 v1, 0x46

    const/16 v2, 0x49

    const/16 v3, 0x4e

    if-ne p3, v0, :cond_34

    aget-char v0, p1, p2

    if-ne v0, v2, :cond_1f

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v1, :cond_54

    const/high16 p1, 0x7f800000    # Float.POSITIVE_INFINITY

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_1f
    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_34
    const/4 v0, 0x4

    if-ne p3, v0, :cond_54

    aget-char v0, p1, p2

    const/16 v4, 0x2d

    if-ne v0, v4, :cond_54

    add-int/lit8 v0, p2, 0x1

    aget-char v0, p1, v0

    if-ne v0, v2, :cond_54

    add-int/lit8 v0, p2, 0x2

    aget-char v0, p1, v0

    if-ne v0, v3, :cond_54

    add-int/lit8 v0, p2, 0x3

    aget-char v0, p1, v0

    if-ne v0, v1, :cond_54

    const/high16 p1, -0x800000    # Float.NEGATIVE_INFINITY

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return-void

    :cond_54
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    :try_start_59
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F
    :try_end_5f
    .catch Ljava/lang/NumberFormatException; {:try_start_59 .. :try_end_5f} :catch_60

    return-void

    :catch_60
    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "float"

    return-object v0
.end method

.method public getValue()F
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->mValue:F

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.IntArrayDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$IntArrayDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IntArrayDecoder"
.end annotation


# instance fields
.field final mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

.field mResult:[I


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x28

    invoke-direct {p0, v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    new-array v0, v1, [I

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    return-void
.end method

.method public constructor <init>([IIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iput-object p4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    return-void
.end method


# virtual methods
.method public decodeValue(Ljava/lang/String;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->decode(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result v1

    aput v1, p1, v0

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, v1, :cond_1f

    return v0

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public decodeValue([CII)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->decode([CII)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iget p2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr p2, p3

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result p3

    aput p3, p1, p2

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, p3, :cond_1f

    return p2

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public expand()V
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    array-length v1, v0

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->calcNewSize(I)I

    move-result v2

    new-array v3, v2, [I

    iput-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iget v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    return-void
.end method

.method public getValues()[I
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    new-array v1, v0, [I

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->mResult:[I

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.IntDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$IntDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IntDecoder"
.end annotation


# instance fields
.field protected mValue:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    const/4 v4, 0x1

    if-ne v2, v3, :cond_10

    const/4 v3, 0x1

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    if-nez v3, :cond_1d

    const/16 v5, 0x2b

    if-ne v2, v5, :cond_18

    goto :goto_1d

    :cond_18
    invoke-virtual {p0, p1, v2, v1, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes(Ljava/lang/String;CZI)I

    move-result v1

    goto :goto_21

    :cond_1d
    :goto_1d
    invoke-virtual {p0, p1, v2, v4, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes(Ljava/lang/String;CZI)I

    move-result v1

    :goto_21
    iget v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    sub-int v4, v0, v2

    if-nez v4, :cond_2d

    if-eqz v3, :cond_2a

    neg-int v1, v1

    :cond_2a
    iput v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_2d
    invoke-virtual {p0, p1, v2, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->verifyDigits(Ljava/lang/String;II)V

    const/16 v0, 0x8

    if-gt v4, v0, :cond_3f

    add-int/2addr v4, v2

    invoke-static {v1, p1, v2, v4}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(ILjava/lang/String;II)I

    move-result p1

    if-eqz v3, :cond_3c

    neg-int p1, p1

    :cond_3c
    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_3f
    const/16 v0, 0x9

    if-ne v4, v0, :cond_70

    const/4 v0, 0x3

    if-ge v1, v0, :cond_70

    const/4 v0, 0x2

    if-ne v1, v0, :cond_4d

    const-wide/32 v0, 0x77359400

    goto :goto_50

    :cond_4d
    const-wide/32 v0, 0x3b9aca00

    :goto_50
    add-int/2addr v4, v2

    invoke-static {p1, v2, v4}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(Ljava/lang/String;II)I

    move-result v2

    int-to-long v4, v2

    add-long/2addr v0, v4

    if-eqz v3, :cond_65

    neg-long v0, v0

    const-wide/32 v2, -0x80000000

    cmp-long v4, v0, v2

    if-ltz v4, :cond_70

    long-to-int p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_65
    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_70

    long-to-int p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_70
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "value \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->lexicalDesc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" not a valid 32-bit integer: overflow."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public decode([CII)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    aget-char v2, p1, p2

    const/16 v0, 0x2d

    if-ne v2, v0, :cond_9

    const/4 v0, 0x1

    const/4 v6, 0x1

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    const/4 v6, 0x0

    :goto_b
    if-nez v6, :cond_11

    const/16 v0, 0x2b

    if-ne v2, v0, :cond_15

    :cond_11
    move-object v1, p1

    move v4, p2

    move v5, p3

    goto :goto_1f

    :cond_15
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes([CCZII)I

    move-result p1

    goto :goto_25

    :goto_1f
    const/4 v3, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes([CCZII)I

    move-result p1

    :goto_25
    iget p2, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    sub-int p3, v5, p2

    if-nez p3, :cond_31

    if-eqz v6, :cond_2e

    neg-int p1, p1

    :cond_2e
    iput p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_31
    invoke-virtual {p0, v1, v4, v5, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->verifyDigits([CIII)V

    const/16 v2, 0x8

    if-gt p3, v2, :cond_43

    add-int/2addr p3, p2

    invoke-static {p1, v1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(I[CII)I

    move-result p1

    if-eqz v6, :cond_40

    neg-int p1, p1

    :cond_40
    iput p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_43
    const/16 v2, 0x9

    if-ne p3, v2, :cond_74

    const/4 v2, 0x3

    if-ge p1, v2, :cond_74

    const/4 v2, 0x2

    if-ne p1, v2, :cond_51

    const-wide/32 v2, 0x77359400

    goto :goto_54

    :cond_51
    const-wide/32 v2, 0x3b9aca00

    :goto_54
    add-int/2addr p3, p2

    invoke-static {v1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt([CII)I

    move-result p1

    int-to-long p1, p1

    add-long/2addr v2, p1

    if-eqz v6, :cond_69

    neg-long p1, v2

    const-wide/32 v2, -0x80000000

    cmp-long p3, p1, v2

    if-ltz p3, :cond_74

    long-to-int p2, p1

    iput p2, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_69
    const-wide/32 p1, 0x7fffffff

    cmp-long p3, v2, p1

    if-gtz p3, :cond_74

    long-to-int p1, v2

    iput p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return-void

    :cond_74
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "value \""

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v4, v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->lexicalDesc([CII)Ljava/lang/String;

    move-result-object p3

    const-string v1, "\" not a valid 32-bit integer: overflow."

    invoke-static {p2, p3, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "int"

    return-object v0
.end method

.method public getValue()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->mValue:I

    return v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.IntegerDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$IntegerDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IntegerDecoder"
.end annotation


# instance fields
.field protected mValue:Ljava/math/BigInteger;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->mValue:Ljava/math/BigInteger;
    :try_end_7
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public decode([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    new-instance v0, Ljava/lang/String;

    sub-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    :try_start_6
    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, v0}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->mValue:Ljava/math/BigInteger;
    :try_end_d
    .catch Ljava/lang/NumberFormatException; {:try_start_6 .. :try_end_d} :catch_e

    return-void

    :catch_e
    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "integer"

    return-object v0
.end method

.method public getValue()Ljava/math/BigInteger;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->mValue:Ljava/math/BigInteger;

    return-object v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.LongArrayDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$LongArrayDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LongArrayDecoder"
.end annotation


# instance fields
.field final mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

.field mResult:[J


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x28

    invoke-direct {p0, v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    new-array v0, v1, [J

    iput-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    return-void
.end method

.method public constructor <init>([JIILorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;-><init>(II)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iput-object p4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    return-void
.end method


# virtual methods
.method public decodeValue(Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->decode(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v1

    aput-wide v1, p1, v0

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget v1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, v1, :cond_1f

    return v0

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public decodeValue([CII)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->decode([CII)V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iget p2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    add-int/2addr p2, p3

    iget-object p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mDecoder:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    invoke-virtual {p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v0

    aput-wide v0, p1, p2

    iget p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    iget p3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    if-lt p1, p3, :cond_1f

    return p2

    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method public expand()V
    .registers 7

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    array-length v1, v0

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->calcNewSize(I)I

    move-result v2

    new-array v3, v2, [J

    iput-object v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iget v4, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v5, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    iput v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mEnd:I

    return-void
.end method

.method public getValues()[J
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mCount:I

    new-array v1, v0, [J

    iget-object v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->mResult:[J

    iget v3, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->mStart:I

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.LongDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$LongDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LongDecoder"
.end annotation


# instance fields
.field protected mValue:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    return-void
.end method

.method private parseUsingBD(Ljava/lang/String;Z)J
    .registers 5

    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p1}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_18

    invoke-virtual {v0}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p2

    sget-object v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->BD_MIN_LONG:Ljava/math/BigInteger;

    invoke-virtual {p2, v0}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-ltz v0, :cond_25

    invoke-virtual {p2}, Ljava/math/BigInteger;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_18
    sget-object p2, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->BD_MAX_LONG:Ljava/math/BigInteger;

    invoke-virtual {v0, p2}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result p2

    if-gtz p2, :cond_25

    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide p1

    return-wide p1

    :cond_25
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "value \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->lexicalDesc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" not a valid long: overflow."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    const/4 v4, 0x1

    if-ne v2, v3, :cond_10

    const/4 v3, 0x1

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    if-nez v3, :cond_1d

    const/16 v5, 0x2b

    if-ne v2, v5, :cond_18

    goto :goto_1d

    :cond_18
    invoke-virtual {p0, p1, v2, v1, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes(Ljava/lang/String;CZI)I

    move-result v1

    goto :goto_21

    :cond_1d
    :goto_1d
    invoke-virtual {p0, p1, v2, v4, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes(Ljava/lang/String;CZI)I

    move-result v1

    :goto_21
    iget v2, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    sub-int v5, v0, v2

    if-nez v5, :cond_2e

    if-eqz v3, :cond_2a

    neg-int v1, v1

    :cond_2a
    int-to-long v0, v1

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_2e
    invoke-virtual {p0, p1, v2, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->verifyDigits(Ljava/lang/String;II)V

    const/16 v0, 0x8

    if-gt v5, v0, :cond_41

    add-int/2addr v5, v2

    invoke-static {v1, p1, v2, v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(ILjava/lang/String;II)I

    move-result p1

    if-eqz v3, :cond_3d

    neg-int p1, p1

    :cond_3d
    int-to-long v0, p1

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_41
    add-int/lit8 v2, v2, -0x1

    add-int/2addr v5, v4

    const/16 v0, 0x12

    if-gt v5, v0, :cond_53

    add-int/2addr v5, v2

    invoke-static {p1, v2, v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseLong(Ljava/lang/String;II)J

    move-result-wide v0

    if-eqz v3, :cond_50

    neg-long v0, v0

    :cond_50
    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_53
    add-int/2addr v5, v2

    invoke-virtual {p1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->parseUsingBD(Ljava/lang/String;Z)J

    move-result-wide v0

    iput-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void
.end method

.method public decode([CII)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    aget-char v2, p1, p2

    const/16 v0, 0x2d

    const/4 v6, 0x1

    if-ne v2, v0, :cond_9

    const/4 v7, 0x1

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_b
    if-nez v7, :cond_11

    const/16 v0, 0x2b

    if-ne v2, v0, :cond_15

    :cond_11
    move-object v1, p1

    move v4, p2

    move v5, p3

    goto :goto_1f

    :cond_15
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes([CCZII)I

    move-result p1

    goto :goto_25

    :goto_1f
    const/4 v3, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->skipSignAndZeroes([CCZII)I

    move-result p1

    :goto_25
    iget p2, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->mNextPtr:I

    sub-int p3, v5, p2

    if-nez p3, :cond_32

    if-eqz v7, :cond_2e

    neg-int p1, p1

    :cond_2e
    int-to-long p1, p1

    iput-wide p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_32
    invoke-virtual {p0, v1, v4, v5, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->verifyDigits([CIII)V

    const/16 v2, 0x8

    if-gt p3, v2, :cond_45

    add-int/2addr p3, p2

    invoke-static {p1, v1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseInt(I[CII)I

    move-result p1

    if-eqz v7, :cond_41

    neg-int p1, p1

    :cond_41
    int-to-long p1, p1

    iput-wide p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_45
    add-int/lit8 p2, p2, -0x1

    add-int/2addr p3, v6

    const/16 p1, 0x12

    if-gt p3, p1, :cond_57

    add-int/2addr p3, p2

    invoke-static {v1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->parseLong([CII)J

    move-result-wide p1

    if-eqz v7, :cond_54

    neg-long p1, p1

    :cond_54
    iput-wide p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void

    :cond_57
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-direct {p0, p1, v7}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->parseUsingBD(Ljava/lang/String;Z)J

    move-result-wide p1

    iput-wide p1, v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-void
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "long"

    return-object v0
.end method

.method public getValue()J
    .registers 3

    iget-wide v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->mValue:J

    return-wide v0
.end method

###### Class org.codehaus.stax2.ri.typed.ValueDecoderFactory.QNameDecoder (org.codehaus.stax2.ri.typed.ValueDecoderFactory$QNameDecoder)
.class public final Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;
.super Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "QNameDecoder"
.end annotation


# instance fields
.field final mNsCtxt:Ljavax/xml/namespace/NamespaceContext;

.field protected mValue:Ljavax/xml/namespace/QName;


# direct methods
.method public constructor <init>(Ljavax/xml/namespace/NamespaceContext;)V
    .registers 2

    invoke-direct {p0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;-><init>()V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    return-void
.end method


# virtual methods
.method public decode(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->resolveQName(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mValue:Ljavax/xml/namespace/QName;

    return-void

    :cond_1a
    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->resolveQName(Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mValue:Ljavax/xml/namespace/QName;

    return-void
.end method

.method public decode([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    move v0, p2

    :goto_1
    if-ge v0, p3, :cond_24

    aget-char v1, p1, v0

    const/16 v2, 0x3a

    if-ne v1, v2, :cond_21

    new-instance v1, Ljava/lang/String;

    sub-int v2, v0, p2

    invoke-direct {v1, p1, p2, v2}, Ljava/lang/String;-><init>([CII)V

    new-instance p2, Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    sub-int/2addr p3, v0

    add-int/lit8 p3, p3, -0x1

    invoke-direct {p2, p1, v2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v1, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->resolveQName(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mValue:Ljavax/xml/namespace/QName;

    return-void

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_24
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p3, p2

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->resolveQName(Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mValue:Ljavax/xml/namespace/QName;

    return-void
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    const-string v0, "QName"

    return-object v0
.end method

.method public getValue()Ljavax/xml/namespace/QName;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mValue:Ljavax/xml/namespace/QName;

    return-object v0
.end method

.method public resolveQName(Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    const-string v1, ""

    invoke-interface {v0, v1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_c

    :cond_b
    move-object v1, v0

    :goto_c
    new-instance v0, Ljavax/xml/namespace/QName;

    invoke-direct {v0, v1, p1}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public resolveQName(Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, ":"

    if-eqz v0, :cond_50

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->mNsCtxt:Ljavax/xml/namespace/NamespaceContext;

    invoke-interface {v0, p1}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_22

    new-instance v1, Ljavax/xml/namespace/QName;

    invoke-direct {v1, v0, p2, p1}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Value \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->lexicalDesc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\" not a valid QName: prefix \'"

    const-string v1, "\' not bound to a namespace"

    invoke-static {v2, p2, p1, v1}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecoderBase;->constructInvalidValue(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method
