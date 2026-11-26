###### Class oh.f2 (oh.f2)
.class public final Loh/f2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# static fields
.field public static final a:Loh/f2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Loh/f2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Loh/f2;->a:Loh/f2;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1302f2

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1300b1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[\u2192] ("

    const-string v3, ") : "

    invoke-static {v2, v0, v3, v1}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
