###### Class com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController (com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/util/IgnoreController;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4

    return-void
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 3

    return-void
.end method
