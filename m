Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418865;
	b=W+Ao2qD+afC4kSRNVUaZDHa5V//Cd19Qc7K0nMdw04qGZnpotxanvCkTDkCuAh5YXe4+
	 0rhwpCBeBMQndJJR7UsClTlNfDIC/VpkYD83GaNWSZVk4nArmzDw502y6y0BPqSV6YEPo
	 b5xoDFrOV9cLrnPW6JXLqUH3wpXsskROE8VA1V5BJKXyMoS0MRQekNeTBysTipgOd4ZG5
	 wLA5MrFd9BRxXfvR3X8+hnU2hqW0IioAOabj3rWl49fD3KnUWxUhUvq2H6/PACtBHeR51
	 r4ddmbHatRKM1MfUJ9W2l5RxZlobUHCskyxM95sGgUl0FehsdTDlfZgQYwu8CiFiREg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=5jYuANVTaIB+PxNLn9fRUApbkPiua29UaeV+nEjoZMs=;
	b=rSkIudy54Qr3F3HVZq27UvzAg1cyh84D8qTelDkaqtTEv3YNZpSO8vbqXEY8fTe7oDUv
	 rjt/VnAL/Y9u44aH5ioNMK90ccPImc+bZfXen8mlNwXRlcq41QoJgwYnK9Z91OcOtDz1P
	 DH8oNjpw91hgkSqRW2Q7nzV2SdQIPJ0OgDR3T9MQRCFF/mrmevSgSRUuioX7kAlU1mpBQ
	 lFNSAPxQd9jmDhCRsjrD0PbKvtJbpO8eyfD7qKRB5Qf4BBD+ybj2P5QHcipUGGVzwM4TW
	 N0gHDGvibjirAZ5l3BZ8bV+Iyc3pgwN5e9/hs+kmDXvsoBMMtFmmtKVfD/4AwI4Kexg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="Q0w4Ll/g";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1537606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1537606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=Q0w4Ll/g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=5jYuANVTaIB+PxNLn9fRUApbkPiua29UaeV+nEjoZMs=; b=Q0w4Ll/gy7w+3pbdprP0SZmUzN
	D/sMfGnFFFlpKG18fKT9z+qy5rAnQFH/E7KmgiNsKDhMYmk9fIGJ1avzISmtb6yeCUKLKEg168w4P
	woIL68EjJSHrDcBTieLyUyyrk+bd06pG/v3c/LOMukaflHSUjAaMTRG6ZouVIaDiGTCtU3saBx8YI
	SO57K1OyzhIX63snEUsluBrn8AdyArQ1Eate3I5BbScNs6p7MBsyYS/sM3lMwVUiEW6kPjpAe3i2W
	HpVwu1cOQzGiBt0DVeNTPkgq5kjZYPXEFORDX5su3KpkAWJRYnYgkIl++RZ148ShIhxlXoiUF4KPF
	d2sEs6Tw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkk-0000000BFTK-2VIn
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:02 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 13/41] main: Add support for setting user dirs via D-Bus
Date: Wed, 16 Dec 2026 12:58:45 +0200
Message-ID: <20261216105953.1634433-14-jussi.laakkonen@jolla.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
References: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.5 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.87)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: RCPT_COUNT_ONE(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: BAYES_HAM(-2.87); Message probably ham, probability:  [99.46%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-14-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Support user changing and use __connman_storage_create_dir() for general
storage dir creation.

Use __connman_service_load_services() for service loading and
__connman_service_unload_services() for service unloading functions. Use
__connman_technology_disable_all() for preparing user change to disable
all technologies before storage path is changed and
__connman_technology_enable_from_config() for restoring the states for
the technology types from the new config after change is done.
---
 src/main.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/src/main.c b/src/main.c
index 7499a2ac..bc3f8401 100644
--- a/src/main.c
+++ b/src/main.c
@@ -1217,6 +1217,13 @@ unsigned int connman_timeout_browser_launch(void)
 	return connman_settings.timeout_browserlaunch;
 }
 
+static struct connman_storage_callbacks storage_callbacks = {
+	.pre =		__connman_technology_disable_all,
+	.unload =	__connman_service_unload_services,
+	.load =		__connman_service_load_services,
+	.post =		__connman_technology_enable_from_config,
+};
+
 int main(int argc, char *argv[])
 {
 	GOptionContext *context;
@@ -1251,14 +1258,6 @@ int main(int argc, char *argv[])
 		}
 	}
 
-	if (mkdir(STORAGEDIR, S_IRUSR | S_IWUSR | S_IXUSR |
-				S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create storage directory");
-	}
-
-	umask(0077);
-
 	main_loop = g_main_loop_new(NULL, FALSE);
 
 	signal = setup_signalfd();
@@ -1292,10 +1291,13 @@ int main(int argc, char *argv[])
 				connman_settings.storage_dir_permissions,
 				connman_settings.storage_file_permissions);
 
-	if (g_mkdir_with_parents(STORAGEDIR,
-			connman_settings.storage_dir_permissions) < 0) {
-		if (errno != EEXIST)
-			perror("Failed to create storage directory");
+	if (__connman_storage_create_dir(STORAGEDIR,
+				connman_settings.storage_dir_permissions)) {
+		connman_error("failed to create storage directory");
+	} else {
+		if (__connman_storage_register_dbus(STORAGE_DIR_TYPE_MAIN,
+					&storage_callbacks))
+			connman_error("failed to register storage D-Bus");
 	}
 
 	umask(connman_settings.umask);
-- 
2.47.3

