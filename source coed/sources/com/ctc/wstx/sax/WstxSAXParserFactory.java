package com.ctc.wstx.sax;

import a0.a;
import com.ctc.wstx.stax.WstxInputFactory;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public class WstxSAXParserFactory extends SAXParserFactory {
    protected boolean mFeatNsPrefixes;
    protected final WstxInputFactory mStaxFactory;

    public WstxSAXParserFactory() {
        this(new WstxInputFactory());
        this.mStaxFactory.getConfig().doReplaceEntityRefs(false);
    }

    public WstxSAXParserFactory(WstxInputFactory wstxInputFactory) {
        this.mFeatNsPrefixes = false;
        this.mStaxFactory = wstxInputFactory;
        setNamespaceAware(true);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean getFeature(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        SAXFeature sAXFeatureFindByUri = SAXFeature.findByUri(str);
        if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_GENERAL_ENTITIES && sAXFeatureFindByUri != SAXFeature.EXTERNAL_PARAMETER_ENTITIES) {
            if (sAXFeatureFindByUri == SAXFeature.IS_STANDALONE || sAXFeatureFindByUri == SAXFeature.LEXICAL_HANDLER_PARAMETER_ENTITIES) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.NAMESPACES) {
                return this.mStaxFactory.getConfig().willSupportNamespaces();
            }
            if (sAXFeatureFindByUri == SAXFeature.NAMESPACE_PREFIXES) {
                return this.mFeatNsPrefixes;
            }
            if (sAXFeatureFindByUri == SAXFeature.RESOLVE_DTD_URIS) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.STRING_INTERNING) {
                return this.mStaxFactory.getConfig().willInternNames();
            }
            if (sAXFeatureFindByUri == SAXFeature.UNICODE_NORMALIZATION_CHECKING) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.USE_ATTRIBUTES2 || sAXFeatureFindByUri == SAXFeature.USE_LOCATOR2 || sAXFeatureFindByUri == SAXFeature.USE_ENTITY_RESOLVER2) {
                return true;
            }
            if (sAXFeatureFindByUri == SAXFeature.VALIDATION) {
                return this.mStaxFactory.getConfig().willValidateWithDTD();
            }
            if (sAXFeatureFindByUri == SAXFeature.XMLNS_URIS || sAXFeatureFindByUri == SAXFeature.XML_1_1) {
                return true;
            }
            if (sAXFeatureFindByUri == SAXFeature.JDK_SECURE_PROCESSING) {
                return this.mStaxFactory.getConfig().willProcessSecurely();
            }
            throw new SAXNotRecognizedException(a.b("Feature '", str, "' not recognized"));
        }
        return this.mStaxFactory.getConfig().willSupportExternalEntities();
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public SAXParser newSAXParser() {
        return new WstxSAXParser(this.mStaxFactory, this.mFeatNsPrefixes);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0049  */
    /* JADX WARN: Code duplicated, block: B:52:0x0089 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:53:0x008b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:54:0x008c  */
    /* JADX WARN: Code duplicated, block: B:56:0x00ad  */
    /* JADX WARN: Instruction removed from duplicated block: B:54:0x008c, please report this as an issue */
    @Override // javax.xml.parsers.SAXParserFactory
    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException {
        boolean z11;
        SAXFeature sAXFeatureFindByUri = SAXFeature.findByUri(str);
        boolean z12 = false;
        if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_GENERAL_ENTITIES) {
            if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_PARAMETER_ENTITIES) {
                if (sAXFeatureFindByUri == SAXFeature.IS_STANDALONE) {
                    z11 = false;
                    z12 = true;
                } else if (sAXFeatureFindByUri != SAXFeature.LEXICAL_HANDLER_PARAMETER_ENTITIES) {
                    if (sAXFeatureFindByUri == SAXFeature.NAMESPACES) {
                        this.mStaxFactory.getConfig().doSupportNamespaces(z10);
                    } else if (sAXFeatureFindByUri == SAXFeature.NAMESPACE_PREFIXES) {
                        this.mFeatNsPrefixes = z10;
                    } else if (sAXFeatureFindByUri != SAXFeature.RESOLVE_DTD_URIS) {
                        if (sAXFeatureFindByUri == SAXFeature.STRING_INTERNING) {
                            z11 = !z10;
                        } else if (sAXFeatureFindByUri == SAXFeature.UNICODE_NORMALIZATION_CHECKING) {
                            z11 = z10;
                        } else {
                            if (sAXFeatureFindByUri != SAXFeature.USE_ATTRIBUTES2 && sAXFeatureFindByUri != SAXFeature.USE_LOCATOR2 && sAXFeatureFindByUri != SAXFeature.USE_ENTITY_RESOLVER2) {
                                if (sAXFeatureFindByUri == SAXFeature.VALIDATION) {
                                    this.mStaxFactory.getConfig().doValidateWithDTD(z10);
                                } else if (sAXFeatureFindByUri == SAXFeature.XMLNS_URIS) {
                                    z11 = !z10;
                                } else if (sAXFeatureFindByUri != SAXFeature.XML_1_1) {
                                    if (sAXFeatureFindByUri != SAXFeature.JDK_SECURE_PROCESSING) {
                                        throw new SAXNotRecognizedException(a.b("Feature '", str, "' not recognized"));
                                    }
                                    this.mStaxFactory.getConfig().doProcessSecurely(z10);
                                }
                            }
                            z11 = false;
                            z12 = true;
                        }
                    }
                }
            }
            if (!z12) {
                throw new SAXNotSupportedException(a.b("Feature '", str, "' is read-only, can not be modified"));
            }
            if (z11) {
                throw new SAXNotSupportedException("Trying to set invalid value for feature '" + str + "', '" + z10 + "'");
            }
            return;
        }
        this.mStaxFactory.getConfig().doSupportExternalEntities(z10);
        z11 = false;
        if (!z12) {
            throw new SAXNotSupportedException(a.b("Feature '", str, "' is read-only, can not be modified"));
        }
        if (z11) {
            return;
        }
        throw new SAXNotSupportedException("Trying to set invalid value for feature '" + str + "', '" + z10 + "'");
    }
}
