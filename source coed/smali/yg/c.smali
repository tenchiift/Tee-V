###### Class yg.c (yg.c)
.class public final enum Lyg/c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lyg/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final d:Lyg/c$a;

.field public static final enum e:Lyg/c;

.field public static final enum f:Lyg/c;

.field public static final enum g:Lyg/c;

.field public static final enum h:Lyg/c;

.field public static final synthetic i:[Lyg/c;

.field public static final synthetic j:Ljc/a;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lyg/c;

    const/4 v5, 0x1

    const/16 v4, 0x11b

    const-string v1, "Phone"

    const-string v2, "phone"

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lyg/c;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object v0, Lyg/c;->e:Lyg/c;

    new-instance v1, Lyg/c;

    const/4 v6, 0x1

    const/16 v5, 0x4f5

    const-string v2, "Tablet"

    const-string v3, "tablet"

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lyg/c;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object v1, Lyg/c;->f:Lyg/c;

    new-instance v2, Lyg/c;

    const/4 v7, 0x0

    const/16 v6, 0x501

    const-string v3, "Tv"

    const-string v4, "tv"

    const/4 v5, 0x2

    invoke-direct/range {v2 .. v7}, Lyg/c;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object v2, Lyg/c;->g:Lyg/c;

    new-instance v3, Lyg/c;

    const/4 v8, 0x0

    const/16 v7, 0x321

    const-string v4, "Chromebook"

    const-string v5, "chromebook"

    const/4 v6, 0x3

    invoke-direct/range {v3 .. v8}, Lyg/c;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    sput-object v3, Lyg/c;->h:Lyg/c;

    const/4 v4, 0x4

    new-array v4, v4, [Lyg/c;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    sput-object v4, Lyg/c;->i:[Lyg/c;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v4}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lyg/c;->j:Ljc/a;

    new-instance v0, Lyg/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lyg/c;->d:Lyg/c$a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIZ)V
    .registers 6

    invoke-direct {p0, p1, p3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Lyg/c;->a:Ljava/lang/String;

    iput-boolean p5, p0, Lyg/c;->b:Z

    iput p4, p0, Lyg/c;->c:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lyg/c;
    .registers 2

    const-class v0, Lyg/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lyg/c;

    return-object p0
.end method

.method public static values()[Lyg/c;
    .registers 1

    sget-object v0, Lyg/c;->i:[Lyg/c;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lyg/c;

    return-object v0
.end method

###### Class yg.c.a (yg.c$a)
.class public final Lyg/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Lyg/c;
    .registers 4

    sget-object v0, Lkg/f3;->j0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_31

    :cond_f
    sget-object v1, Lyg/c;->j:Ljc/a;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lyg/c;

    iget-object v3, v3, Lyg/c;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_2c

    :cond_2b
    const/4 v2, 0x0

    :goto_2c
    check-cast v2, Lyg/c;

    if-eqz v2, :cond_31

    return-object v2

    :cond_31
    :goto_31
    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean v0, Lkg/v0$a;->p:Z

    if-nez v0, :cond_3a

    sget-object v0, Lyg/c;->e:Lyg/c;

    return-object v0

    :cond_3a
    sget-boolean v0, Lkg/v0$a;->o:Z

    if-nez v0, :cond_41

    sget-object v0, Lyg/c;->g:Lyg/c;

    return-object v0

    :cond_41
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_4c

    sget-object v0, Lyg/c;->e:Lyg/c;

    return-object v0

    :cond_4c
    sget-object v0, Lvh/p;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5d

    sget-object v0, Lyg/c;->h:Lyg/c;

    return-object v0

    :cond_5d
    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-eqz v0, :cond_66

    sget-object v0, Lyg/c;->g:Lyg/c;

    return-object v0

    :cond_66
    invoke-static {}, Lvh/p;->j()Z

    move-result v0

    if-eqz v0, :cond_6f

    sget-object v0, Lyg/c;->f:Lyg/c;

    return-object v0

    :cond_6f
    sget-object v0, Lyg/c;->g:Lyg/c;

    return-object v0
.end method
