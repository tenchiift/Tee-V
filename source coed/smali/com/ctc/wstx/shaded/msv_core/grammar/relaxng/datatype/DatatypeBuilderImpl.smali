###### Class com.ctc.wstx.shaded.msv_core.grammar.relaxng.datatype.DatatypeBuilderImpl (com.ctc.wstx.shaded.msv_core.grammar.relaxng.datatype.DatatypeBuilderImpl)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/DatatypeBuilderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;


# static fields
.field protected static final ERR_PARAMETER_UNSUPPORTED:Ljava/lang/String; = "DataTypeBuilderImpl.ParameterUnsupported"


# instance fields
.field private final baseType:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/DatatypeBuilderImpl;->baseType:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-void
.end method


# virtual methods
.method public addParameter(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    new-instance p1, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string p2, "DataTypeBuilderImpl.ParameterUnsupported"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/DatatypeBuilderImpl;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createDatatype()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/datatype/DatatypeBuilderImpl;->baseType:Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;

    return-object v0
.end method

.method public localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const-string v0, "com.ctc.wstx.shaded.msv_core.grammar.relaxng.Messages"

    invoke-static {v0}, Ljava/util/ResourceBundle;->getBundle(Ljava/lang/String;)Ljava/util/ResourceBundle;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ResourceBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
