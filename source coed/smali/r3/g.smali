###### Class r3.g (r3.g)
.class public final Lr3/g;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/g;

.field public static final b:Lu9/c;

.field public static final c:Lu9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr3/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/g;->a:Lr3/g;

    const-string v0, "networkType"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/g;->b:Lu9/c;

    const-string v0, "mobileSubtype"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/g;->c:Lu9/c;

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

    check-cast p1, Lr3/s;

    sget-object v0, Lr3/g;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/s;->b()Lr3/s$b;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/g;->c:Lu9/c;

    invoke-virtual {p1}, Lr3/s;->a()Lr3/s$a;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
