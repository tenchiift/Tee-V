###### Class jg.w1 (jg.w1)
.class public final Ljg/w1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# static fields
.field public static final a:Ljg/w1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljg/w1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljg/w1;->a:Ljg/w1;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
