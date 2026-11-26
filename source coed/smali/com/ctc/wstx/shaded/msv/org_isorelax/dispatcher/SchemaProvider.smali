###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider)
.class public interface abstract Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;
.super Ljava/lang/Object;


# virtual methods
.method public abstract createTopLevelVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
.end method

.method public abstract getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;
.end method

.method public abstract getSchemata()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;
.end method

.method public abstract iterateNamespace()Ljava/util/Iterator;
.end method
