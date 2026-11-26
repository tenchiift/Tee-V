###### Class okhttp3.internal.ws.MessageDeflaterKt (okhttp3.internal.ws.MessageDeflaterKt)
.class public final Lokhttp3/internal/ws/MessageDeflaterKt;
.super Ljava/lang/Object;


# static fields
.field private static final EMPTY_DEFLATE_BLOCK:Lvd/h;

.field private static final LAST_OCTETS_COUNT_TO_REMOVE_AFTER_DEFLATION:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "000000ffff"

    invoke-static {v0}, Lvd/h$a;->b(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/ws/MessageDeflaterKt;->EMPTY_DEFLATE_BLOCK:Lvd/h;

    return-void
.end method

.method public static final synthetic access$getEMPTY_DEFLATE_BLOCK$p()Lvd/h;
    .registers 1

    sget-object v0, Lokhttp3/internal/ws/MessageDeflaterKt;->EMPTY_DEFLATE_BLOCK:Lvd/h;

    return-object v0
.end method
