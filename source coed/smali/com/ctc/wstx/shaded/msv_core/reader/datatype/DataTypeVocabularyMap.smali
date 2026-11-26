###### Class com.ctc.wstx.shaded.msv_core.reader.datatype.DataTypeVocabularyMap (com.ctc.wstx.shaded.msv_core.reader.datatype.DataTypeVocabularyMap)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private final impl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->impl:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    const-string v1, "http://www.w3.org/2001/XMLSchema-datatypes"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/xsd/XSDVocabulary;-><init>()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->impl:Ljava/util/Map;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->impl:Ljava/util/Map;

    const-string v1, "http://www.w3.org/2001/XMLSchema"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :cond_25
    return-object v0
.end method

.method public put(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabulary;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/datatype/DataTypeVocabularyMap;->impl:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
