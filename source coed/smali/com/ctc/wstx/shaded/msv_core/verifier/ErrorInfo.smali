###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.BadAttribute (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$BadAttribute)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BadAttribute"
.end annotation


# instance fields
.field public final attLocalName:Ljava/lang/String;

.field public final attNamespaceURI:Ljava/lang/String;

.field public final attQName:Ljava/lang/String;

.field public final attValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;->attQName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;->attNamespaceURI:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;->attLocalName:Ljava/lang/String;

    iput-object p5, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadAttribute;->attValue:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.BadTagName (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$BadTagName)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadTagName;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BadTagName"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.BadText (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$BadText)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BadText"
.end annotation


# instance fields
.field public final literal:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;->literal:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/StringBuffer;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;-><init>()V

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$BadText;->literal:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.ElementErrorInfo (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$ElementErrorInfo)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ElementErrorInfo"
.end annotation


# instance fields
.field public final localName:Ljava/lang/String;

.field public final namespaceURI:Ljava/lang/String;

.field public final qName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    invoke-direct {p0, v0, v1, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;->qName:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;->namespaceURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;->localName:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.IncompleteContentModel (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$IncompleteContentModel)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$IncompleteContentModel;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IncompleteContentModel"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo.MissingAttribute (com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo$MissingAttribute)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$MissingAttribute;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MissingAttribute"
.end annotation


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo$ElementErrorInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
