###### Class wd.g (wd.g)
.class public final Lwd/g;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# static fields
.field public static final a:Lwd/g;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lwd/g;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lwd/g;->a:Lwd/g;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lwd/h;

    sget-object v0, Lwd/f;->e:Lvd/z;

    iget-object p1, p1, Lwd/h;->a:Lvd/z;

    invoke-static {p1}, Lwd/f$a;->a(Lvd/z;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
