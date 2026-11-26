###### Class r3.d (r3.d)
.class public final Lr3/d;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/d;

.field public static final b:Lu9/c;

.field public static final c:Lu9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr3/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/d;->a:Lr3/d;

    const-string v0, "clientType"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/d;->b:Lu9/c;

    const-string v0, "androidClientInfo"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/d;->c:Lu9/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv9/e;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, Lr3/p;

    sget-object v0, Lr3/d;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/p;->b()Lr3/p$a;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/d;->c:Lu9/c;

    invoke-virtual {p1}, Lr3/p;->a()Lr3/a;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
