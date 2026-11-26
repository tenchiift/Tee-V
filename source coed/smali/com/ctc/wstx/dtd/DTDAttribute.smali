###### Class com.ctc.wstx.dtd.DTDAttribute (com.ctc.wstx.dtd.DTDAttribute)
.class public abstract Lcom/ctc/wstx/dtd/DTDAttribute;
.super Ljava/lang/Object;


# static fields
.field static final CHAR_SPACE:C = ' '

.field public static final TYPE_CDATA:I = 0x0

.field public static final TYPE_ENTITIES:I = 0x6

.field public static final TYPE_ENTITY:I = 0x5

.field public static final TYPE_ENUMERATED:I = 0x1

.field public static final TYPE_ID:I = 0x2

.field public static final TYPE_IDREF:I = 0x3

.field public static final TYPE_IDREFS:I = 0x4

.field public static final TYPE_NMTOKEN:I = 0x8

.field public static final TYPE_NMTOKENS:I = 0x9

.field public static final TYPE_NOTATION:I = 0x7

.field static final sTypes:[Ljava/lang/String;


# instance fields
.field protected final mCfgNsAware:Z

.field protected final mCfgXml11:Z

.field protected final mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

.field protected final mName:Lcom/ctc/wstx/util/PrefixedName;

.field protected final mSpecialIndex:I


# direct methods
.method static constructor <clinit>()V
    .registers 10

    const-string v8, "NMTOKEN"

    const-string v9, "NMTOKENS"

    const-string v0, "CDATA"

    const-string v1, "ENUMERATED"

    const-string v2, "ID"

    const-string v3, "IDREF"

    const-string v4, "IDREFS"

    const-string v5, "ENTITY"

    const-string v6, "ENTITIES"

    const-string v7, "NOTATION"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/dtd/DTDAttribute;->sTypes:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/dtd/DefaultAttrValue;IZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mSpecialIndex:I

    iput-boolean p4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iput-boolean p5, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    return-void
.end method


# virtual methods
.method public checkEntity(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;Lcom/ctc/wstx/ent/EntityDecl;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-string v0, "Referenced entity \'"

    if-nez p3, :cond_19

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' not defined"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportValidationProblem(Ljava/lang/String;)V

    return-void

    :cond_19
    invoke-virtual {p3}, Lcom/ctc/wstx/ent/EntityDecl;->isParsed()Z

    move-result p3

    if-eqz p3, :cond_33

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' is not an unparsed entity"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportValidationProblem(Ljava/lang/String;)V

    :cond_33
    return-void
.end method

.method public abstract cloneWith(I)Lcom/ctc/wstx/dtd/DTDAttribute;
.end method

.method public findEntityDecl(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Lcom/ctc/wstx/ent/EntityDecl;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getEntityMap()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2, p3, p4}, Ljava/lang/String;-><init>([CII)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/ctc/wstx/ent/EntityDecl;

    const-string p3, "Referenced entity \'"

    if-nez p2, :cond_28

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' not defined"

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    return-object p2

    :cond_28
    invoke-virtual {p2}, Lcom/ctc/wstx/ent/EntityDecl;->isParsed()Z

    move-result p4

    if-eqz p4, :cond_42

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' is not an unparsed entity"

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    :cond_42
    return-object p2
.end method

.method public final getDefaultValue(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValueIfOk()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->reportUndeclared(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)V

    iget-object p1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {p1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    return-object v0
.end method

.method public final getName()Lcom/ctc/wstx/util/PrefixedName;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    return-object v0
.end method

.method public final getSpecialIndex()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mSpecialIndex:I

    return v0
.end method

.method public getValueType()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getValueTypeString()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/ctc/wstx/dtd/DTDAttribute;->sTypes:[Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getValueType()I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public final hasDefaultValue()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->hasDefaultValue()Z

    move-result v0

    return v0
.end method

.method public final isFixed()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->isFixed()Z

    move-result v0

    return v0
.end method

.method public final isRequired()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->isRequired()Z

    move-result v0

    return v0
.end method

.method public final isSpecial()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->isSpecial()Z

    move-result v0

    return v0
.end method

.method public final needsValidation()Z
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/dtd/DTDAttribute;->getValueType()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public normalize(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CII)Ljava/lang/String;
    .registers 5

    invoke-static {p2, p3, p4}, Lcom/ctc/wstx/util/StringUtil;->normalizeSpaces([CII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public normalizeDefault()V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1d

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {v0, v1, v2}, Lcom/ctc/wstx/util/StringUtil;->normalizeSpaces([CII)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->setValue(Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method public reportInvalidChar(Lcom/ctc/wstx/dtd/DTDValidatorBase;CLjava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid character "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method public reportValidationProblem(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\': "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->reportValidationProblem(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute definition \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\': "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/ctc/wstx/sr/InputProblemReporter;->reportValidationProblem(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mName:Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/PrefixedName;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public typeIsId()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public typeIsNotation()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/ctc/wstx/dtd/DTDValidatorBase;->getTempAttrValueBuffer(I)[C

    move-result-object v2

    if-lez v4, :cond_12

    const/4 v0, 0x0

    invoke-virtual {p2, v0, v4, v2, v0}, Ljava/lang/String;->getChars(II[CI)V

    :cond_12
    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abstract validate(Lcom/ctc/wstx/dtd/DTDValidatorBase;[CIIZ)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract validateDefault(Lcom/ctc/wstx/sr/InputProblemReporter;Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public validateDefaultName(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "Invalid default value \'"

    if-nez v2, :cond_26

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'; empty String is not a valid name"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_26
    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v1, v2, v4}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNameChar(Ljava/lang/String;ZZ)I

    move-result v2

    if-ltz v2, :cond_7d

    if-nez v2, :cond_51

    const-string v2, "\'; character "

    invoke-static {v3, v1, v2}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ") not valid first character of a name"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_7d

    :cond_51
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'; character #"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") not valid name character"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_7d
    :goto_7d
    if-eqz p2, :cond_80

    return-object v1

    :cond_80
    return-object v0
.end method

.method public validateDefaultNames(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_11
    const-string v5, "Invalid default value \'"

    if-ge v3, v1, :cond_9b

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    :goto_19
    invoke-static {v6}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v7

    if-nez v7, :cond_90

    add-int/lit8 v7, v3, 0x1

    :goto_21
    if-ge v7, v1, :cond_31

    invoke-virtual {v0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Lcom/ctc/wstx/io/WstxInputData;->isSpaceChar(C)Z

    move-result v8

    if-eqz v8, :cond_2e

    goto :goto_31

    :cond_2e
    add-int/lit8 v7, v7, 0x1

    goto :goto_21

    :cond_31
    :goto_31
    invoke-virtual {v0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    iget-boolean v9, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v10, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v8, v9, v10}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNameChar(Ljava/lang/String;ZZ)I

    move-result v9

    if-ltz v9, :cond_76

    const-string v10, "\'; character "

    if-nez v9, :cond_5f

    invoke-static {v5, v0, v10}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ") not valid first character of a name token"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_76

    :cond_5f
    invoke-static {v5, v0, v10}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v6}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ") not a valid name character"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, p1, v5}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_76
    :goto_76
    add-int/lit8 v4, v4, 0x1

    if-eqz p2, :cond_8d

    const/16 v5, 0x20

    if-nez v2, :cond_87

    new-instance v2, Ljava/lang/StringBuilder;

    sub-int v3, v7, v3

    add-int/2addr v3, v5

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_8a

    :cond_87
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_8a
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8d
    add-int/lit8 v3, v7, 0x1

    goto :goto_11

    :cond_90
    add-int/lit8 v3, v3, 0x1

    if-lt v3, v1, :cond_95

    goto :goto_9b

    :cond_95
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    goto/16 :goto_19

    :cond_9b
    :goto_9b
    if-nez v4, :cond_b3

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'; empty String is not a valid name value"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b3
    if-eqz v2, :cond_ba

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_ba
    return-object v0
.end method

.method public validateDefaultNmToken(Lcom/ctc/wstx/sr/InputProblemReporter;Z)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mDefValue:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    invoke-virtual {v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "Invalid default value \'"

    if-nez v2, :cond_26

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'; empty String is not a valid NMTOKEN"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_26
    iget-boolean v2, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgNsAware:Z

    iget-boolean v4, p0, Lcom/ctc/wstx/dtd/DTDAttribute;->mCfgXml11:Z

    invoke-static {v1, v2, v4}, Lcom/ctc/wstx/io/WstxInputData;->findIllegalNmtokenChar(Ljava/lang/String;ZZ)I

    move-result v2

    if-ltz v2, :cond_5c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'; character #"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ctc/wstx/io/WstxInputData;->getCharDesc(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") not valid NMTOKEN character"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/ctc/wstx/dtd/DTDAttribute;->reportValidationProblem(Lcom/ctc/wstx/sr/InputProblemReporter;Ljava/lang/String;)Ljava/lang/String;

    :cond_5c
    if-eqz p2, :cond_5f

    return-object v1

    :cond_5f
    return-object v0
.end method

.method public validateEnumValue([CIIZLcom/ctc/wstx/util/WordResolver;)Ljava/lang/String;
    .registers 8

    if-eqz p4, :cond_17

    :goto_2
    const/16 p4, 0x20

    if-ge p2, p3, :cond_d

    aget-char v0, p1, p2

    if-gt v0, p4, :cond_d

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    :cond_d
    :goto_d
    add-int/lit8 v0, p3, -0x1

    if-le v0, p2, :cond_17

    aget-char v1, p1, v0

    if-gt v1, p4, :cond_17

    move p3, v0

    goto :goto_d

    :cond_17
    if-lt p2, p3, :cond_1b

    const/4 p1, 0x0

    return-object p1

    :cond_1b
    invoke-virtual {p5, p1, p2, p3}, Lcom/ctc/wstx/util/WordResolver;->find([CII)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
