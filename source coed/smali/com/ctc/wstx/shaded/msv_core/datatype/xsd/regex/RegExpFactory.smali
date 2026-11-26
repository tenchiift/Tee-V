###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory (com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFactory()Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;
    .registers 4

    const-string v0, "com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.XercesImpl"

    const-string v1, "com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.JDKImpl"

    const-string v2, "com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_b
    const/4 v2, 0x3

    if-ge v1, v2, :cond_24

    aget-object v2, v0, v1

    :try_start_10
    const-class v3, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;
    :try_end_20
    .catchall {:try_start_10 .. :try_end_20} :catchall_21

    return-object v2

    :catchall_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_24
    new-instance v0, Ljava/lang/Error;

    const-string v1, "no implementation of regexp was found."

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public abstract compile(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation
.end method
