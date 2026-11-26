###### Class pd.g (pd.g)
.class public final Lpd/g;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# static fields
.field public static final a:Lpd/g;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lpd/g;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lpd/g;->a:Lpd/g;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lkd/q;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1
.end method
