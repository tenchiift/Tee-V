###### Class kg.a (kg.a)
.class public final Lkg/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Z

.field public static b:Ljava/lang/String;

.field public static final c:Z

.field public static d:Ljava/lang/String;

.field public static final e:Z

.field public static final f:Z

.field public static final g:Z

.field public static final h:Z

.field public static final i:Lkg/a$a;

.field public static final j:Z

.field public static final k:Z

.field public static final l:Z

.field public static final m:Z

.field public static final n:Z

.field public static o:La4/c;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->e:Z

    sput-boolean v0, Lkg/a;->a:Z

    const/4 v0, 0x1

    sput-boolean v0, Lkg/a;->c:Z

    sput-boolean v0, Lkg/a;->e:Z

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    xor-int/2addr v1, v0

    sput-boolean v1, Lkg/a;->f:Z

    sput-boolean v1, Lkg/a;->g:Z

    sput-boolean v0, Lkg/a;->h:Z

    sget-object v1, Lkg/a$a;->a:Lkg/a$a;

    sput-object v1, Lkg/a;->i:Lkg/a$a;

    sget-object v1, Lyg/c;->d:Lyg/c$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lyg/c$a;->a()Lyg/c;

    move-result-object v1

    sget-object v2, Lyg/c;->e:Lyg/c;

    if-ne v1, v2, :cond_25

    const/4 v1, 0x1

    goto :goto_26

    :cond_25
    const/4 v1, 0x0

    :goto_26
    xor-int/2addr v1, v0

    sput-boolean v1, Lkg/a;->j:Z

    sput-boolean v0, Lkg/a;->k:Z

    sput-boolean v0, Lkg/a;->l:Z

    sput-boolean v0, Lkg/a;->m:Z

    sput-boolean v0, Lkg/a;->n:Z

    return-void
.end method

###### Class kg.a.C0265a (kg.a$a)
.class public final Lkg/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# static fields
.field public static final a:Lkg/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lkg/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lkg/a$a;->a:Lkg/a$a;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    const/4 p1, 0x0

    return-object p1
.end method
