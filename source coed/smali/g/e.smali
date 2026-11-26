###### Class g.e (g.e)
.class public final Lg/e;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# static fields
.field public static final a:Lg/e;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lg/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lg/e;->a:Lg/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lsc/d;->a:Lsc/d$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lsc/d;->b:Lsc/a;

    const/high16 v1, 0x7fff0000

    invoke-virtual {v0, v1}, Lsc/a;->s(I)I

    move-result v0

    const/high16 v1, 0x10000

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
