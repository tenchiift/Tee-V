###### Class mf.i (mf.i)
.class public final Lmf/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljb/a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljb/a;

    const-string v1, "CRASH_FREE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljb/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmf/i;->a:Ljb/a;

    return-void
.end method
