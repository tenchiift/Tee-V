###### Class oa.f (oa.f)
.class public final enum Loa/f;
.super Ljava/lang/Enum;


# static fields
.field public static final enum b:Loa/f;

.field public static final enum c:Loa/f;

.field public static final enum d:Loa/f;

.field public static final enum e:Loa/f;

.field public static final enum f:Loa/f;

.field public static final synthetic g:[Loa/f;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Loa/f;

    const-string v1, "definedByJavaScript"

    const-string v2, "DEFINED_BY_JAVASCRIPT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Loa/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Loa/f;->b:Loa/f;

    new-instance v1, Loa/f;

    const-string v2, "htmlDisplay"

    const-string v4, "HTML_DISPLAY"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Loa/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Loa/f;->c:Loa/f;

    new-instance v2, Loa/f;

    const-string v4, "nativeDisplay"

    const-string v6, "NATIVE_DISPLAY"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Loa/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Loa/f;->d:Loa/f;

    new-instance v4, Loa/f;

    const-string v6, "video"

    const-string v8, "VIDEO"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Loa/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Loa/f;->e:Loa/f;

    new-instance v6, Loa/f;

    const-string v8, "audio"

    const-string v10, "AUDIO"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Loa/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Loa/f;->f:Loa/f;

    const/4 v8, 0x5

    new-array v8, v8, [Loa/f;

    aput-object v0, v8, v3

    aput-object v1, v8, v5

    aput-object v2, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    sput-object v8, Loa/f;->g:[Loa/f;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Loa/f;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Loa/f;
    .registers 2

    const-class v0, Loa/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loa/f;

    return-object p0
.end method

.method public static values()[Loa/f;
    .registers 1

    sget-object v0, Loa/f;->g:[Loa/f;

    invoke-virtual {v0}, [Loa/f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loa/f;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Loa/f;->a:Ljava/lang/String;

    return-object v0
.end method
