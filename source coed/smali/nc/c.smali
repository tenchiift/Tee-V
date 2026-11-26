###### Class nc.c (nc.c)
.class public final enum Lnc/c;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lnc/c;

.field public static final enum b:Lnc/c;

.field public static final synthetic c:[Lnc/c;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lnc/c;

    const-string v1, "TOP_DOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnc/c;->a:Lnc/c;

    new-instance v1, Lnc/c;

    const-string v3, "BOTTOM_UP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lnc/c;->b:Lnc/c;

    const/4 v3, 0x2

    new-array v3, v3, [Lnc/c;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lnc/c;->c:[Lnc/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lnc/c;
    .registers 2

    const-class v0, Lnc/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnc/c;

    return-object p0
.end method

.method public static values()[Lnc/c;
    .registers 1

    sget-object v0, Lnc/c;->c:[Lnc/c;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnc/c;

    return-object v0
.end method
