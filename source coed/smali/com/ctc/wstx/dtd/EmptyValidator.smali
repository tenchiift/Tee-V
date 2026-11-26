###### Class com.ctc.wstx.dtd.EmptyValidator (com.ctc.wstx.dtd.EmptyValidator)
.class public Lcom/ctc/wstx/dtd/EmptyValidator;
.super Lcom/ctc/wstx/dtd/StructValidator;


# static fields
.field static final sEmptyInstance:Lcom/ctc/wstx/dtd/EmptyValidator;

.field static final sPcdataInstance:Lcom/ctc/wstx/dtd/EmptyValidator;


# instance fields
.field final mErrorMsg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/dtd/EmptyValidator;

    const-string v1, "No elements allowed in pure #PCDATA content model"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/EmptyValidator;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/dtd/EmptyValidator;->sPcdataInstance:Lcom/ctc/wstx/dtd/EmptyValidator;

    new-instance v0, Lcom/ctc/wstx/dtd/EmptyValidator;

    const-string v1, "No elements allowed in EMPTY content model"

    invoke-direct {v0, v1}, Lcom/ctc/wstx/dtd/EmptyValidator;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ctc/wstx/dtd/EmptyValidator;->sEmptyInstance:Lcom/ctc/wstx/dtd/EmptyValidator;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/StructValidator;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/dtd/EmptyValidator;->mErrorMsg:Ljava/lang/String;

    return-void
.end method

.method public static getEmptyInstance()Lcom/ctc/wstx/dtd/EmptyValidator;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/EmptyValidator;->sPcdataInstance:Lcom/ctc/wstx/dtd/EmptyValidator;

    return-object v0
.end method

.method public static getPcdataInstance()Lcom/ctc/wstx/dtd/EmptyValidator;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/dtd/EmptyValidator;->sPcdataInstance:Lcom/ctc/wstx/dtd/EmptyValidator;

    return-object v0
.end method


# virtual methods
.method public fullyValid()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public newInstance()Lcom/ctc/wstx/dtd/StructValidator;
    .registers 1

    return-object p0
.end method

.method public tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
    .registers 2

    iget-object p1, p0, Lcom/ctc/wstx/dtd/EmptyValidator;->mErrorMsg:Ljava/lang/String;

    return-object p1
.end method
