###### Class r3.b (r3.b)
.class public final Lr3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/b;

.field public static final b:Lu9/c;

.field public static final c:Lu9/c;

.field public static final d:Lu9/c;

.field public static final e:Lu9/c;

.field public static final f:Lu9/c;

.field public static final g:Lu9/c;

.field public static final h:Lu9/c;

.field public static final i:Lu9/c;

.field public static final j:Lu9/c;

.field public static final k:Lu9/c;

.field public static final l:Lu9/c;

.field public static final m:Lu9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr3/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/b;->a:Lr3/b;

    const-string v0, "sdkVersion"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->b:Lu9/c;

    const-string v0, "model"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->c:Lu9/c;

    const-string v0, "hardware"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->d:Lu9/c;

    const-string v0, "device"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->e:Lu9/c;

    const-string v0, "product"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->f:Lu9/c;

    const-string v0, "osBuild"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->g:Lu9/c;

    const-string v0, "manufacturer"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->h:Lu9/c;

    const-string v0, "fingerprint"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->i:Lu9/c;

    const-string v0, "locale"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->j:Lu9/c;

    const-string v0, "country"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->k:Lu9/c;

    const-string v0, "mccMnc"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->l:Lu9/c;

    const-string v0, "applicationBuild"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/b;->m:Lu9/c;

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

    check-cast p1, Lr3/a;

    sget-object v0, Lr3/b;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->l()Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->c:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->i()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->d:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->e:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->f:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->k()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->g:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->j()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->h:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->g()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->i:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->d()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->j:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->k:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->l:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->h()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/b;->m:Lu9/c;

    invoke-virtual {p1}, Lr3/a;->a()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
