###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory (com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;
.super Ljava/lang/Object;


# static fields
.field private static final builtinType:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->createInitialBuiltinTypesMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->builtinType:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 4

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "multiple definition"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "anonymous type"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static createBuiltinList(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    const-string p1, "1"

    const/4 v1, 0x0

    const-string v3, "minLength"

    invoke-virtual {v0, v3, p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->addFacet(Ljava/lang/String;Ljava/lang/String;ZLcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;)V

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory$1;

    const-string v1, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {v0, v2, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TypeIncubator;->derive(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v0

    invoke-direct {p1, v1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory$1;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-object p1
.end method

.method private static createInitialBuiltinTypesMap()Ljava/util/Map;
    .registers 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BooleanType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/BooleanType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NumberType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/QnameType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NormalizedStringType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TokenType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NmtokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NmtokenType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NameType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NcnameType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntegerType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NegativeIntegerType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LongType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IntType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ShortType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ByteType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ByteType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonNegativeIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonNegativeIntegerType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PositiveIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/PositiveIntegerType;

    invoke-static {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-object v0
.end method

.method public static deriveByList(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, ""

    invoke-static {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    return-object p0
.end method

.method public static deriveByList(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    instance-of v0, p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ErrorType;

    if-eqz v0, :cond_5

    return-object p2

    :cond_5
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;

    check-cast p2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-direct {v0, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ListType;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-object v0
.end method

.method public static deriveByUnion(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v1, v0, [Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1e
    invoke-static {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByUnion(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    return-object p0
.end method

.method public static deriveByUnion(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    array-length v1, p2

    if-ge v0, v1, :cond_e

    aget-object v1, p2, v0

    instance-of v2, v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/ErrorType;

    if-eqz v2, :cond_b

    return-object v1

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;

    invoke-direct {v0, p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnionType;-><init>(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)V

    return-object v0
.end method

.method public static deriveByUnion(Ljava/lang/String;Ljava/util/Collection;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, ""

    invoke-static {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByUnion(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    return-object p0
.end method

.method public static deriveByUnion(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, ""

    invoke-static {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->deriveByUnion(Ljava/lang/String;Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    const-string v0, "undefined type name:"

    const-class v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;

    monitor-enter v1

    :try_start_5
    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->builtinType:Ljava/util/Map;

    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_20

    if-eqz v3, :cond_11

    monitor-exit v1

    return-object v3

    :cond_11
    :try_start_11
    const-string v3, "float"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/FloatType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :catchall_20
    move-exception p0

    goto/16 :goto_1e3

    :cond_23
    const-string v3, "double"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DoubleType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_32
    const-string v3, "duration"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DurationType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_41
    const-string v3, "dateTime"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateTimeType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_50
    const-string v3, "time"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5f

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TimeType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/TimeType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_5f
    const-string v3, "date"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6e

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DateType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_6e
    const-string v3, "gYearMonth"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7d

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearMonthType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearMonthType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_7d
    const-string v3, "gYear"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8c

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GYearType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_8c
    const-string v3, "gMonthDay"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthDayType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthDayType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_9b
    const-string v3, "gDay"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_aa

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GDayType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GDayType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_aa
    const-string v3, "gMonth"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b9

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/GMonthType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_b9
    const-string v3, "hexBinary"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c8

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/HexBinaryType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_c8
    const-string v3, "base64Binary"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d7

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Base64BinaryType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_d7
    const-string v3, "anyURI"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e6

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/AnyURIType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_e6
    const-string v3, "ENTITY"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f5

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_f5
    const-string v3, "language"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_104

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/LanguageType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_104
    const-string v3, "ID"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_113

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_113
    const-string v3, "IDREF"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_122

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_122
    const-string v3, "IDREFS"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_137

    const-string v3, "IDREFS"

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/IDREFType;

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->createBuiltinList(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_137
    const-string v3, "ENTITIES"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14c

    const-string v3, "ENTITIES"

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/EntityType;

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->createBuiltinList(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto/16 :goto_1c9

    :cond_14c
    const-string v3, "NMTOKENS"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_160

    const-string v3, "NMTOKENS"

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NmtokenType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NmtokenType;

    invoke-static {v3, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->createBuiltinList(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_160
    const-string v3, "NOTATION"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_176

    new-instance v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;

    const-string v4, "NOTATION"

    sget-object v5, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    const/4 v6, 0x0

    invoke-direct {v3, v4, v5, v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/StringType;-><init>(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;Z)V

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_176
    const-string v3, "nonPositiveInteger"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_184

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/NonPositiveIntegerType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_184
    const-string v3, "unsignedLong"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_192

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedLongType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_192
    const-string v3, "unsignedInt"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a0

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedIntType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_1a0
    const-string v3, "unsignedShort"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1ae

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedShortType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_1ae
    const-string v3, "unsignedByte"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1bc

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnsignedByteType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    goto :goto_1c9

    :cond_1bc
    const-string v3, "anySimpleType"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c9

    sget-object v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;->theInstance:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/SimpleURType;

    invoke-static {v2, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->add(Ljava/util/Map;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    :try_end_1c9
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_11 .. :try_end_1c9} :catch_1dd
    .catchall {:try_start_11 .. :try_end_1c9} :catchall_20

    :cond_1c9
    :goto_1c9
    :try_start_1c9
    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;
    :try_end_1cf
    .catchall {:try_start_1c9 .. :try_end_1cf} :catchall_20

    if-eqz v2, :cond_1d3

    monitor-exit v1

    return-object v2

    :cond_1d3
    :try_start_1d3
    new-instance v2, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw v2

    :catch_1dd
    new-instance p0, Ljava/lang/Error;

    invoke-direct {p0}, Ljava/lang/Error;-><init>()V

    throw p0

    :goto_1e3
    monitor-exit v1
    :try_end_1e4
    .catchall {:try_start_1d3 .. :try_end_1e4} :catchall_20

    throw p0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory$1)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory$1;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/Proxy;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;)V

    return-void
.end method

.method private readResolve()Ljava/lang/Object;
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/DatatypeFactory;->getTypeByName(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatype;

    move-result-object v0
    :try_end_8
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_8} :catch_9

    return-object v0

    :catch_9
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v1, Ljava/lang/InternalError;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v1
.end method
