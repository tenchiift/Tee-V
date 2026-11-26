###### Class com.ctc.wstx.dtd.StructValidator (com.ctc.wstx.dtd.StructValidator)
.class public abstract Lcom/ctc/wstx/dtd/StructValidator;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract fullyValid()Ljava/lang/String;
.end method

.method public abstract newInstance()Lcom/ctc/wstx/dtd/StructValidator;
.end method

.method public abstract tryToValidate(Lcom/ctc/wstx/util/PrefixedName;)Ljava/lang/String;
.end method
