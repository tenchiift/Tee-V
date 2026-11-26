###### Class com.ctc.wstx.dtd.DefaultAttrValue (com.ctc.wstx.dtd.DefaultAttrValue)
.class public final Lcom/ctc/wstx/dtd/DefaultAttrValue;
.super Ljava/lang/Object;


# static fields
.field public static final DEF_DEFAULT:I = 0x1

.field public static final DEF_FIXED:I = 0x4

.field public static final DEF_IMPLIED:I = 0x2

.field public static final DEF_REQUIRED:I = 0x3

.field static final sImplied:Lcom/ctc/wstx/dtd/DefaultAttrValue;

.field static final sRequired:Lcom/ctc/wstx/dtd/DefaultAttrValue;


# instance fields
.field final mDefValueType:I

.field private mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

.field private mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sImplied:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    new-instance v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sRequired:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    return-void
.end method

.method private constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mValue:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    iput p1, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mDefValueType:I

    return-void
.end method

.method private addUndeclaredEntity(Ljava/lang/String;Ljavax/xml/stream/Location;Z)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    if-nez v0, :cond_b

    new-instance v0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    invoke-direct {v0, p1, p2, p3}, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;Z)V

    iput-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    :cond_b
    return-void
.end method

.method public static constructFixed()Lcom/ctc/wstx/dtd/DefaultAttrValue;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;-><init>(I)V

    return-object v0
.end method

.method public static constructImplied()Lcom/ctc/wstx/dtd/DefaultAttrValue;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sImplied:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    return-object v0
.end method

.method public static constructOptional()Lcom/ctc/wstx/dtd/DefaultAttrValue;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/DefaultAttrValue;-><init>(I)V

    return-object v0
.end method

.method public static constructRequired()Lcom/ctc/wstx/dtd/DefaultAttrValue;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sRequired:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    return-object v0
.end method


# virtual methods
.method public addUndeclaredGE(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->addUndeclaredEntity(Ljava/lang/String;Ljavax/xml/stream/Location;Z)V

    return-void
.end method

.method public addUndeclaredPE(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/dtd/DefaultAttrValue;->addUndeclaredEntity(Ljava/lang/String;Ljavax/xml/stream/Location;Z)V

    return-void
.end method

.method public getValue()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mValue:Ljava/lang/String;

    return-object v0
.end method

.method public getValueIfOk()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mValue:Ljava/lang/String;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasDefaultValue()Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mDefValueType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x4

    if-ne v0, v2, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    return v1
.end method

.method public hasUndeclaredEntities()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isFixed()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mDefValueType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isRequired()Z
    .registers 2

    sget-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sRequired:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    if-ne p0, v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isSpecial()Z
    .registers 2

    sget-object v0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->sImplied:Lcom/ctc/wstx/dtd/DefaultAttrValue;

    if-eq p0, v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reportUndeclared(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mUndeclaredEntity:Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->reportUndeclared(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)V

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue;->mValue:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.dtd.DefaultAttrValue.UndeclaredEntity (com.ctc.wstx.dtd.DefaultAttrValue$UndeclaredEntity)
.class final Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UndeclaredEntity"
.end annotation


# instance fields
.field final mIsPe:Z

.field final mLocation:Ljavax/xml/stream/Location;

.field final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljavax/xml/stream/Location;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mName:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mIsPe:Z

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mLocation:Ljavax/xml/stream/Location;

    return-void
.end method


# virtual methods
.method public reportUndeclared(Lorg/codehaus/stax2/validation/ValidationContext;Lorg/codehaus/stax2/validation/XMLValidator;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    sget-object v0, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_DTD_UNDECLARED_ENTITY:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mIsPe:Z

    if-eqz v1, :cond_9

    const-string v1, "parsed"

    goto :goto_b

    :cond_9
    const-string v1, "general"

    :goto_b
    iget-object v2, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mName:Ljava/lang/String;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-static {v0, v3}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/codehaus/stax2/validation/XMLValidationProblem;

    iget-object v2, p0, Lcom/ctc/wstx/dtd/DefaultAttrValue$UndeclaredEntity;->mLocation:Ljavax/xml/stream/Location;

    const/4 v3, 0x3

    invoke-direct {v1, v2, v0, v3}, Lorg/codehaus/stax2/validation/XMLValidationProblem;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;I)V

    invoke-virtual {v1, p2}, Lorg/codehaus/stax2/validation/XMLValidationProblem;->setReporter(Lorg/codehaus/stax2/validation/XMLValidator;)V

    invoke-interface {p1, v1}, Lorg/codehaus/stax2/validation/ValidationContext;->reportProblem(Lorg/codehaus/stax2/validation/XMLValidationProblem;)V

    return-void
.end method
