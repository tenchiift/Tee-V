###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final backwardCompatibiliyHook1:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

.field private static final backwardCompatibiliyHook2:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

.field private static final backwardCompatibiliyHook3:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

.field private static final serialVersionUID:J = 0x1L

.field public static final theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

.field public static final thePreserve:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

.field public static final theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Preserve;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Preserve;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->thePreserve:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Replace;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Replace;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Collapse;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Collapse;-><init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook1:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$2;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$2;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook2:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$3;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$3;-><init>()V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook3:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collapse(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->process(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;
        }
    .end annotation

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->process(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "preserve"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    sget-object p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->thePreserve:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-object p0

    :cond_11
    const-string v1, "collapse"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    return-object v0

    :cond_1a
    const-string v0, "replace"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    sget-object p0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-object p0

    :cond_25
    new-instance v0, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;

    const-string v1, "WhiteSpaceProcessor.InvalidWhiteSpaceValue"

    invoke-static {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/XSDatatypeImpl;->localize(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final isWhiteSpace(C)Z
    .registers 2

    const/16 v0, 0x9

    if-eq p0, v0, :cond_13

    const/16 v0, 0xa

    if-eq p0, v0, :cond_13

    const/16 v0, 0xd

    if-eq p0, v0, :cond_13

    const/16 v0, 0x20

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method public static replace(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->process(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract process(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public readResolve()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InvalidObjectException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook1:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_f

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->thePreserve:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-object v0

    :cond_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook2:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_1e

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theCollapse:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-object v0

    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->backwardCompatibiliyHook3:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_2d

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->theReplace:Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    return-object v0

    :cond_2d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->get(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;

    move-result-object v0
    :try_end_35
    .catch Lcom/ctc/wstx/shaded/msv/relaxng_datatype/DatatypeException; {:try_start_0 .. :try_end_35} :catch_36

    return-object v0

    :catch_36
    new-instance v0, Ljava/io/InvalidObjectException;

    const-string v1, "Unknown Processing Mode"

    invoke-direct {v0, v1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract tightness()I
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$1)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "preserve"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.AnonymousClass2 (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$2)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$2;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "collapse"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.AnonymousClass3 (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$3)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$3;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "replace"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.Collapse (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$Collapse)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Collapse;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Collapse"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Collapse;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "collapse"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    :goto_c
    const/16 v5, 0x20

    if-ge v3, v0, :cond_2a

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->isWhiteSpace(C)Z

    move-result v7

    if-eqz v4, :cond_1d

    if-eqz v7, :cond_1d

    goto :goto_27

    :cond_1d
    if-eqz v7, :cond_23

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_26

    :cond_23
    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_26
    move v4, v7

    :goto_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_2a
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result p1

    if-lez p1, :cond_3a

    sub-int/2addr p1, v2

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    if-ne v0, v5, :cond_3a

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->setLength(I)V

    :cond_3a
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.Preserve (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$Preserve)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Preserve;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Preserve"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Preserve;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "preserve"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor.Replace (com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor$Replace)
.class Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Replace;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Replace"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor$Replace;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .registers 2

    const-string v0, "replace"

    return-object v0
.end method

.method public process(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_22

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/WhiteSpaceProcessor;->isWhiteSpace(C)Z

    move-result v4

    if-eqz v4, :cond_1c

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_1f

    :cond_1c
    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :goto_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_22
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public tightness()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
