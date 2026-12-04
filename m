Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366885;
	b=hXlBFouE+P7SHTXDETiqYZBr47eph2cs6SL5wchVkOosZacRwRoz2Ae27jfBUvf/7AC+
	 Lm5XCnsRQeFytBZ0hkDLN4cONYX57Te5txSi5HJIXr4ZorzXmuodMw10KBbxw8f25sE+k
	 Rz1yW3dWrBq705wLRfbutqnQRwj/hYKuqdeRs3UyhspKSd5KY47v+P/NbkIpyaBdITXPU
	 LbycDicedtYE18UxJE7t853KaOCpbw7tqm2qgBUBOMj1b8QkyaJCatJ2BCLL1gLr3lQZM
	 ZN515yCpSdXUSadRKMK1L7YBMfdovQP9n5ntgFacMYFM5BiDdthtnGD1mwW/STk7N0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Outbound-Client-TLS:X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=5gSXBKKIWyl1DIn3tr0yclhJCGscpUinhMAhRLTy3eA=;
	b=Lhj2yTYolUEKUk51gH7mn6BCFdT77iC+1ROc8hOvTZVJEB9XfMx/gqwjwnBTRcS6vhoS
	 wvXfucV8AmDOR71hPzXGLaUnC2d1O/Utvw0etIZp1s5bU1V8uFDbxaYZnw/7AQvW1R/Yz
	 WorAErF2ToxZYYiZvID3iVY/O4lv7UjWt3BzyONtzKaahL7RuuIrSGZcW2Vl6qmMze7ls
	 6+NOsGMnDy7K17UEM+RV3YZ0xXPRr2rKK8Wiijr8wQqiogZ+HlS0gq8towQLMAVfbNxA/
	 d/6E7YdYrkQpluK/YvKaGIZ7wD5HSI6K7XH/LB73ygLnLVyivAPCdHOA7+oLrx1lfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Y7wdDUKA;
	arc=none smtp.remote-ip=173.38.203.53
