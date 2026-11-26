###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;


# static fields
.field private static final ignoredType:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;


# instance fields
.field public final context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

.field protected final ignorable:Z

.field public final literal:Ljava/lang/String;

.field public refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

.field protected final resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

.field protected saturated:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->ignoredType:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;)V
    .registers 5

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V
    .registers 5

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V
    .registers 6

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_19

    const/4 v0, 0x1

    :cond_19
    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->ignorable:Z

    if-eqz v0, :cond_23

    if-eqz p4, :cond_23

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->ignoredType:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iput-object p1, p4, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    :cond_23
    return-void
.end method

.method private assignType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 6

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    if-eqz v3, :cond_16

    aget-object v1, v3, v1

    if-ne v1, p1, :cond_13

    array-length p1, v3

    if-eq p1, v2, :cond_16

    :cond_13
    const/4 p1, 0x0

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    :cond_16
    return-void

    :cond_17
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    new-array v3, v2, [Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    aput-object p1, v3, v1

    iput-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    return-void
.end method


# virtual methods
.method public createChildStringToken(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;
    .registers 6

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-direct {v0, v1, p1, v2, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    return-object v0
.end method

.method public isIgnorable()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->ignorable:Z

    return v0
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Z
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-interface {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->isValid(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    :cond_e
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->except:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-eq v0, v2, :cond_21

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    invoke-virtual {v2, v0, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result v0

    if-eqz v0, :cond_21

    return v1

    :cond_21
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    if-eqz v0, :cond_2a

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->assignType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    :cond_2a
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    if-eqz v0, :cond_3b

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-interface {v0, p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;->onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    :cond_3b
    const/4 p1, 0x1

    return p1
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Z
    .registers 11

    new-instance v0, Ljava/util/StringTokenizer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_1c

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;-><init>()V

    invoke-virtual {v0}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v4

    new-array v4, v4, [Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    :goto_1a
    const/4 v5, 0x0

    goto :goto_1f

    :cond_1c
    move-object v1, v2

    move-object v4, v1

    goto :goto_1a

    :cond_1f
    :goto_1f
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_58

    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->createChildStringToken(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    move-result-object v6

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    invoke-virtual {v8, p1, v6}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;->calcResidual(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    sget-object v6, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->nullSet:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v6, :cond_39

    return v3

    :cond_39
    if-eqz v1, :cond_1f

    iget-object v6, v1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    if-nez v6, :cond_47

    iput-boolean v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iput-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    move-object v1, v2

    goto :goto_1f

    :cond_47
    array-length v8, v6

    if-ne v8, v7, :cond_52

    add-int/lit8 v7, v5, 0x1

    aget-object v6, v6, v3

    aput-object v6, v4, v5

    move v5, v7

    goto :goto_1f

    :cond_52
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    :cond_58
    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->isEpsilonReducible()Z

    move-result p1

    if-nez p1, :cond_5f

    return v3

    :cond_5f
    if-eqz v4, :cond_70

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    if-eqz p1, :cond_6a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iput-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    goto :goto_6e

    :cond_6a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    iput-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;->types:[Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    :goto_6e
    iput-boolean v7, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->saturated:Z

    :cond_70
    return v7
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Z
    .registers 5

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-interface {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->createValue(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->value:Ljava/lang/Object;

    invoke-interface {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->sameValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 p1, 0x0

    return p1

    :cond_16
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    if-eqz v0, :cond_1f

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->assignType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    :cond_1f
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;->getIdType()I

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    if-eqz v0, :cond_30

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;->dt:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    invoke-interface {v0, p1, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;->onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    :cond_30
    const/4 p1, 0x1

    return p1
.end method

.method public matchAnyString()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->refType:Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->assignType(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V

    :cond_9
    const/4 v0, 0x1

    return v0
.end method
