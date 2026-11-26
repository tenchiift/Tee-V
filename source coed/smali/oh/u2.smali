###### Class oh.u2 (oh.u2)
.class public final Loh/u2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# static fields
.field public static final a:Loh/u2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Loh/u2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Loh/u2;->a:Loh/u2;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
