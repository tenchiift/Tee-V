###### Class mf.j (mf.j)
.class public final Lmf/j;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljb/a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljb/a;

    const-string v1, "CRASH_REPORT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljb/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmf/j;->a:Ljb/a;

    return-void
.end method