Received: from aer-iport-3.cisco.com (aer-iport-3.cisco.com [173.38.203.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E522606A32C
	for <connman@lists.linux.dev>; Fri,  4 Dec 2026 06:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E522606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=Y7wdDUKA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=13483; q=dns/txt;
  s=iport01; t=1796366884; x=1797576484;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5gSXBKKIWyl1DIn3tr0yclhJCGscpUinhMAhRLTy3eA=;
  b=Y7wdDUKANv0USViF8wa2eXWDqNzLaq+eMfM/GSEm8VJ8JxHvRchTXngg
   kN56zD534jIPgJuYwV3z5NX11GID/rom5KCmFmEnXZTgGtLchJJJvQT8V
   ZFkexM6tEc3tnPxJTuUp+yRxmBXnLQt6AHBP+fc9LiJGn9co9KWR4ToT9
   Aeiy+3uFDnx1auuKIbSyDZRfY8XMpA13iw6HgJ/p9Lwc+Xu2wXHEBe78U
   P7QksOoJtArfWccJdrj4ByPHjolyIbAY3AsSaMX2WcaXLgL3IbhKUoeDg
   PV3UDGmNbZI0CJGCbU9hpxgsa+p0qzlFBKzQA8e755jyufWHM13+VA5oX
   w==;
X-CSE-ConnectionGUID: 7TRtjAR7RkOIBF7r6ksAeg==
X-CSE-MsgGUID: bxltBhkyRnmb4b/+55+crA==
X-IPAS-Result: =?us-ascii?q?A0BFAgBFYRJr/9BK/pBaHgEBCxIMggULgld1YUJJlk0Dn?=
 =?us-ascii?q?iqBfg8BAQEPRA0EAQGCEoJzAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZATAgEDJwsBRhAgMSsrGYMCAYJ0AgERuG6BeTOBA?=
 =?us-ascii?q?eAxAQsUAYE4hUKIJ3aEficbG4FygRWDaoQbEIZeBIINFYEMgXJkgh6JcYFKi?=
 =?us-ascii?q?VVIgR4DWSwBVRMNCgsHBYFoAzUSKhVuMh2BIzsXgQcbBgWBHIEegRKBA1uBK?=
 =?us-ascii?q?yZdASGBBoF2AoJRggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VD?=
 =?us-ascii?q?GcLGgVhCAINDHI5EDAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQc0GA1IE?=
 =?us-ascii?q?Sw3FRkEPm4HlHp4giAHATBdARMYFy81HTlqE5MpkAmCIZ9wgSEKKIN7jCWVO?=
 =?us-ascii?q?xozhASBV5JDklQBmQiLOIJTlXddhGuBaDyBWXAVO4JnCQpAGQ+OKwMWgXiBa?=
 =?us-ascii?q?IMqgWmBPcdBJDUCAQE5AQEHAgcOAwuBaJABgX8BAQ?=
IronPort-Data: A9a23:SMI5Ma/yKfu+NmkZaYaHDrUD2n+TJUtcMsCJ2f8bNWPcYEJGY0x3z
 2UfCzyGOfvbMTDxLo8lbti39R4Hv5DWy9dlHVNt+CtEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDpPs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2lpAbcE+M9NXltN0
 t0yBm8XMBOYru+5lefTpulE3qzPLeHiMZlavjRryivUSK55B5vCWK7No9Rf2V/chOgXQaqYP
 ZdFL2UzKk6YM3WjOX9PYH46tO6znnDldjRCgFmUvqEwpWPUyWSd1ZCzaoCPIIzTGa25mG6St
 mba1WT6EyscMdbDw33Gry/vjfXmyHaTtIU6UefQGuRRqFaNy0QQBQcQWF/9puO24ma1XNRZL
 kUS0i4vtrQpskiqSMTtGRG1vhastxgQWt9RDsUi7UeIx8LpDx2xD2UeCzoEY9s8uYpuGnoh1
 0SCmJXiAjkHXKCpdE9xP4y89VuaURX550dbDcPYZWPpO+Xenbw=
IronPort-HdrOrdr: A9a23:1bap5aoUBsraZo0+otU0y+8aV5oJeYIsimQD101hICG9vPb2qy
 nIpoV96faaslcssR0b9OxofZPwI080lqQFhbX5Q43DYOCOggLBR+tfBMnZsljd8kbFmNK1u5
 0NT0EHMqySMXFKyeDn/QK/D9EshPOD8KyumKPi6k0Fd3ANV0mlhD0Jcjpy1SZNNXB7OaY=
X-Talos-CUID: 9a23:68wIFWwt64kyqxtgrKtlBgVLJvo5cFTnk03TBG6SJzlzFr6OYFKfrfY=
X-Talos-MUID: 9a23:hm19dwhBfWHXO1LJPahYTcMpPtds/46uC1E3l5AM58PDdnEteDyHpWHi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,77,1794873600"; 
   d="scan'208";a="62222814"
Received: from aer-l-core-07.cisco.com ([144.254.74.208])
  by aer-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 06:47:54 +0000
Received: from sjc-ads-20495.cisco.com (sjc-ads-20495.cisco.com [171.70.188.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (4096 bits) client-digest SHA256)
	(Client CN "ciscoit-managed-infra-smtp-auth.cisco.com", Issuer "Internal Private TLS SubCA" (verified OK))
	by aer-l-core-07.cisco.com (Postfix) with ESMTPS id E479F1800025B;
	Fri,  4 Dec 2026 06:47:53 +0000 (GMT)
Received: by sjc-ads-20495.cisco.com (Postfix, from userid 1877012)
	id 8E318CC1634; Thu,  3 Dec 2026 22:47:52 -0800 (PST)
From: "Ashishkumar Parmar X (asparmar - E INFOCHIPS PRIVATE LIMITED at Cisco)" <asparmar@cisco.com>
To: andimiu@pm.me
Cc: connman@lists.linux.dev,
	cve@kernel.org,
	deeratho@cisco.com,
	vchavda@cisco.com,
	Ashishkumar Parmar <asparmar@cisco.com>
Subject: [PATCH] gdhcp: bound DHCPv6 domain-list parsing
Date: Thu,  3 Dec 2026 22:47:42 -0800
Message-Id: <20261204064742.3198380-1-asparmar@cisco.com>
X-Mailer: git-send-email 2.35.6
In-Reply-To: <179274561161.81299.4579745057858200074@pm.me>
References: <179274561161.81299.4579745057858200074@pm.me>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: VERIFIED;sjc-ads-20495.cisco.com [171.70.188.248];TLSv1.3;TLS_AES_256_GCM_SHA384;256;ciscoit-managed-infra-smtp-auth.cisco.com
X-Outbound-SMTP-Client: 171.70.188.248, sjc-ads-20495.cisco.com
X-Outbound-Node: aer-l-core-07.cisco.com

From: Ashishkumar Parmar <asparmar@cisco.com>

get_domains() copies a fixed NS_MAXDNAME bytes from the DHCPv6
domain-list option and follows label lengths without checking the
remaining bytes. A short option can make the copy read beyond its
input, while a malformed length can move the label walk beyond the
stack buffer.

Bound the copy by the remaining option length. Check each label length
and the terminating zero in the original option bytes before adding a
name. Reading those bytes from the option prevents strncpy() padding
from masquerading as a wire terminator. Reject label lengths above 63
and NUL bytes within labels before constructing the returned C string.
Reject ASCII whitespace in labels because ConnMan writes the returned
domains into resolv.conf without escaping; a newline could inject a
second directive. Limit each encoded domain name to 255 bytes,
including its root label. Return an empty-string entry for a root
domain, including a root-only list.

Add tests for root domains, malformed labels, NUL and whitespace in
labels, an injected resolv.conf line, and the 255/256-byte wire-name
boundary. Cover a nonterminated 1025-byte option that triggers the
original out-of-bounds walk, and a valid multi-name option longer than
255 bytes.

This adapts Andrei Miu's proposed fix:
<https://lore.kernel.org/connman/179274561161.81299.4579745057858200074@pm.me/>

Fixes: bb06c47101ca24 ("gdhcp: Domain search list DHCPv6 option is checked")
CVE: CVE-2026-115863

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
---
 Makefile.am               |  12 +-
 gdhcp/client.c            |  31 +-----
 gdhcp/domains.c           |  81 ++++++++++++++
 gdhcp/domains.h           |  16 +++
 unit/test-gdhcp-domains.c | 223 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 332 insertions(+), 31 deletions(-)
 create mode 100644 gdhcp/domains.c
 create mode 100644 gdhcp/domains.h
 create mode 100644 unit/test-gdhcp-domains.c

diff --git a/Makefile.am b/Makefile.am
index 23c5dabe..7966cf48 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -36,7 +36,8 @@ if BACKTRACE
 backtrace_sources = src/backtrace.c
 endif
 
-gdhcp_sources = gdhcp/gdhcp.h gdhcp/common.h gdhcp/common.c gdhcp/client.c \
+gdhcp_sources = gdhcp/gdhcp.h gdhcp/common.h gdhcp/common.c gdhcp/domains.h \
+		gdhcp/domains.c gdhcp/client.c \
 		gdhcp/server.c gdhcp/unaligned.h
 
 gweb_sources = gweb/gweb.h gweb/gweb.c gweb/gresolv.h gweb/gresolv.c
@@ -325,8 +326,15 @@ unit_test_ippool_LDADD = gdbus/libgdbus-internal.la \
 
 LOG_DRIVER = env AM_TAP_AWK='$(AWK)' $(SHELL) \
 			$(top_srcdir)/build-aux/tap-driver.sh
+LOG_COMPILER = $(SHELL) -c 'exec "$$@" --tap' --
 
-TESTS = unit/test-ippool
+noinst_PROGRAMS += unit/test-gdhcp-domains
+
+unit_test_gdhcp_domains_SOURCES = gdhcp/domains.h gdhcp/domains.c \
+		unit/test-gdhcp-domains.c
+unit_test_gdhcp_domains_LDADD = @GLIB_LIBS@
+
+TESTS = unit/test-ippool unit/test-gdhcp-domains
 
 if WISPR
 noinst_PROGRAMS += tools/wispr
diff --git a/gdhcp/client.c b/gdhcp/client.c
index 976773ac..1683b0cc 100644
--- a/gdhcp/client.c
+++ b/gdhcp/client.c
@@ -48,6 +48,7 @@
 #include "../src/shared/arp.h"
 #include "gdhcp.h"
 #include "common.h"
+#include "domains.h"
 
 #define DISCOVER_TIMEOUT 5
 #define DISCOVER_RETRIES 6
@@ -2205,34 +2206,6 @@ static GList *get_addresses(GDHCPClient *dhcp_client,
 	return list;
 }
 
-static GList *get_domains(int maxlen, unsigned char *value)
-
-{
-	GList *list = NULL;
-	int pos = 0;
-	unsigned char *c;
-	char dns_name[NS_MAXDNAME + 1];
-
-	if (!value || maxlen < 3)
-		return NULL;
-
-	while (pos < maxlen) {
-		strncpy(dns_name, (char *)&value[pos], NS_MAXDNAME);
-
-		c = (unsigned char *)dns_name;
-		while (c && *c) {
-			int jump;
-			jump = *c;
-			*c = '.';
-			c += jump + 1;
-		}
-		list = g_list_prepend(list, g_strdup(&dns_name[1]));
-		pos += (char *)c - dns_name + 1;
-	}
-
-	return g_list_reverse(list);
-}
-
 static GList *get_dhcpv6_option_value_list(GDHCPClient *dhcp_client,
 					int code, int len,
 					unsigned char *value,
@@ -2276,7 +2249,7 @@ static GList *get_dhcpv6_option_value_list(GDHCPClient *dhcp_client,
 		break;
 
 	case G_DHCPV6_DOMAIN_LIST:
-		list = get_domains(len, value);
+		list = gdhcp_get_domains(len, value);
 		break;
 
 	default:
diff --git a/gdhcp/domains.c b/gdhcp/domains.c
new file mode 100644
index 00000000..a7846c35
--- /dev/null
+++ b/gdhcp/domains.c
@@ -0,0 +1,81 @@
+/*
+ * DHCPv6 domain-list parser.
+ *
+ * This program is free software; you can redistribute it and/or modify
+ * it under the terms of the GNU General Public License version 2 as
+ * published by the Free Software Foundation.
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <resolv.h>
+#include <string.h>
+
+#include "domains.h"
+
+#define DNS_MAX_WIRE_NAME 255
+
+GList *gdhcp_get_domains(int maxlen, unsigned char *value)
+{
+	GList *list = NULL;
+	int pos = 0;
+	char dns_name[NS_MAXDNAME + 1];
+
+	if (!value || maxlen < 1)
+		return NULL;
+
+	while (pos < maxlen) {
+		int name_len = maxlen - pos;
+		int label_pos = 0;
+
+		if (name_len > NS_MAXDNAME)
+			name_len = NS_MAXDNAME;
+		/* RFC 1035 limits each encoded name, including root, to 255 bytes. */
+		if (name_len > DNS_MAX_WIRE_NAME)
+			name_len = DNS_MAX_WIRE_NAME;
+
+		strncpy(dns_name, (char *)&value[pos], name_len);
+		dns_name[name_len] = '\0';
+
+		/* Read label lengths from the option, not the padded copy. */
+		while (label_pos < name_len && value[pos + label_pos]) {
+			int jump = value[pos + label_pos];
+			int remaining = name_len - label_pos;
+			int i;
+
+			/* A label needs its length byte, payload, and a root terminator. */
+			if (jump > 63 || jump + 1 >= remaining)
+				goto malformed;
+
+			/* NUL truncates the result; whitespace corrupts resolv.conf. */
+			for (i = 0; i < jump; i++) {
+				unsigned char c = value[pos + label_pos + 1 + i];
+
+				if (c == '\0' || c == ' ' ||
+						(c >= '\t' && c <= '\r'))
+					goto malformed;
+			}
+
+			dns_name[label_pos] = '.';
+			label_pos += jump + 1;
+		}
+
+		/* The option must contain the zero-length root label. */
+		if (label_pos == name_len)
+			goto malformed;
+
+		if (label_pos == 0)
+			list = g_list_prepend(list, g_strdup(""));
+		else
+			list = g_list_prepend(list, g_strdup(&dns_name[1]));
+		pos += label_pos + 1;
+	}
+
+	return g_list_reverse(list);
+
+malformed:
+	g_list_free_full(list, g_free);
+	return NULL;
+}
diff --git a/gdhcp/domains.h b/gdhcp/domains.h
new file mode 100644
index 00000000..b4ee6969
--- /dev/null
+++ b/gdhcp/domains.h
@@ -0,0 +1,16 @@
+/*
+ * DHCPv6 domain-list parser.
+ *
+ * This program is free software; you can redistribute it and/or modify
+ * it under the terms of the GNU General Public License version 2 as
+ * published by the Free Software Foundation.
+ */
+
+#ifndef __G_DHCP_DOMAINS_H
+#define __G_DHCP_DOMAINS_H
+
+#include <glib.h>
+
+GList *gdhcp_get_domains(int maxlen, unsigned char *value);
+
+#endif /* __G_DHCP_DOMAINS_H */
diff --git a/unit/test-gdhcp-domains.c b/unit/test-gdhcp-domains.c
new file mode 100644
index 00000000..cdd43c76
--- /dev/null
+++ b/unit/test-gdhcp-domains.c
@@ -0,0 +1,223 @@
+/*
+ * DHCPv6 domain-list parser regression tests.
+ *
+ * This program is free software; you can redistribute it and/or modify
+ * it under the terms of the GNU General Public License version 2 as
+ * published by the Free Software Foundation.
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <glib.h>
+#include <string.h>
+
+#include "../gdhcp/domains.h"
+
+static void test_root_domain_only(void)
+{
+	unsigned char value[] = { 0 };
+	GList *domains = gdhcp_get_domains(sizeof(value), value);
+
+	g_assert_nonnull(domains);
+	g_assert_cmpuint(g_list_length(domains), ==, 1);
+	g_assert_cmpstr(domains->data, ==, "");
+	g_list_free_full(domains, g_free);
+}
+
+static void test_root_domain_followed_by_domain(void)
+{
+	unsigned char value[] = {
+		0,
+		7, 'e', 'x', 'a', 'm', 'p', 'l', 'e',
+		3, 'c', 'o', 'm', 0,
+	};
+	GList *domains = gdhcp_get_domains(sizeof(value), value);
+
+	g_assert_nonnull(domains);
+	g_assert_cmpuint(g_list_length(domains), ==, 2);
+	g_assert_cmpstr(domains->data, ==, "");
+	g_assert_cmpstr(domains->next->data, ==, "example.com");
+	g_list_free_full(domains, g_free);
+}
+
+static void test_truncated_label(void)
+{
+	unsigned char value[] = { 4, 't', 'e' };
+
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_missing_terminator(void)
+{
+	unsigned char value[] = { 3, 'f', 'o', 'o' };
+
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_padding_is_not_wire_terminator(void)
+{
+	unsigned char value[] = { 1, 'a', 3, 'f', '\0', 'x', 1, '\0' };
+
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_embedded_nul_in_label(void)
+{
+	unsigned char value[] = { 3, 'a', '\0', 'b', 0 };
+
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_whitespace_in_label(void)
+{
+	static const unsigned char whitespace[] = {
+		' ', '\t', '\n', '\r', '\v', '\f',
+	};
+	unsigned char value[] = { 3, 'a', ' ', 'b', 0 };
+	unsigned int i;
+
+	for (i = 0; i < sizeof(whitespace); i++) {
+		value[2] = whitespace[i];
+		g_assert_null(gdhcp_get_domains(sizeof(value), value));
+	}
+}
+
+static void test_resolv_conf_line_injection(void)
+{
+	unsigned char value[] = {
+		20, 'a', '\n',
+		'n', 'a', 'm', 'e', 's', 'e', 'r', 'v', 'e', 'r',
+		' ', '1', '.', '2', '.', '3', '.', '4', 0,
+	};
+
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_printable_punctuation_in_label(void)
+{
+	unsigned char value[] = { 7, 'f', 'o', 'o', '_', 'b', 'a', 'r', 0 };
+	GList *domains = gdhcp_get_domains(sizeof(value), value);
+
+	g_assert_nonnull(domains);
+	g_assert_cmpuint(g_list_length(domains), ==, 1);
+	g_assert_cmpstr(domains->data, ==, "foo_bar");
+	g_list_free_full(domains, g_free);
+}
+
+static void test_invalid_label_length(void)
+{
+	unsigned char value[194];
+
+	memset(value + 1, 'a', 64);
+	value[0] = 64;
+	value[65] = 0;
+	g_assert_null(gdhcp_get_domains(66, value));
+
+	memset(value + 1, 'a', 192);
+	value[0] = 0xc0;
+	value[193] = 0;
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_wire_name_length_limit(void)
+{
+	unsigned char value[256];
+	GList *domains;
+	int pos = 0;
+	int i;
+
+	for (i = 0; i < 3; i++) {
+		value[pos++] = 63;
+		memset(value + pos, 'a' + i, 63);
+		pos += 63;
+	}
+	value[pos++] = 61;
+	memset(value + pos, 'd', 61);
+	pos += 61;
+	value[pos++] = 0;
+
+	g_assert_cmpint(pos, ==, 255);
+	domains = gdhcp_get_domains(pos, value);
+	g_assert_nonnull(domains);
+	g_assert_cmpuint(g_list_length(domains), ==, 1);
+	g_assert_cmpuint(strlen(domains->data), ==, 253);
+	g_list_free_full(domains, g_free);
+
+	/* Extend the last label by one byte: root is now byte 256. */
+	value[192] = 62;
+	value[254] = 'd';
+	value[255] = 0;
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_nonterminated_long_option(void)
+{
+	unsigned char value[1025];
+
+	memset(value, 63, sizeof(value));
+	g_assert_null(gdhcp_get_domains(sizeof(value), value));
+}
+
+static void test_multiple_names_in_long_option(void)
+{
+	unsigned char value[258];
+	GList *domains;
+	GList *entry;
+	int pos = 0;
+	int i;
+
+	for (i = 0; i < 2; i++) {
+		value[pos++] = 63;
+		memset(value + pos, 'a' + i, 63);
+		pos += 63;
+		value[pos++] = 63;
+		memset(value + pos, 'c' + i, 63);
+		pos += 63;
+		value[pos++] = 0;
+	}
+
+	g_assert_cmpint(pos, ==, sizeof(value));
+	domains = gdhcp_get_domains(sizeof(value), value);
+	g_assert_nonnull(domains);
+	g_assert_cmpuint(g_list_length(domains), ==, 2);
+	for (entry = domains; entry; entry = entry->next) {
+		g_assert_cmpuint(strlen(entry->data), ==, 127);
+		g_assert_cmpint(((char *)entry->data)[63], ==, '.');
+	}
+	g_list_free_full(domains, g_free);
+}
+
+int main(int argc, char *argv[])
+{
+	g_test_init(&argc, &argv, NULL);
+
+	g_test_add_func("/gdhcp/domains/root-only", test_root_domain_only);
+	g_test_add_func("/gdhcp/domains/root-followed-by-domain",
+			test_root_domain_followed_by_domain);
+	g_test_add_func("/gdhcp/domains/truncated-label",
+			test_truncated_label);
+	g_test_add_func("/gdhcp/domains/missing-terminator",
+			test_missing_terminator);
+	g_test_add_func("/gdhcp/domains/padding-is-not-wire-terminator",
+			test_padding_is_not_wire_terminator);
+	g_test_add_func("/gdhcp/domains/embedded-nul-in-label",
+				test_embedded_nul_in_label);
+	g_test_add_func("/gdhcp/domains/whitespace-in-label",
+				test_whitespace_in_label);
+	g_test_add_func("/gdhcp/domains/resolv-conf-line-injection",
+				test_resolv_conf_line_injection);
+	g_test_add_func("/gdhcp/domains/printable-punctuation-in-label",
+				test_printable_punctuation_in_label);
+	g_test_add_func("/gdhcp/domains/invalid-label-length",
+				test_invalid_label_length);
+	g_test_add_func("/gdhcp/domains/wire-name-length-limit",
+				test_wire_name_length_limit);
+	g_test_add_func("/gdhcp/domains/nonterminated-long-option",
+				test_nonterminated_long_option);
+	g_test_add_func("/gdhcp/domains/multiple-names-in-long-option",
+				test_multiple_names_in_long_option);
+
+	return g_test_run();
+}
-- 
2.35.6

