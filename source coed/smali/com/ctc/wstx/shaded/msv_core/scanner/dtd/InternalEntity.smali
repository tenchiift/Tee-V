###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.InternalEntity (com.ctc.wstx.shaded.msv_core.scanner.dtd.InternalEntity)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;


# instance fields
.field buf:[C


# direct methods
.method public constructor <init>(Ljava/lang/String;[C)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InternalEntity;->buf:[C

    return-void
.end method
