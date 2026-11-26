###### Class oa.g (oa.g)
.class public final enum Loa/g;
.super Ljava/lang/Enum;


# static fields
.field public static final enum b:Loa/g;

.field public static final enum c:Loa/g;

.field public static final enum d:Loa/g;

.field public static final enum e:Loa/g;

.field public static final enum f:Loa/g;

.field public static final enum g:Loa/g;

.field public static final enum h:Loa/g;

.field public static final enum i:Loa/g;

.field public static final synthetic j:[Loa/g;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 18

    new-instance v0, Loa/g;

    const-string v1, "definedByJavaScript"

    const-string v2, "DEFINED_BY_JAVASCRIPT"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Loa/g;->b:Loa/g;

    new-instance v1, Loa/g;

    const-string v2, "unspecified"

    const-string v4, "UNSPECIFIED"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Loa/g;->c:Loa/g;

    new-instance v2, Loa/g;

    const-string v4, "loaded"

    const-string v6, "LOADED"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Loa/g;->d:Loa/g;

    new-instance v4, Loa/g;

    const-string v6, "beginToRender"

    const-string v8, "BEGIN_TO_RENDER"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Loa/g;->e:Loa/g;

    new-instance v6, Loa/g;

    const-string v8, "onePixel"

    const-string v10, "ONE_PIXEL"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Loa/g;->f:Loa/g;

    new-instance v8, Loa/g;

    const-string v10, "viewable"

    const-string v12, "VIEWABLE"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Loa/g;->g:Loa/g;

    new-instance v10, Loa/g;

    const-string v12, "audible"

    const-string v14, "AUDIBLE"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Loa/g;->h:Loa/g;

    new-instance v12, Loa/g;

    const-string v14, "other"

    const/16 v16, 0x0

    const-string v3, "OTHER"

    const/16 v17, 0x1

    const/4 v5, 0x7

    invoke-direct {v12, v3, v5, v14}, Loa/g;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Loa/g;->i:Loa/g;

    const/16 v3, 0x8

    new-array v3, v3, [Loa/g;

    aput-object v0, v3, v16

    aput-object v1, v3, v17

    aput-object v2, v3, v7

    aput-object v4, v3, v9

    aput-object v6, v3, v11

    aput-object v8, v3, v13

    aput-object v10, v3, v15

    aput-object v12, v3, v5

    sput-object v3, Loa/g;->j:[Loa/g;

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

    iput-object p3, p0, Loa/g;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Loa/g;
    .registers 2

    const-class v0, Loa/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loa/g;

    return-object p0
.end method

.method public static values()[Loa/g;
    .registers 1

    sget-object v0, Loa/g;->j:[Loa/g;

    invoke-virtual {v0}, [Loa/g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loa/g;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Loa/g;->a:Ljava/lang/String;

    return-object v0
.end method
