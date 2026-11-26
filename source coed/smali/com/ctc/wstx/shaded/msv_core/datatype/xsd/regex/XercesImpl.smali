###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.XercesImpl (com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.XercesImpl)
.class final Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;


# instance fields
.field private final ctor:Ljava/lang/reflect/Constructor;

.field private final matches:Ljava/lang/reflect/Method;

.field private final regexp:Ljava/lang/Class;


# direct methods
.method public constructor <init>()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;-><init>()V

    const-class v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "org.apache.xerces.impl.xpath.regex.RegularExpression"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->regexp:Ljava/lang/Class;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v4, 0x1

    aput-object v3, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->ctor:Ljava/lang/reflect/Constructor;

    new-array v1, v4, [Ljava/lang/Class;

    aput-object v3, v1, v2

    const-string v2, "matches"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->matches:Ljava/lang/reflect/Method;

    return-void
.end method

.method public static synthetic access$000(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;)Ljava/lang/reflect/Method;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->matches:Ljava/lang/reflect/Method;

    return-object p0
.end method


# virtual methods
.method public compile(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->ctor:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "X"

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_11
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_11} :catch_1b
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_11} :catch_19
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_11} :catch_17

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;Ljava/lang/Object;)V

    return-object v0

    :catch_17
    move-exception p1

    goto :goto_1d

    :catch_19
    move-exception p1

    goto :goto_27

    :catch_1b
    move-exception p1

    goto :goto_36

    :goto_1d
    new-instance v0, Ljava/lang/InstantiationError;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/InstantiationError;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_27
    new-instance v0, Ljava/text/ParseException;

    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, -0x1

    invoke-direct {v0, p1, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0

    :goto_36
    new-instance v0, Ljava/lang/IllegalAccessError;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.XercesImpl.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.XercesImpl$1)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;

.field final synthetic val$re:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;->val$re:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;)Z
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;->access$000(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/XercesImpl$1;->val$re:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_18
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_18} :catch_1b
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_18} :catch_19

    return p1

    :catch_19
    move-exception p1

    goto :goto_1d

    :catch_1b
    move-exception p1

    goto :goto_23

    :goto_1d
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :goto_23
    new-instance v0, Ljava/lang/IllegalAccessError;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    throw v0
.end method
