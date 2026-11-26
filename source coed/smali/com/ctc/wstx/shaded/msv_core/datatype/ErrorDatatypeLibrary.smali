###### Class com.ctc.wstx.shaded.msv_core.datatype.ErrorDatatypeLibrary (com.ctc.wstx.shaded.msv_core.datatype.ErrorDatatypeLibrary)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeLibrary;
.implements Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;


# static fields
.field public static final theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/ErrorDatatypeLibrary;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addParameter(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V
    .registers 4

    return-void
.end method

.method public createDatatype()Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object v0
.end method

.method public createDatatype(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2

    sget-object p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    return-object p1
.end method

.method public createDatatypeBuilder(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeBuilder;
    .registers 2

    return-object p0
.end method
