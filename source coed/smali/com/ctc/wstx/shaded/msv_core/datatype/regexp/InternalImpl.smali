###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl (com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl)
.class public final Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExpFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public compile(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;

    const-string v1, "X"

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7
    .catch Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException; {:try_start_0 .. :try_end_7} :catch_d

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;

    invoke-direct {p1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;)V

    return-object p1

    :catch_d
    move-exception p1

    new-instance v0, Ljava/text/ParseException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/ParseException;->getLocation()I

    move-result p1

    invoke-direct {v0, v1, p1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl$1)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/regex/RegExp;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl;

.field final synthetic val$re:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl;Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;->val$re:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/InternalImpl$1;->val$re:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RegularExpression;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
