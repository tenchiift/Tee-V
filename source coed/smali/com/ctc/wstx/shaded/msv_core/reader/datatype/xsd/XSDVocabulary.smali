###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary (com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;
.implements Ljava/io/Serializable;


# static fields
.field public static final XMLSchemaNamespace:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema-datatypes"

.field public static final XMLSchemaNamespace2:Ljava/lang/String; = "http://www.w3.org/2001/XMLSchema"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createTopLevelReaderState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "simpleType"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/SimpleTypeState;-><init>()V

    return-object p1

    :cond_10
    const/4 p1, 0x0

    return-object p1
.end method

.method public getType(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p1

    return-object p1
.end method
