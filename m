Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418836;
	b=tk5AfLYx1cY6tmQqWM4FpFr87ElL8Fg/MyT5fIKXwE0VGlUTX7HoWOARAtFzUF+ePmGT
	 aXQLhop2YU3cHBvR0T4XRJ6HRL5D2pPYJMDr5OExW1l/IIi7+IGwFfIKIVaMcISM56Xuv
	 nz9S8Dmstfo4wLVfDrEdB5yKn/EtFPxzUMthom+DN34Qf6t2qqkqOFnL1Qh8zW0GZ6Fy5
	 UWZBlzTEW9i8qetIBAn3zJr1gi9oO/hWP5PMPrWCQJHbjfMkr5JlauD6UOq5ZqCfnaO70
	 YZiqXWbfLxycfsFNiIXMx7W1uC8zE19HQYXGL5MGT+KCCjR15jW3GUP7KR4Nmkv6B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418836;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=iDhr3X/CeWerBEklRgErmCUH5ry3eG9uMjJMrR4Nx8U=;
	b=e7semAg0XgLoIVx8WTfuMYPXozsv2VMvfv0yEPOV3/SwE4Yh4SrqpOK6B7Hk4AZKeV3d
	 MxHG5KugfcmpN7tUHLHfydnHUxmFDNpPYbmcMat39WTnp8gmbavzEYSvFy0CnQKtiiaso
	 7/16u0QKnO7bFCCDd6L0upsczAwIXSgpYWCeG2kMFKA+Um0TnPDct8kcKa1p9RT+FslLP
	 /vAK/op2b6U0bBnIZyHMhq8brNgmxtRUuj+ir0RPxPiCsnX5qsWLMZK4i5YEKkSmvG5Wc
	 pr4vgfDWMDom1EWM9a64sAPDti/mhbrcbGKdJ+KPGgwGPZ+baYnBSCb/wJ2H4oZXPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=OcJ1uQJt;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BBA606A31F
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=OcJ1uQJt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=iDhr3X/CeWerBEklRgErmCUH5ry3eG9uMjJMrR4Nx8U=; b=OcJ1uQJt1J4DCEdeXaGyAt/P9A
	9lrWcBx4HkOmKBDgXTsrH2nmpYxI2DDlIHpeL8bn8CV91SaS4zUGnLhBDFF8Mn5Vr4E+32xYJlUk9
	UhixoUi0uUl+CjW3iKupQEuiz0LBDTh35vQ0AtolWi22ZAKODNebpKfM9BGadSRGxl8XG9jWlDCdb
	hxgzLz0nkK2TAs/BTBH8SmldWtodZJKGnllVpkMcZgKlgc38VsDNUY9YF2endNC7074GreViUuCV8
	Chgcb/77qW+6gjxfw2oipna9+SSDiOBmyoyUhw+3GZMjZ5pYSQ99brdqFlEowGSaPfCanVOTVhjP+
	vPiVXZSw==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkG-0000000BFTK-3ZtP
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:33 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 06/41] storage: Add multi-user storage and user changing functionality
Date: Wed, 16 Dec 2026 12:58:38 +0200
Message-ID: <20261216105953.1634433-7-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.2 (-)
X-Rspam-Report: Action: no action
 Symbol: TEXT_WORDS_TRUNCATED(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.63)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: RCPT_COUNT_ONE(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: BAYES_HAM(-2.63); Message probably ham, probability:  [98.35%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-7-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Implement support for multi-user storage directories and changing the
active user for service settings. User-specific WiFi services and VPN
providers are supported, while all other services remain in the system
main storage directory.

The storage root and user storage directory are configurable at build
time. The user storage directory is formed by concatenating the user's
home directory with the configured user storage path. The default system
storage root is used when no alternative is configured. Separate storage
directories are maintained for system and user-specific services and VPN
providers.

Add ChangeUser D-Bus methods to the "net.connman.Storage" and
"net.connman.vpn.Storage" interfaces. The requested UID is verified
using getpwuid() and must belong to a valid system user with a login
shell listed in /etc/shells. Switching to UID 0 (root) restores the
default system storage directories. Attempts to switch to the already
active user or to the main system user when no user-specific storage is
active return the .AlreadyEnabled error.

The user change process is implemented through a set of callbacks that
are executed in a defined order:
  - pre: Prepare the system for the user change by disabling
    technologies and performing required cleanup.
  - unload: Remove the currently loaded services and providers from use.
  - load: Load services and VPN providers from the new storage dirs.
  - post: Restore the newly loaded settings and initialize technologies.
  - finalize: Perform additional actions after completing user change.

Add an internal __connman_storage_change_user() function to allow
initiating user changes outside the D-Bus interface, including from
login manager listeners. The function supports asynchronous completion
through a result callback and reports -EINPROGRESS when the request has
been forwarded to vpnd and is awaiting a reply.

Implement a preparation mechanism for changing the user during early
ConnMan initialization. This allows the storage paths to be set
according to the currently active user before the other components are
initialized. During this phase, the normal preparation, unload, load and
post callbacks are skipped. The user change is subsequently synchronized
with vpnd through D-Bus. If the preparation or the subsequent D-Bus
operation fails, the storage is reverted to the default system user and
storage directories.

Add support for tracking and synchronizing the active UID between
connmand and vpnd. A service watcher detects vpnd restarts and ensures
that the current UID is sent again when vpnd becomes available. This
keeps both processes synchronized even when vpnd crashes during a user
change. Add UID change notification callbacks and a mechanism for
retrieving the D-Bus peer name used for communication.

Limit concurrent user change requests by tracking pending D-Bus calls.
Return EBUSY when another user change is already in progress,
distinguishing this from EALREADY when the requested user is already
active. Add delayed user change handling to recover from temporary D-Bus
and service errors, including timeouts, busy connections, missing vpnd
services and connection errors. These errors must not cause an
unnecessary fallback to the system user, as the pending change can be
retried when communication is available again. Also expose a function
for checking whether a user change is currently in progress.

Improve synchronization of VPN provider loading by allowing the finalize
callback to be updated after storage initialization. This allows
connmand to explicitly request VPN connections from vpnd after the user
change has completed, avoiding situations where VPN signals arrive
before connmand has finished loading the corresponding providers.

Update service and VPN provider retrieval to support both system and
user-specific storage directories. Service retrieval is performed in two
phases, first collecting system services and then including services
from the active user storage directory. System WiFi services are
excluded when user-specific storage is active. VPN provider retrieval
similarly returns providers from the appropriate system or user-specific
storage directory. The correct directory based on the service identifier
is used with the help of a generic getter function.

Extend the load and unload callbacks to handle services and providers
that are manually added or removed while ConnMan is running. Loading
must tolerate already loaded identifiers, allowing the operation to be
called multiple times, while unloading must safely ignore entries that
are no longer present. Unregister service inotify watches before
removing services to prevent duplicate removal attempts when the
corresponding file deletion triggers an inotify event.

Improve storage inotify handling and keyfile cache consistency. Detect
cache pollution when saving keyfiles to prevent subsequent storage_load
operations from returning outdated cached data instead of the contents
written to disk. Remove invalidated cache entries through the inotify
mechanism to ensure that hash table records and their callbacks are
properly cleaned up, avoiding invalid references and potential crashes
during shutdown.

Prevent the use of storage paths containing symlinks or path references.
Validate paths using realpath() and ensure that the resolved path
matches the configured path. This prevents storage directories, service
directories or individual files from referencing locations outside the
intended user storage directory, including other users' files. If a
storage path is invalid, ConnMan continues operating without saving data
to that location. Adjust umask() handling so that it is only changed
when file access is actually required.

Add the required storage directory getters, initialization and cleanup
functions, user change callbacks and D-Bus definitions. Update the build
configuration to support configurable system storage roots and user
storage paths, and use the appropriate storage directories throughout
ConnMan and the VPN daemon.
---
 Makefile.am        |   36 +-
 include/dbus.h     |    3 +
 include/storage.h  |   12 +
 include/vpn-dbus.h |    4 +
 src/connman.h      |   69 +-
 src/storage.c      | 2291 +++++++++++++++++++++++++++++++++++++++++---
 6 files changed, 2236 insertions(+), 179 deletions(-)

diff --git a/Makefile.am b/Makefile.am
index 23c5dabe..360834b4 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -214,8 +214,11 @@ plugindir = $(libdir)/connman/plugins
 
 scriptdir = $(libdir)/connman/scripts
 
-storagedir = $(localstatedir)/lib/connman
-vpn_storagedir = $(localstatedir)/lib/connman-vpn
+storageroot = $(localstatedir)/lib
+
+# Path in users' home dir to use as a storage dir. connman/connman-vpn will
+# be created when omitted.
+userstorage = ".config"
 
 configdir = ${sysconfdir}/connman
 
@@ -236,12 +239,11 @@ endif
 AM_CFLAGS = @DBUS_CFLAGS@ @GLIB_CFLAGS@ \
 				@GNUTLS_CFLAGS@ $(builtin_cflags) \
 				-DCONNMAN_PLUGIN_BUILTIN \
-				-DSTATEDIR=\""$(statedir)"\" \
+				-DDEFAULT_VPN_STATEDIR=\""$(vpn_statedir)"\" \
 				-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
 				-DPLUGINDIR=\""$(build_plugindir)"\" \
 				-DSCRIPTDIR=\""$(build_scriptdir)"\" \
-				-DSTORAGEDIR=\""$(storagedir)\"" \
-				-DVPN_STORAGEDIR=\""$(vpn_storagedir)\"" \
+				-DDEFAULT_STORAGE_ROOT=\""$(storageroot)\"" \
 				-DRUNSTATEDIR=\""$(runstatedir)"\" \
 				-DCONFIGDIR=\""$(configdir)\""
 
@@ -257,9 +259,11 @@ src_connmand_CFLAGS = @DBUS_CFLAGS@ @GLIB_CFLAGS@ \
 				-DSTATEDIR=\""$(statedir)"\" \
 				-DPLUGINDIR=\""$(build_plugindir)"\" \
 				-DSCRIPTDIR=\""$(build_scriptdir)"\" \
-				-DSTORAGEDIR=\""$(storagedir)\"" \
-				-DVPN_STORAGEDIR=\""$(vpn_storagedir)\"" \
-				-DCONFIGDIR=\""$(configdir)\"" \
+				-DDEFAULT_STORAGE_ROOT=\""$(storageroot)"\" \
+				-DDEFAULT_USER_STORAGE=\""$(userstorage)"\" \
+				-DRUNSTATEDIR=\""$(runstatedir)"\" \
+				-DCONFIGDIR=\""$(configdir)"\" \
+				-DDEFAULT_VPN_STATEDIR=\""$(vpn_statedir)"\" \
 				-I$(builddir)/src
 
 EXTRA_DIST = src/genbuiltin src/connman-dbus.conf src/connman-polkit.conf \
@@ -270,13 +274,13 @@ if VPN
 vpn_connman_vpnd_CFLAGS = @DBUS_CFLAGS@ @GLIB_CFLAGS@ \
 				$(builtin_vpn_cflags) \
 				-DCONNMAN_PLUGIN_BUILTIN \
-				-DVPN_STATEDIR=\""$(vpn_statedir)"\" \
+				-DDEFAULT_VPN_STATEDIR=\""$(vpn_statedir)"\" \
 				-DPLUGINDIR=\""$(build_vpn_plugindir)"\" \
 				-DSCRIPTDIR=\""$(build_scriptdir)"\" \
-				-DSTORAGEDIR=\""$(storagedir)\"" \
-				-DVPN_STORAGEDIR=\""$(vpn_storagedir)\"" \
+				-DDEFAULT_STORAGE_ROOT=\""$(storageroot)"\" \
+				-DDEFAULT_USER_STORAGE=\""$(userstorage)"\" \
 				-DRUNSTATEDIR=\""$(runstatedir)"\" \
-				-DCONFIGDIR=\""$(configdir)\"" \
+				-DCONFIGDIR=\""$(configdir)"\" \
 				-I$(builddir)/vpn
 
 endif
@@ -395,11 +399,15 @@ tools_ip6tables_test_SOURCES = $(backtrace_sources) src/log.c src/iptables.c \
 tools_ip6tables_test_LDADD = @GLIB_LIBS@ @XTABLES_LIBS@ -ldl
 
 tools_iptables_unit_CFLAGS = @DBUS_CFLAGS@ @GLIB_CFLAGS@ @XTABLES_CFLAGS@ \
+		-DDEFAULT_USER_STORAGE=\""$(userstorage)"\" \
 		-DIPTABLES_SAVE=\""${IPTABLES_SAVE}"\" \
+		-DIP6TABLES_SAVE=\""${IP6TABLES_SAVE}"\" \
+		-DDEFAULT_STORAGE_ROOT=\""$(storageroot)"\" \
+		-DCONFIGDIR=\""$(testconfigdir)"\"
 		-DIP6TABLES_SAVE=\""${IP6TABLES_SAVE}"\"
 tools_iptables_unit_SOURCES = $(backtrace_sources) src/log.c \
 		src/iptables.c src/firewall-iptables.c src/nat.c \
-		tools/iptables-unit.c
+		src/storage.c tools/iptables-unit.c
 tools_iptables_unit_LDADD = gdbus/libgdbus-internal.la \
 				@GLIB_LIBS@ @DBUS_LIBS@ @XTABLES_LIBS@ -ldl
 
@@ -544,8 +552,6 @@ do_subst = $(AM_V_GEN)$(SED) \
 		-e 's,[@]prefix[@],$(prefix),g' \
 		-e 's,[@]sbindir[@],$(sbindir),g' \
 		-e 's,[@]sysconfdir[@],$(sysconfdir),g' \
-		-e 's,[@]storagedir[@],$(storagedir),g' \
-		-e 's,[@]vpn_storagedir[@],$(vpn_storagedir),g' \
 		-e 's,[@]localstatedir[@],$(localstatedir),g' \
 		-e 's,[@]runstatedir[@],$(runstatedir),g'
 
diff --git a/include/dbus.h b/include/dbus.h
index bcab4189..9cb9a72f 100644
--- a/include/dbus.h
+++ b/include/dbus.h
@@ -46,6 +46,9 @@ extern "C" {
 #define CONNMAN_NOTIFICATION_INTERFACE	CONNMAN_SERVICE ".Notification"
 #define CONNMAN_PEER_INTERFACE		CONNMAN_SERVICE ".Peer"
 
+#define CONNMAN_STORAGE_INTERFACE	CONNMAN_SERVICE ".Storage"
+#define CONNMAN_STORAGE_PATH		"/"
+
 #define CONNMAN_PRIVILEGE_MODIFY	1
 #define CONNMAN_PRIVILEGE_SECRET	2
 
diff --git a/include/storage.h b/include/storage.h
index 4c23a14e..245af0d3 100644
--- a/include/storage.h
+++ b/include/storage.h
@@ -23,6 +23,7 @@
 #define __CONNMAN_STORAGE_H
 
 #include <glib.h>
+#include <stdbool.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -31,6 +32,17 @@ extern "C" {
 gchar **connman_storage_get_services();
 GKeyFile *connman_storage_load_service(const char *service_id);
 
+const char *connman_storage_dir(void);
+const char *connman_storage_vpn_dir(void);
+const char *connman_storage_user_dir(void);
+const char *connman_storage_user_vpn_dir(void);
+const char *connman_storage_dir_for(const char *service_id);
+
+void connman_storage_update_finalize_cb(
+				void (*cb) (uid_t uid, void *user_data),
+				void *user_data);
+bool connman_storage_user_change_in_progress();
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/include/vpn-dbus.h b/include/vpn-dbus.h
index 07743bd0..7c084845 100644
--- a/include/vpn-dbus.h
+++ b/include/vpn-dbus.h
@@ -40,6 +40,9 @@ extern "C" {
 #define VPN_AGENT_INTERFACE		VPN_SERVICE ".Agent"
 #define VPN_TASK_INTERFACE		VPN_SERVICE ".Task"
 
+#define VPN_STORAGE_INTERFACE		VPN_SERVICE ".Storage"
+#define VPN_STORAGE_PATH		"/"
+
 #define VPN_PRIVILEGE_MODIFY		1
 #define VPN_PRIVILEGE_SECRET		2
 
@@ -51,6 +54,7 @@ extern "C" {
 #define VPN_CONNECT2			"Connect2"
 #define VPN_DISCONNECT			"Disconnect"
 #define VPN_REMOVE			"Remove"
+#define VPN_STORAGE_CHANGE_USER		"ChangeUser"
 
 #ifdef __cplusplus
 }
diff --git a/src/connman.h b/src/connman.h
index 3b9a3c3c..ddde0219 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -284,16 +284,64 @@ int __connman_resolvfile_remove(int index, const char *domain, const char *serve
 int __connman_resolver_redo_servers(int index);
 int __connman_resolver_set_mdns(int index, bool enabled);
 
-#define STORAGEDIR __connman_storage_dir()
-#define VPN_STORAGEDIR __connman_vpn_storage_dir()
+#include <connman/storage.h>
+
+#define STORAGEDIR connman_storage_dir()
+#define VPN_STORAGEDIR connman_storage_vpn_dir()
+#define USER_STORAGEDIR connman_storage_user_dir()
+#define USER_VPN_STORAGEDIR connman_storage_user_vpn_dir()
 #define STORAGE_DIR_MODE __connman_storage_dir_mode()
 #define STORAGE_FILE_MODE __connman_storage_file_mode()
 
-const char *__connman_storage_dir(void);
-const char *__connman_vpn_storage_dir(void);
-int __connman_storage_dir_mode(void);
-int __connman_storage_file_mode(void);
-int __connman_storage_init(const char *root, int dir_mode, int file_mode);
+enum connman_storage_dir_type {
+	STORAGE_DIR_TYPE_MAIN	= 0x0001,
+	STORAGE_DIR_TYPE_VPN	= 0x0002,
+	STORAGE_DIR_TYPE_USER	= 0x0004,
+	STORAGE_DIR_TYPE_STATE	= 0x0008,
+};
+
+/*
+ * Callbacks to be use in user change process. Callbacks are executed in the
+ * defined order.
+ */
+struct connman_storage_callbacks {
+	/* Prepare is called to remove all used technologies from use */
+	bool (*pre) (void);
+
+	/* Unload is called to remove all used services/providers from use. */
+	void (*unload) (char **items, int len);
+
+	/* Load is called to load all the new services/providers. */
+	void (*load) (void);
+
+	/* Post callback is to initialize technologies from new settings. */
+	bool (*post) (void);
+
+	/* Finalize callback is to do additional actions after setup. */
+	void (*finalize) (uid_t uid, void *user_data);
+
+	/* Additional data to be passed on finalize callback */
+	void *finalize_user_data;
+
+	/* Callback for notifying about user change. */
+	void (*uid_changed) (uid_t uid);
+
+	const char* (*get_peer_dbus_name) (void);
+};
+
+typedef void (*connman_storage_change_user_result_cb_t)(uid_t uid, int err,
+			void *user_data);
+
+mode_t __connman_storage_dir_mode(void);
+mode_t __connman_storage_file_mode(void);
+int __connman_storage_init(const char *root, const char *user_dir,
+				mode_t dir_mode, mode_t file_mode);
+int __connman_storage_create_dir(const char *dir, mode_t permissions);
+int __connman_storage_register_dbus(enum connman_storage_dir_type type,
+				struct connman_storage_callbacks *callbacks);
+int __connman_storage_change_user(uid_t uid,
+			connman_storage_change_user_result_cb_t cb,
+			void *user_cb_data, bool prepare_only);
 void __connman_storage_cleanup(void);
 GKeyFile *__connman_storage_open_global(void);
 GKeyFile *__connman_storage_load_global(void);
@@ -305,7 +353,7 @@ GKeyFile *__connman_storage_load_provider_config(const char *ident);
 
 int __connman_storage_save_service(GKeyFile *keyfile, const char *ident);
 GKeyFile *__connman_storage_load_provider(const char *identifier);
-void __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier);
+int __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier);
 bool __connman_storage_remove_provider(const char *identifier);
 char **__connman_storage_get_providers(void);
 bool __connman_storage_remove_service(const char *service_id);
@@ -586,6 +634,8 @@ int __connman_technology_set_offlinemode(bool offlinemode);
 bool __connman_technology_get_offlinemode(void);
 void __connman_technology_set_connected(enum connman_service_type type,
 					bool connected);
+bool __connman_technology_disable_all(void);
+bool __connman_technology_enable_from_config(void);
 
 int __connman_technology_add_rfkill(unsigned int index,
 					enum connman_service_type type,
@@ -730,6 +780,9 @@ int __connman_service_init(void);
 void __connman_service_cleanup(void);
 int __connman_service_move(struct connman_service *service,
 				struct connman_service *target, bool before);
+void __connman_service_unload_services(gchar **services, int len);
+void __connman_service_load_services(void);
+
 int __connman_service_load_modifiable(struct connman_service *service);
 
 void __connman_service_list_struct(DBusMessageIter *iter);
diff --git a/src/storage.c b/src/storage.c
index 80573f8c..610f035a 100644
--- a/src/storage.c
+++ b/src/storage.c
@@ -3,6 +3,8 @@
  *  Connection Manager
  *
  *  Copyright (C) 2007-2013  Intel Corporation. All rights reserved.
+ *  Copyright (C) 2019-2020  Jolla Ltd. All rights reserved.
+ *  Copyright (C) 2025-2026  Jolla Mobile Ltd
  *
  *  This program is free software; you can redistribute it and/or modify
  *  it under the terms of the GNU General Public License version 2 as
@@ -28,10 +30,17 @@
 #include <sys/stat.h>
 #include <dirent.h>
 #include <sys/inotify.h>
+#include <pwd.h>
+#include <limits.h>
+#include <stdlib.h>
+
+#include <gdbus.h>
 
 #include <connman/storage.h>
+#include <vpn/vpn.h>
 
 #include "connman.h"
+#include "connman/vpn-dbus.h"
 
 #define SETTINGS	"settings"
 #define DEFAULT		"default.profile"
@@ -43,6 +52,9 @@
 			IN_CREATE | IN_DELETE | IN_MODIFY | IN_MOVED_FROM | \
 			IN_MOVED_TO | IN_OPEN)
 
+/* Delay for the delayed vpnd user change. */
+#define USER_CHANGE_DELAY 200
+
 struct storage_subdir {
 	gchar *name;
 	gboolean has_settings;
@@ -50,12 +62,24 @@ struct storage_subdir {
 
 struct storage_dir_context {
 	gboolean initialized;
+	gboolean user_initialized;
+	gboolean vpn_initialized;
+	gboolean user_vpn_initialized;
+	gboolean only_unload;
 	GList *subdirs;
+	GList *user_subdirs;
+	uid_t current_uid;
 };
 
 static struct storage_dir_context storage = {
 	.initialized = FALSE,
-	.subdirs = NULL
+	.user_initialized = FALSE,
+	.vpn_initialized = FALSE,
+	.user_vpn_initialized = FALSE,
+	.only_unload = FALSE,
+	.subdirs = NULL,
+	.user_subdirs = NULL,
+	.current_uid = 0
 };
 
 struct keyfile_record {
@@ -64,8 +88,16 @@ struct keyfile_record {
 };
 
 static GHashTable *keyfile_hash = NULL;
+static DBusConnection *connection = NULL;
+static DBusPendingCall *vpn_change_call = NULL;
+static const char *dbus_path = NULL;
+static const char *dbus_interface = NULL;
+static struct connman_storage_callbacks *cbs = NULL;
+static guint vpnd_watch = 0;
+static bool send_vpnd_change_user = false;
+static guint delayed_user_change_id = 0;
 
-static void storage_dir_cleanup(void);
+static void storage_dir_cleanup(const char *storagedir, int type);
 
 static void storage_inotify_subdir_cb(struct inotify_event *event,
 					const char *ident,
@@ -75,15 +107,24 @@ static void keyfile_inotify_cb(struct inotify_event *event,
 				const char *ident,
 				gpointer user_data);
 
-gboolean is_service_dir_name(const char *name);
+static gboolean is_service_wifi_dir_name(const char *name);
+
+static gboolean is_service_dir_name(const char *name);
+
+static gboolean is_provider_dir_name(const char *name);
 
-gboolean is_provider_dir_name(const char *name);
+static gboolean is_vpn_dir_name(const char *name);
+
+static gboolean is_vpn_dir(const char *name);
+
+static const char* storagedir_for(const char *name);
 
 static void debug_subdirs(void)
 {
 	GList *l;
 
-	if (!storage.initialized) {
+	if ((!storage.initialized && !storage.user_initialized) ||
+		(storage.vpn_initialized && !storage.user_vpn_initialized)) {
 		DBG("Storage subdirs not initialized.");
 		return;
 	}
@@ -93,8 +134,24 @@ static void debug_subdirs(void)
 		struct storage_subdir *subdir = l->data;
 		DBG("\t%s[%s]", subdir->name,
 			subdir->has_settings ? (
-				is_service_dir_name(subdir->name) ? "S" :
+				is_service_dir_name(subdir->name) ?
+				(is_service_wifi_dir_name(subdir->name) ?
+					"W" : "S") :
+				is_provider_dir_name(subdir->name) ? "P" :
+				is_vpn_dir_name(subdir->name) ? "V" :
+				"X") : "-");
+	}
+	DBG("}");
+	DBG("User storage subdirs: {");
+	for (l = storage.user_subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		DBG("\t%s[%s]", subdir->name,
+			subdir->has_settings ? (
+				is_service_dir_name(subdir->name) ?
+				(is_service_wifi_dir_name(subdir->name) ?
+					"W" : "S") :
 				is_provider_dir_name(subdir->name) ? "P" :
+				is_vpn_dir_name(subdir->name) ? "V" :
 				"X") : "-");
 	}
 	DBG("}");
@@ -157,35 +214,119 @@ static void debug_inotify_event(struct inotify_event *event)
 
 bool service_id_is_valid(const char *id)
 {
-	char *check = g_strdup_printf("%s/service/%s", CONNMAN_PATH, id);
-	bool valid = dbus_validate_path(check, NULL) == TRUE;
+	char *check;
+	bool valid;
+
+	if (!id)
+		return false;
+
+	check = g_strdup_printf("%s/service/%s", CONNMAN_PATH, id);
+
+	valid = dbus_validate_path(check, NULL) == TRUE;
 	if (!valid)
 		DBG("Service ID '%s' is not valid.", id);
+
 	g_free(check);
+
 	return valid;
 }
 
-gboolean is_service_dir_name(const char *name)
+static gboolean is_service_wifi_dir_name(const char *name)
 {
-	DBG("name %s", name);
+	if (!strncmp(name, "wifi_", 5) && service_id_is_valid(name))
+		return TRUE;
+
+	return FALSE;
+}
 
+static gboolean is_service_dir_name(const char *name)
+{
 	if (strncmp(name, "provider_", 9) == 0 || !service_id_is_valid(name))
 		return FALSE;
 
 	return TRUE;
 }
 
-gboolean is_provider_dir_name(const char *name)
+static gboolean is_provider_dir_name(const char *name)
 {
-	DBG("name %s", name);
-
 	if (strncmp(name, "provider_", 9) == 0)
 		return TRUE;
 
 	return FALSE;
 }
 
-gint storage_subdir_cmp(gconstpointer a, gconstpointer b)
+static gboolean is_vpn_dir_name(const char *name)
+{
+	if (strncmp(name, "vpn_", 4) == 0)
+		return TRUE;
+
+	return FALSE;
+}
+
+static gboolean is_vpn_dir(const char *name)
+{
+	if (is_vpn_dir_name(name) || is_provider_dir_name(name))
+		return TRUE;
+
+	return FALSE;
+}
+
+static bool is_user_wifi(const char *name)
+{
+	if (!name)
+		return false;
+
+	return USER_STORAGEDIR && is_service_wifi_dir_name(name);
+}
+
+static bool is_user_vpn(const char *name)
+{
+	if (!name)
+		return false;
+
+	return USER_VPN_STORAGEDIR && is_vpn_dir(name);
+}
+
+static bool is_user_dir(const char *name)
+{
+	return is_user_wifi(name) || is_user_vpn(name);
+}
+
+static GList *subdir_for(const char *name)
+{
+	if (is_user_dir(name))
+		return storage.user_subdirs;
+	else
+		return storage.subdirs;
+}
+
+static const char *storagedir_for(const char *name)
+{
+	DBG("name %s", name);
+
+	if (is_vpn_dir(name)) {
+		if (USER_VPN_STORAGEDIR) {
+			DBG("user VPN %s", USER_VPN_STORAGEDIR);
+			return USER_VPN_STORAGEDIR;
+		}
+
+		DBG("system VPN %s", VPN_STORAGEDIR);
+		return VPN_STORAGEDIR;
+	} else if (service_id_is_valid(name)){
+		if (is_user_wifi(name)) {
+			DBG("user WiFi %s", USER_STORAGEDIR);
+			return USER_STORAGEDIR;
+		}
+
+		DBG("system main %s", STORAGEDIR);
+		return STORAGEDIR;
+	}
+
+	DBG("service %s is not valid", name);
+	return NULL;
+}
+
+static gint storage_subdir_cmp(gconstpointer a, gconstpointer b)
 {
 	const struct storage_subdir *d1 = a;
 	const struct storage_subdir *d2 = b;
@@ -199,7 +340,16 @@ static void storage_subdir_free(gpointer data)
 {
 	struct storage_subdir *subdir = data;
 	DBG("%s", subdir->name);
-	storage.subdirs = g_list_remove(storage.subdirs, subdir);
+
+	if (is_user_dir(subdir->name)) {
+		DBG("removing %s from user subdirs", subdir->name);
+		storage.user_subdirs = g_list_remove(storage.user_subdirs,
+					subdir);
+	} else {
+		DBG("removing %s from system subdirs", subdir->name);
+		storage.subdirs = g_list_remove(storage.subdirs, subdir);
+	}
+
 	g_free(subdir->name);
 	g_free(subdir);
 }
@@ -207,10 +357,18 @@ static void storage_subdir_free(gpointer data)
 static void storage_subdir_unregister(gpointer data)
 {
 	struct storage_subdir *subdir = data;
+	const char *storagedir;
 	gchar *str;
 
 	DBG("%s", subdir->name);
-	str = g_strdup_printf("%s/%s", STORAGEDIR, subdir->name);
+
+	storagedir = storagedir_for(subdir->name);
+	if (!storagedir)
+		return;
+
+	str = g_build_filename(storagedir, subdir->name, NULL);
+	DBG("path %s", str);
+
 	connman_inotify_unregister(str, storage_inotify_subdir_cb, subdir);
 	g_free(str);
 }
@@ -220,6 +378,7 @@ static void storage_subdir_append(const char *name)
 	struct storage_subdir *subdir;
 	struct stat buf;
 	gchar *str;
+	const char *storagedir;
 	int ret;
 
 	DBG("%s", name);
@@ -227,19 +386,38 @@ static void storage_subdir_append(const char *name)
 	subdir = g_new0(struct storage_subdir, 1);
 	subdir->name = g_strdup(name);
 
-	str = g_strdup_printf("%s/%s/%s", STORAGEDIR, subdir->name, SETTINGS);
+	storagedir = storagedir_for(subdir->name);
+	if (!storagedir) {
+		g_free(subdir->name);
+		g_free(subdir);
+		return;
+	}
+
+	str = g_build_filename(storagedir, subdir->name, SETTINGS, NULL);
+	DBG("path %s", str);
+
 	ret = stat(str, &buf);
 	g_free(str);
 	if (ret == 0)
 		subdir->has_settings = TRUE;
 
-	storage.subdirs = g_list_prepend(storage.subdirs, subdir);
+	if (is_user_dir(subdir->name)) {
+		storage.user_subdirs = g_list_prepend(storage.user_subdirs,
+					subdir);
+		DBG("into user subdirs");
+	} else {
+		storage.subdirs = g_list_prepend(storage.subdirs, subdir);
+		DBG("into system subdirs");
+	}
 
-	str = g_strdup_printf("%s/%s", STORAGEDIR, subdir->name);
+	str = g_build_filename(storagedir, subdir->name, NULL);
+	DBG("register with inotify %s", str);
 
 	if (connman_inotify_register(str, storage_inotify_subdir_cb, subdir,
-				storage_subdir_free) != 0)
+				storage_subdir_free) != 0) {
+		DBG("failed to register %s", str);
 		storage_subdir_free(subdir);
+	}
 
 	g_free(str);
 }
@@ -268,15 +446,23 @@ static void storage_inotify_subdir_cb(struct inotify_event *event,
 		DBG("create/move-to %s", event->name);
 		if (!g_strcmp0(event->name, SETTINGS)) {
 			struct stat st;
+			const char *storagedir;
 			gchar *pathname;
-			pathname = g_strdup_printf("%s/%s/%s", STORAGEDIR,
-						subdir->name, event->name);
+
+			storagedir = storagedir_for(subdir->name);
+			if (!storagedir)
+				return;
+
+			pathname = g_build_filename(storagedir, subdir->name,
+						event->name, NULL);
+			DBG("pathname %s", pathname);
+
 			if (stat(pathname, &st) == 0 && S_ISREG(st.st_mode)) {
 				subdir->has_settings = TRUE;
 			}
+
 			g_free(pathname);
 		}
-		return;
 	}
 }
 
@@ -288,7 +474,20 @@ static void storage_inotify_cb(struct inotify_event *event, const char *ident,
 
 	if (event->mask & IN_DELETE_SELF) {
 		DBG("delete self");
-		storage_dir_cleanup();
+
+		storage_dir_cleanup(STORAGEDIR, STORAGE_DIR_TYPE_MAIN);
+		storage_dir_cleanup(VPN_STORAGEDIR, STORAGE_DIR_TYPE_VPN);
+
+		if (USER_STORAGEDIR)
+			storage_dir_cleanup(USER_STORAGEDIR,
+						STORAGE_DIR_TYPE_MAIN |
+						STORAGE_DIR_TYPE_USER);
+
+		if (USER_VPN_STORAGEDIR)
+			storage_dir_cleanup(USER_VPN_STORAGEDIR,
+						STORAGE_DIR_TYPE_VPN |
+						STORAGE_DIR_TYPE_USER);
+
 		return;
 	}
 
@@ -298,38 +497,109 @@ static void storage_inotify_cb(struct inotify_event *event, const char *ident,
 
 	if ((event->mask & IN_DELETE) || (event->mask & IN_MOVED_FROM)) {
 		struct storage_subdir key = { .name = event->name };
+		GList *subdirs;
 		GList *pos;
 
 		DBG("delete/move-from %s", event->name);
-		pos = g_list_find_custom(storage.subdirs, &key,
-					storage_subdir_cmp);
-		if (pos) {
-			storage_subdir_unregister(pos->data);
-			debug_subdirs();
+
+		subdirs = subdir_for(event->name);
+
+		pos = g_list_find_custom(subdirs, &key, storage_subdir_cmp);
+		if (!pos)
+			return;
+
+		/*
+		 * To support manual removal of services as well call the
+		 * unload callback to propagate the notify about the removal
+		 * to proper locations and for the service/provider to be
+		 * removed from the service/provider lists.
+		 */
+		if (cbs && cbs->unload) {
+			bool unload_state = storage.only_unload;
+			char *name = event->name;
+
+			DBG("unloading %s (unload in progress: %s)",
+					name, unload_state ? "y" : "n");
+
+			/*
+			 * To prevent attempt to remove an already removed one
+			 * and to eventually call the unregister set only
+			 * unload mode and restore original mode afterwards.
+			 *
+			 * If the service was not manually removed then the
+			 * unload callback does nothing as the service/provider
+			 * is not found.
+			 */
+			storage.only_unload = TRUE;
+			cbs->unload(&name, 1);
+			storage.only_unload = unload_state;
 		}
 
+		/*
+		 * If the service was manually removed it is removed also from
+		 * subdirs when the unload callback reaches back to service/
+		 * provider removal in unload only mode. But in case it was
+		 * removed using internal functionality it must be removed from
+		 * the subdirs here.
+		 */
+		storage_subdir_unregister(pos->data);
+		debug_subdirs();
+
 		return;
 	}
 
 	if ((event->mask & IN_CREATE) || (event->mask & IN_MOVED_TO)) {
 		DBG("create %s", event->name);
 		storage_subdir_append(event->name);
+
+		/*
+		 * This ensures manually added services/providers are also
+		 * loaded and notified properly.
+		 */
+		if (cbs && cbs->load)
+			cbs->load();
+
 		debug_subdirs();
 		return;
 	}
 }
 
-static void storage_dir_init(void)
+static void storage_dir_init(const char *storagedir, int type)
 {
 	DIR *dir;
 	struct dirent *d;
 
-	if (storage.initialized)
+	if (!storagedir)
 		return;
 
-	DBG("Initializing storage directories.");
+	if (type & STORAGE_DIR_TYPE_MAIN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			if (storage.user_initialized) {
+				DBG("user main already initialized");
+				return;
+			}
+		} else if (storage.initialized) {
+			DBG("system main already initialized");
+			return;
+		}
+	} else if (type & STORAGE_DIR_TYPE_VPN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			if (storage.user_vpn_initialized) {
+				DBG("user VPN already initialized");
+				return;
+			}
+		} else if (storage.vpn_initialized) {
+			DBG("system VPN already initialized");
+			return;
+		}
+	}
+
+	DBG("Initializing storage directories for %s %s (%s)",
+				type & STORAGE_DIR_TYPE_MAIN ? "main" : "vpn",
+				type & STORAGE_DIR_TYPE_USER ? "user" : "sys",
+				storagedir);
 
-	dir = opendir(STORAGEDIR);
+	dir = opendir(storagedir);
 	if (!dir)
 		return;
 
@@ -338,6 +608,16 @@ static void storage_dir_init(void)
 		if (strcmp(d->d_name, ".") == 0 || strcmp(d->d_name, "..") == 0)
 			continue;
 
+		/* Ignore same WiFi networks from system if user is set */
+		if (!(type & STORAGE_DIR_TYPE_USER) &&
+					is_user_wifi(d->d_name)) {
+			DBG("ignore system wifi %s with user set",
+						d->d_name);
+			continue;
+		}
+
+		DBG("add %s", d->d_name);
+
 		switch (d->d_type) {
 		case DT_DIR:
 		case DT_UNKNOWN:
@@ -349,27 +629,85 @@ static void storage_dir_init(void)
 
 	closedir(dir);
 
-	connman_inotify_register(STORAGEDIR, storage_inotify_cb, NULL, NULL);
+	connman_inotify_register(storagedir, storage_inotify_cb, NULL, NULL);
 
-	storage.initialized = TRUE;
+	if (type & STORAGE_DIR_TYPE_MAIN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			DBG("initialized user main");
+			storage.user_initialized = TRUE;
+		} else {
+			DBG("initialized system main");
+			storage.initialized = TRUE;
+		}
+	} else if (type & STORAGE_DIR_TYPE_VPN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			DBG("initialized user VPN");
+			storage.user_vpn_initialized = TRUE;
+		} else {
+			DBG("initialized system VPN");
+			storage.vpn_initialized = TRUE;
+		}
+	}
 
 	DBG("Initialization done.");
 }
 
-static void storage_dir_cleanup(void)
+static void storage_dir_cleanup(const char *storagedir, int type)
 {
-	if (!storage.initialized)
+	if (!storagedir)
 		return;
 
+	if (type & STORAGE_DIR_TYPE_MAIN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			if (!storage.user_initialized) {
+				DBG("user main not initialized");
+				return;
+			}
+		} else if (!storage.initialized) {
+			DBG("system main not initialized");
+			return;
+		}
+	} else if (type & STORAGE_DIR_TYPE_VPN) {
+		if (type & STORAGE_DIR_TYPE_USER) {
+			if (!storage.user_vpn_initialized) {
+				DBG("user VPN not initialized");
+				return;
+			}
+		} else if (!storage.vpn_initialized) {
+			DBG("system VPN not initialized");
+			return;
+		}
+	}
+
 	DBG("Cleaning up storage directories.");
 
-	connman_inotify_unregister(STORAGEDIR, storage_inotify_cb, NULL);
+	connman_inotify_unregister(storagedir, storage_inotify_cb, NULL);
 
-	while (storage.subdirs)
-		storage_subdir_unregister(storage.subdirs->data);
-	storage.subdirs = NULL;
+	if (type & STORAGE_DIR_TYPE_USER) {
+		while (storage.user_subdirs)
+			storage_subdir_unregister(storage.user_subdirs->data);
+		storage.user_subdirs = NULL;
 
-	storage.initialized = FALSE;
+		if (type & STORAGE_DIR_TYPE_MAIN) {
+			DBG("cleanup user main");
+			storage.user_initialized = FALSE;
+		} else if (type & STORAGE_DIR_TYPE_VPN) {
+			DBG("cleanup user VPN");
+			storage.user_vpn_initialized = FALSE;
+		}
+	} else {
+		while (storage.subdirs)
+			storage_subdir_unregister(storage.subdirs->data);
+		storage.subdirs = NULL;
+
+		if (type & STORAGE_DIR_TYPE_MAIN) {
+			DBG("cleanup system main");
+			storage.initialized = FALSE;
+		} else if (type & STORAGE_DIR_TYPE_VPN) {
+			DBG("cleanup system VPN");
+			storage.vpn_initialized = FALSE;
+		}
+	}
 
 	DBG("Cleanup done.");
 }
@@ -448,11 +786,57 @@ static void keyfile_cleanup(void)
 	keyfile_hash = NULL;
 }
 
+static int validate_path(const char *pathname, bool process_enoent)
+{
+	char resolved_path[PATH_MAX] = { 0 };
+
+	/*
+	 * realpath() expands all symbolic links and references and handles
+	 * NULL pathname.
+	 */
+	if (!realpath(pathname, resolved_path)) {
+		switch (errno) {
+		/*
+		 * File does not exist, which is the case when saving. Verify
+		 * the path to avoid using a broken symlink or unaccessible
+		 * file.
+		 */
+		case ENOENT:
+			DBG("path %s is not readable/has missing symlink (%s)",
+						pathname, resolved_path);
+
+			if (!process_enoent)
+				return -ENOENT;
+
+			break;
+		case EACCES:
+		case EIO:
+		case ELOOP:
+		case ENAMETOOLONG:
+		case ENOMEM:
+		case ENOTDIR:
+		default:
+			DBG("realpath() error %d/%s", errno, strerror(errno));
+			return -errno;
+		}
+	}
+
+	/*
+	 * If the paths differ the path most likely contains symlink or is not
+	 * an absolute path.
+	 */
+	if (g_strcmp0(pathname, resolved_path))
+		return -ENOTSUP;
+
+	return 0;
+}
+
 static GKeyFile *storage_load(const char *pathname)
 {
 	struct keyfile_record *record = NULL;
 	GError *error = NULL;
 	GKeyFile *keyfile = NULL;
+	int err;
 
 	DBG("Loading %s", pathname);
 
@@ -462,11 +846,23 @@ static GKeyFile *storage_load(const char *pathname)
 		return g_key_file_ref(record->keyfile);
 	}
 
+	err = validate_path(pathname, false);
+	if (err) {
+		if (err != -ENOENT)
+			connman_warn("file %s is not loaded, path is not "
+						"absolute or contains "
+						"symlink(s), error %s",
+						pathname, strerror(-err));
+
+		return NULL;
+	}
+
 	DBG("No keyfile in cache for %s", pathname);
 	keyfile = g_key_file_new();
 
 	if (!g_key_file_load_from_file(keyfile, pathname, 0, &error)) {
-		DBG("Unable to load %s: %s", pathname, error->message);
+		connman_error("Unable to load %s: %s", pathname,
+							error->message);
 		g_clear_error(&error);
 
 		g_key_file_unref(keyfile);
@@ -485,13 +881,33 @@ static int storage_save(GKeyFile *keyfile, char *pathname)
 	gsize length = 0;
 	GError *error = NULL;
 	int ret = 0;
+	struct keyfile_record *record = NULL;
 	const mode_t perm = STORAGE_FILE_MODE;
-	const mode_t old_mask = umask(~perm & 0777);
+	mode_t old_mask;
+
+	record = g_hash_table_lookup(keyfile_hash, pathname);
+	if (record && record->keyfile != keyfile) {
+		DBG("Keyfile cache pollution. Trying to write different data "
+			"than in cache. Cache %p, writing %p.",
+			record->keyfile, keyfile);
+		/* Cleanup cb set for the keyfile will call keyfile_free(). */
+		keyfile_unregister(record);
+		keyfile_insert(pathname, keyfile);
+	}
+
+	ret = validate_path(pathname, true);
+	if (ret) {
+		connman_warn("file %s is not saved, path is not absolute or "
+					"contains symlink(s)", pathname);
+		return ret;
+	}
 
+	old_mask = umask(~perm & 0777);
 	data = g_key_file_to_data(keyfile, &length, NULL);
 
 	if (!g_file_set_contents(pathname, data, length, &error)) {
-		DBG("Failed to store information: %s", error->message);
+		connman_error("Failed to store information on %s: %s",
+						pathname, error->message);
 		g_error_free(error);
 		ret = -EIO;
 	}
@@ -500,7 +916,7 @@ static int storage_save(GKeyFile *keyfile, char *pathname)
 		ret = chmod(pathname, perm);
 		if (ret < 0) {
 			ret = -errno;
-			DBG("Failed to set permissions 0%o on %s: %s",
+			connman_error("Failed to set permissions 0%o on %s: %s",
 					perm, pathname, strerror(errno));
 		}
 	}
@@ -524,7 +940,8 @@ GKeyFile *__connman_storage_load_global(void)
 	gchar *pathname;
 	GKeyFile *keyfile = NULL;
 
-	pathname = g_strdup_printf("%s/%s", STORAGEDIR, SETTINGS);
+	pathname = g_build_filename(USER_STORAGEDIR ? USER_STORAGEDIR :
+				STORAGEDIR, SETTINGS, NULL);
 	if (!pathname)
 		return NULL;
 
@@ -540,7 +957,11 @@ int __connman_storage_save_global(GKeyFile *keyfile)
 	gchar *pathname;
 	int ret;
 
-	pathname = g_strdup_printf("%s/%s", STORAGEDIR, SETTINGS);
+	if (!keyfile)
+		return -EINVAL;
+
+	pathname = g_build_filename(USER_STORAGEDIR ? USER_STORAGEDIR :
+				STORAGEDIR, SETTINGS, NULL);
 	if (!pathname)
 		return -ENOMEM;
 
@@ -555,7 +976,8 @@ void __connman_storage_delete_global(void)
 {
 	gchar *pathname;
 
-	pathname = g_strdup_printf("%s/%s", STORAGEDIR, SETTINGS);
+	pathname = g_build_filename(USER_STORAGEDIR ? USER_STORAGEDIR :
+				STORAGEDIR, SETTINGS, NULL);
 	if (!pathname)
 		return;
 
@@ -567,9 +989,17 @@ void __connman_storage_delete_global(void)
 GKeyFile *__connman_storage_load_config(const char *ident)
 {
 	gchar *pathname;
-	GKeyFile *keyfile = NULL;
+	const char *storagedir;
+	GKeyFile *keyfile;
+
+	if (!ident)
+		return NULL;
+
+	storagedir =  storagedir_for(ident);
+	if (!storagedir)
+		return NULL;
 
-	pathname = g_strdup_printf("%s/%s.config", STORAGEDIR, ident);
+	pathname = g_strdup_printf("%s/%s.config", storagedir, ident);
 	if (!pathname)
 		return NULL;
 
@@ -583,9 +1013,17 @@ GKeyFile *__connman_storage_load_config(const char *ident)
 GKeyFile *__connman_storage_load_provider_config(const char *ident)
 {
 	gchar *pathname;
+	const char *storagedir;
 	GKeyFile *keyfile = NULL;
 
-	pathname = g_strdup_printf("%s/%s.config", VPN_STORAGEDIR, ident);
+	if (!ident)
+		return NULL;
+
+	storagedir = storagedir_for(ident);
+	if (!storagedir)
+		return NULL;
+
+	pathname = g_strdup_printf("%s/%s.config", storagedir, ident);
 	if (!pathname)
 		return NULL;
 
@@ -596,47 +1034,148 @@ GKeyFile *__connman_storage_load_provider_config(const char *ident)
 	return keyfile;
 }
 
-gchar **connman_storage_get_services(void)
+static gchar **__connman_storage_get_system_services(int *len)
 {
 	gchar **result = NULL;
 	GList *l;
-	int sum, pos;
+	unsigned int subdir_count;
+	unsigned int pos = 0;
 
 	DBG("");
 
 	if (!storage.initialized) {
-		storage_dir_init();
+		DBG("initialize system storage %s", STORAGEDIR);
+		storage_dir_init(STORAGEDIR, STORAGE_DIR_TYPE_MAIN);
 		if (!storage.initialized)
 			return NULL;
 	}
 
-	for (sum = 0, l = storage.subdirs; l; l = l->next) {
-		struct storage_subdir *subdir = l->data;
-		if (is_service_dir_name(subdir->name) && subdir->has_settings)
-			sum++;
-	}
+	subdir_count = g_list_length(storage.subdirs);
+	if (!subdir_count)
+		goto out;
 
-	result = g_new0(gchar *, sum + 1);
+	result = g_new0(gchar *, subdir_count + 1);
 
 	for (pos = 0, l = storage.subdirs; l; l = l->next) {
 		struct storage_subdir *subdir = l->data;
-		if (is_service_dir_name(subdir->name) && subdir->has_settings)
+
+		if (is_user_dir(subdir->name)) {
+			DBG("ignore system WiFi/VPN %s with user storage",
+						subdir->name);
+			continue;
+		}
+
+		if (is_service_dir_name(subdir->name) && subdir->has_settings) {
 			result[pos++] = g_strdup(subdir->name);
+			DBG("keep service %s", subdir->name);
+		} else {
+			DBG("non-service %s - %s settings", subdir->name,
+						subdir->has_settings ?
+						"has" : "no");
+		}
+	}
+
+	DBG("%d system services", pos);
+
+	/* Set the list to correct size */
+	if (subdir_count != pos)
+		result = g_renew(gchar *, result, pos + 1);
+
+out:
+	*len = pos;
+	return result;
+}
+
+static gchar **__connman_storage_get_user_services(gchar **list, int *len)
+{
+	GList *l;
+	unsigned int subdir_count;
+	unsigned int pos;
+	unsigned int count;
+
+	DBG("");
+
+	if (!storage.user_initialized) {
+		storage_dir_init(USER_STORAGEDIR, STORAGE_DIR_TYPE_MAIN |
+					STORAGE_DIR_TYPE_USER);
+		if (!storage.user_initialized)
+			return list;
+	}
+
+	subdir_count = g_list_length(storage.user_subdirs);
+	if (!subdir_count)
+		return list;
+
+	if (!list)
+		list = g_new0(gchar *, subdir_count + 1);
+	else
+		list = g_renew(gchar *, list, *len + subdir_count + 1);
+
+	for (pos = *len, count = 0, l = storage.user_subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+
+		if (!is_user_dir(subdir->name)) {
+			DBG("ignore non-WiFi/VPN %s with user storage",
+						subdir->name);
+			continue;
+		}
+
+		if (is_service_dir_name(subdir->name) &&
+					subdir->has_settings) {
+			DBG("keep WiFi/VPN service %s", subdir->name);
+			list[pos++] = g_strdup(subdir->name);
+			count++;
+		} else {
+			DBG("non-service %s - %s settings", subdir->name,
+						subdir->has_settings ?
+						"has" : "no");
+		}
 	}
 
+	DBG("%d user services", count);
+
+	/* Set list to correct size if all in the user subdirs are not added */
+	if (subdir_count != count)
+		list = g_renew(gchar *, list, pos + 1);
+
+	list[pos] = NULL;
+	*len = pos;
+
+	return list;
+}
+
+gchar **connman_storage_get_services(void)
+{
+	gchar **result = NULL;
+	int len = 0;
+
+	result = __connman_storage_get_system_services(&len);
+	DBG("got %d system services", len);
+
+	result = __connman_storage_get_user_services(result, &len);
+	DBG("got %d system+user services", len);
+
 	return result;
 }
 
 GKeyFile *connman_storage_load_service(const char *service_id)
 {
 	gchar *pathname;
+	const char *storagedir;
 	GKeyFile *keyfile = NULL;
 
-	pathname = g_strdup_printf("%s/%s/%s", STORAGEDIR, service_id, SETTINGS);
+	if (!service_id_is_valid(service_id))
+		return NULL;
+
+	storagedir = storagedir_for(service_id);
+	if (!storagedir)
+		return NULL;
+
+	pathname = g_build_filename(storagedir, service_id, SETTINGS, NULL);
 	if (!pathname)
 		return NULL;
 
-	keyfile =  storage_load(pathname);
+	keyfile = storage_load(pathname);
 	g_free(pathname);
 
 	return keyfile;
@@ -644,104 +1183,206 @@ GKeyFile *connman_storage_load_service(const char *service_id)
 
 int __connman_storage_save_service(GKeyFile *keyfile, const char *service_id)
 {
-	int ret = 0;
-	gchar *pathname, *dirname;
+	int err;
+	gchar *pathname;
+	gchar *dirname;
+	const char *storagedir;
+
+	if (!keyfile || !service_id_is_valid(service_id))
+		return -EINVAL;
 
-	dirname = g_strdup_printf("%s/%s", STORAGEDIR, service_id);
-	if (!dirname)
+	storagedir = storagedir_for(service_id);
+	if (!storagedir) {
+		connman_error("No storagedir, service %s is not saved",
+						service_id);
+		return -EINVAL;
+	}
+
+	dirname = g_build_filename(storagedir, service_id, NULL);
+	if (!dirname) {
+		connman_error("No dirname, service %s, is not saved",
+						service_id);
 		return -ENOMEM;
+	}
 
-	/* If the dir doesn't exist, create it */
-	if (!g_file_test(dirname, G_FILE_TEST_IS_DIR)) {
-		if (mkdir(dirname, STORAGE_DIR_MODE) < 0) {
-			if (errno != EEXIST) {
-				g_free(dirname);
-				return -errno;
-			}
-		}
+	/* Returns 0 on both dir exists or is created */
+	if (g_mkdir_with_parents(dirname, STORAGE_DIR_MODE)) {
+		connman_error("Cannot create dir for service %s, error %s",
+						dirname, strerror(errno));
+		g_free(dirname);
+		return -errno;
 	}
 
-	pathname = g_strdup_printf("%s/%s", dirname, SETTINGS);
+	DBG("Created dir %s", dirname);
+
+	pathname = g_build_filename(dirname, SETTINGS, NULL);
 
 	g_free(dirname);
 
-	ret = storage_save(keyfile, pathname);
+	err = storage_save(keyfile, pathname);
 
 	g_free(pathname);
 
-	return ret;
+	return err;
 }
 
-static bool remove_file(const char *service_id, const char *file)
+static int remove_file(const char *service_id, const char *file)
 {
 	gchar *pathname;
-	bool ret = false;
+	const char *storagedir;
+	int err = 0;
+
+	if (!service_id || !file)
+		return -EINVAL;
 
-	pathname = g_strdup_printf("%s/%s/%s", STORAGEDIR, service_id, file);
+	storagedir = storagedir_for(service_id);
+	if (!storagedir)
+		return -EINVAL;
+
+	pathname = g_build_filename(storagedir, service_id, file, NULL);
 	if (!pathname)
-		return false;
+		return -ENOMEM;
 
-	if (!g_file_test(pathname, G_FILE_TEST_EXISTS)) {
-		ret = true;
-	} else if (g_file_test(pathname, G_FILE_TEST_IS_REGULAR)) {
-		unlink(pathname);
-		ret = true;
+	if (!g_file_test(pathname, G_FILE_TEST_EXISTS) ||
+			!g_file_test(pathname, G_FILE_TEST_IS_REGULAR)) {
+		err = -ENOENT;
+		goto out;
 	}
 
+	if (unlink(pathname))
+		err = -errno;
+
+out:
 	g_free(pathname);
-	return ret;
+	return err;
 }
 
-static bool remove_dir(const char *service_id)
+static int remove_dir(const char *service_id)
 {
 	gchar *pathname;
-	bool ret = false;
+	const char *storagedir;
+	int err = 0;
 
-	pathname = g_strdup_printf("%s/%s", STORAGEDIR, service_id);
-	if (!pathname)
-		return false;
+	if (!service_id || !*service_id)
+		return -EINVAL;
+
+	storagedir = storagedir_for(service_id);
+	if (!storagedir)
+		return -EINVAL;
+
+	pathname = g_build_filename(storagedir, service_id, NULL);
+	if (!pathname) {
+		err = -ENOMEM;
+		goto out;
+	}
 
 	if (!g_file_test(pathname, G_FILE_TEST_EXISTS)) {
-		ret = true;
-	} else if (g_file_test(pathname, G_FILE_TEST_IS_DIR)) {
-		rmdir(pathname);
-		ret = true;
+		err = -ENOENT;
+		goto out;
+	}
+
+	if (!g_file_test(pathname, G_FILE_TEST_IS_DIR)) {
+		err = -ENOTDIR;
+		goto out;
 	}
 
+	if (rmdir(pathname))
+		err = -errno;
+
+out:
 	g_free(pathname);
-	return ret;
+	return err;
 }
 
 bool __connman_storage_remove_service(const char *service_id)
 {
-	bool removed;
+	struct storage_subdir key = { .name = (gchar*) service_id };
+	GList *subdirs;
+	GList *pos;
+	bool removed = false;
+	gchar *pathname;
+	const char *storagedir;
+	DIR *dir;
+	int err;
 
-	/* Remove service configuration file */
-	removed = remove_file(service_id, SETTINGS);
-	if (!removed)
+	if (!service_id || !service_id_is_valid(service_id))
 		return false;
 
-	/* Remove the statistics file also */
-	removed = remove_file(service_id, "data");
-	if (!removed)
-		return false;
+	subdirs = subdir_for(service_id);
+
+	pos = g_list_find_custom(subdirs, &key, storage_subdir_cmp);
+	if (pos)
+		storage_subdir_unregister(pos->data);
+
+	if (storage.only_unload) {
+		if (pos) {
+			DBG("Unregister service %s", service_id);
+			return true;
+		} else {
+			DBG("cannot unregister %s", service_id);
+			return false;
+		}
+	}
 
-	removed = remove_dir(service_id);
-	if (!removed)
+	storagedir = storagedir_for(service_id);
+	if (!storagedir)
 		return false;
 
-	DBG("Removed service dir %s/%s", STORAGEDIR, service_id);
+	pathname = g_build_filename(storagedir, service_id, NULL);
+	dir = opendir(pathname);
+	if (dir) {
+		struct dirent *d;
+
+		/* Remove the configuration files */
+		while ((d = readdir(dir)) != NULL) {
+			if (strcmp(d->d_name, ".") != 0 &&
+					strcmp(d->d_name, "..") != 0) {
+				err = remove_file(service_id, d->d_name);
+				if (err)
+					DBG("remove %s/%s failed: %s",
+							service_id, d->d_name,
+							strerror(-err));
+			}
+		}
+
+		closedir(dir);
+
+		err = remove_dir(service_id);
+		if (err) {
+			DBG("Removing %s failed: %s", pathname,
+					strerror(-err));
+		} else {
+			DBG("Removed service dir %s", pathname);
+			removed = true;
+		}
+	}
 
-	return true;
+	g_free(pathname);
+	return removed;
 }
 
 GKeyFile *__connman_storage_load_provider(const char *identifier)
 {
 	gchar *pathname;
+	gchar *id;
+	const char *storagedir;
 	GKeyFile *keyfile;
 
-	pathname = g_strdup_printf("%s/%s_%s/%s", STORAGEDIR, "provider",
-			identifier, SETTINGS);
+	if (!identifier || !*identifier)
+		return NULL;
+
+	DBG("loading %s", identifier);
+
+	id = g_strconcat("provider_", identifier, NULL);
+
+	storagedir = storagedir_for(id);
+	if (!storagedir)
+		return NULL;
+
+	pathname = g_build_filename(storagedir, id, SETTINGS, NULL);
+	DBG("path %s", pathname);
+	g_free(id);
+
 	if (!pathname)
 		return NULL;
 
@@ -751,40 +1392,98 @@ GKeyFile *__connman_storage_load_provider(const char *identifier)
 	return keyfile;
 }
 
-void __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier)
+int __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier)
 {
-	gchar *pathname, *dirname;
+	gchar *pathname;
+	gchar *dirname;
+	gchar *id;
+	const char *storagedir;
+	int err;
 
-	dirname = g_strdup_printf("%s/%s_%s", STORAGEDIR,
-			"provider", identifier);
-	if (!dirname)
-		return;
+	if (!keyfile || !identifier || !*identifier)
+		return -EINVAL;
+
+	id = g_strconcat("provider_", identifier, NULL);
+
+	DBG("provider id %s", id);
+
+	storagedir = storagedir_for(id);
+	if (!storagedir) {
+		connman_error("provider is not saved, no storagedir");
+		g_free(id);
+		return -EINVAL;
+	}
 
-	if (!g_file_test(dirname, G_FILE_TEST_IS_DIR) &&
-			mkdir(dirname, MODE) < 0) {
+	dirname = g_build_filename(storagedir, id, NULL);
+	g_free(id);
+
+	if (!dirname) {
+		connman_error("provider is not saved, no dirname");
+		return -ENOMEM;
+	}
+
+	/* Returns 0 on both dir created or the dir already existed */
+	if (g_mkdir_with_parents(dirname, MODE)) {
+		connman_error("Cannot create %s: %s", dirname, strerror(errno));
 		g_free(dirname);
-		return;
+		return -errno;
 	}
 
-	pathname = g_strdup_printf("%s/%s", dirname, SETTINGS);
+	DBG("Created dir %s", dirname);
+
+	pathname = g_build_filename(dirname, SETTINGS, NULL);
 	g_free(dirname);
 
-	storage_save(keyfile, pathname);
+	err = storage_save(keyfile, pathname);
+
 	g_free(pathname);
+
+	return err;
 }
 
 static bool remove_all(const char *id)
 {
-	bool removed;
+	bool ret = true;
+	int err;
 
-	remove_file(id, SETTINGS);
-	remove_file(id, "data");
+	if (storage.only_unload) {
+		struct storage_subdir key = { .name = (gchar*) id };
+		GList *subdirs;
+		GList *pos;
 
-	removed = remove_dir(id);
-	if (!removed)
-		return false;
+		DBG("Unload provider %s", id);
+
+		subdirs = subdir_for(id);
+
+		pos = g_list_find_custom(subdirs, &key, storage_subdir_cmp);
+		if (!pos) {
+			DBG("cannot unregister %s", id);
+			return false;
+		}
+
+		storage_subdir_unregister(pos->data);
+		return true;
+	}
+
+	err = remove_file(id, SETTINGS);
+	if (err) {
+		DBG("remove %s/%s failed: %s", id, SETTINGS, strerror(-err));
+		ret = false;
+	}
 
-	return true;
+	err = remove_file(id, "data");
+	if (err) {
+		DBG("remove %s/data failed: %s", id, strerror(-err));
+		/* Ignore this, is data used anywhere? */
+	}
+
+	err = remove_dir(id);
+	if (err) {
+		DBG("removing %s failed: %s", id, strerror(-err));
+		ret = false;
+	}
+
+	return ret;
 }
 
 bool __connman_storage_remove_provider(const char *identifier)
@@ -792,12 +1491,15 @@ bool __connman_storage_remove_provider(const char *identifier)
 	bool removed;
 	gchar *id;
 
+	if (!identifier)
+		return false;
+
 	id = g_strdup_printf("%s_%s", "provider", identifier);
 	if (!id)
 		return false;
 
 	if (remove_all(id))
-		DBG("Removed provider dir %s/%s", STORAGEDIR, id);
+		DBG("Removed provider dir %s/%s", storagedir_for(id), id);
 
 	g_free(id);
 
@@ -806,34 +1508,39 @@ bool __connman_storage_remove_provider(const char *identifier)
 		return false;
 
 	if ((removed = remove_all(id)))
-		DBG("Removed vpn dir %s/%s", STORAGEDIR, id);
+		DBG("Removed vpn dir %s/%s", storagedir_for(id), id);
 
 	g_free(id);
 
 	return removed;
 }
 
-gchar **__connman_storage_get_providers(void)
+static gchar **__connman_storage_get_system_providers(int *len)
 {
 	gchar **result = NULL;
 	GList *l;
-	int sum, pos;
+	unsigned int subdir_count;
+	unsigned int pos = 0;
 
 	DBG("");
 
-	if (!storage.initialized) {
-		storage_dir_init();
-		if (!storage.initialized)
-			return NULL;
+	if (USER_VPN_STORAGEDIR) {
+		DBG("no system providers USER VPN defined %s",
+					USER_VPN_STORAGEDIR);
+		return NULL;
 	}
 
-	for (sum = 0, l = storage.subdirs; l; l = l->next) {
-		struct storage_subdir *subdir = l->data;
-		if (is_provider_dir_name(subdir->name) && subdir->has_settings)
-			sum++;
+	if (!storage.vpn_initialized) {
+		storage_dir_init(VPN_STORAGEDIR, STORAGE_DIR_TYPE_VPN);
+		if (!storage.vpn_initialized)
+			return NULL;
 	}
 
-	result = g_new0(gchar *, sum + 1);
+	subdir_count = g_list_length(storage.subdirs);
+	if (!subdir_count)
+		goto out;
+
+	result = g_new0(gchar *, subdir_count + 1);
 
 	for (pos = 0, l = storage.subdirs; l; l = l->next) {
 		struct storage_subdir *subdir = l->data;
@@ -841,50 +1548,1322 @@ gchar **__connman_storage_get_providers(void)
 			result[pos++] = g_strdup(subdir->name);
 	}
 
+	/* Set the list to correct size */
+	if (subdir_count != pos)
+		result = g_renew(gchar *, result, pos + 1);
+
+out:
+	*len = pos;
+	return result;
+}
+
+static gchar **__connman_storage_get_user_providers(gchar **list, int *len)
+{
+	GList *l;
+	unsigned int subdir_count;
+	unsigned int pos;
+	unsigned int count;
+
+	DBG("list %p len %d", list, *len);
+
+	if (!storage.user_vpn_initialized) {
+		storage_dir_init(USER_VPN_STORAGEDIR, STORAGE_DIR_TYPE_VPN |
+					STORAGE_DIR_TYPE_USER);
+		if (!storage.user_vpn_initialized)
+			return list;
+	}
+
+	subdir_count = g_list_length(storage.user_subdirs);
+	if (!subdir_count)
+		return list;
+
+	if (!list)
+		list = g_new0(gchar *, subdir_count + 1);
+	else
+		list = g_renew(gchar *, list, *len + subdir_count + 1);
+
+	for (pos = *len, count = 0, l = storage.user_subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		if (is_provider_dir_name(subdir->name) &&
+					subdir->has_settings) {
+			list[pos++] = g_strdup(subdir->name);
+			count++;
+		}
+	}
+
+	DBG("%d user providers ", count);
+
+	/* Set list to correct size if all in user subdirs are not added */
+	if (subdir_count != count)
+		list = g_renew(gchar *, list, pos + 1);
+
+	list[pos] = NULL;
+	*len = pos;
+
+	return list;
+}
+
+gchar **__connman_storage_get_providers(void)
+{
+	gchar **result = NULL;
+	int len = 0;
+
+	DBG("");
+
+	result = __connman_storage_get_system_providers(&len);
+	DBG("got %d system providers", len);
+
+	result = __connman_storage_get_user_providers(result, &len);
+	DBG("got %d system + user providers", len);
+
 	return result;
 }
 
 static char *storage_dir = NULL;
 static char *vpn_storage_dir = NULL;
-static int storage_dir_mode;
-static int storage_file_mode;
+static char *user_storage_dir_path = NULL;
+static char *user_storage_dir = NULL;
+static char *user_vpn_storage_dir = NULL;
+static mode_t storage_dir_mode;
+static mode_t storage_file_mode;
 
-const char *__connman_storage_dir(void)
+const char *connman_storage_dir(void)
 {
 	return storage_dir;
 }
 
-const char *__connman_vpn_storage_dir(void)
+const char *connman_storage_vpn_dir(void)
 {
 	return vpn_storage_dir;
 }
 
-int __connman_storage_dir_mode(void)
+const char *connman_storage_user_dir(void)
+{
+	return user_storage_dir;
+}
+
+const char *connman_storage_user_vpn_dir(void)
+{
+	return user_vpn_storage_dir;
+}
+
+const char *connman_storage_dir_for(const char *service_id)
+{
+	/* TODO perhaps always default to STORAGEDIR even with invalid ones */
+	if (!service_id || !*service_id)
+		return NULL;
+
+	return storagedir_for(service_id);
+}
+
+static char* build_filename(const char *dir,
+					enum connman_storage_dir_type type)
+{
+	char *path = NULL;
+
+	if (!dir)
+		return NULL;
+
+	switch (type) {
+	case STORAGE_DIR_TYPE_MAIN:
+		path = g_build_filename(dir, "connman", NULL);
+		break;
+	case STORAGE_DIR_TYPE_VPN:
+		path = g_build_filename(dir, "connman-vpn", NULL);
+		break;
+	case STORAGE_DIR_TYPE_STATE:
+		path = g_strdup(dir);
+		break;
+	case STORAGE_DIR_TYPE_USER:
+		DBG("invalid type %d/user", type);
+		return NULL;
+	}
+
+	DBG("created path %s", path);
+
+	return path;
+}
+
+static int change_storage_dir(const char *root,
+			enum connman_storage_dir_type type, bool prepare_only)
+{
+	gchar **items;
+	char *path;
+	char *vpn_path;
+	bool user_reset = false;
+	int len = 0;
+	int err = 0;
+
+	DBG("change %s dir to %s", type == STORAGE_DIR_TYPE_MAIN ?
+				"main" : type == STORAGE_DIR_TYPE_VPN ? "vpn" :
+				type == STORAGE_DIR_TYPE_STATE ? "state" :
+				"user = invalid", root);
+
+	/* User change needs to unload the services from use, not to remove */
+	storage.only_unload = TRUE;
+
+	switch (type) {
+	case STORAGE_DIR_TYPE_MAIN:
+		path = build_filename(root, type);
+
+		if (user_storage_dir && !g_strcmp0(user_storage_dir, path)) {
+			DBG("system main is already at %s", path);
+			err = -EALREADY;
+			g_free(path);
+			goto out;
+		}
+
+		vpn_path = build_filename(root, STORAGE_DIR_TYPE_VPN);
+
+		/*
+		 * Set user VPN regarless if it is already set as the same.
+		 * This shouldn't be reached as the user storage would be also
+		 * set. */
+		if (user_vpn_storage_dir &&
+				!g_strcmp0(user_vpn_storage_dir, vpn_path))
+			DBG("system vpn is already at %s", vpn_path);
+
+		/*
+		 * Changing to other user or going back to root both are set.
+		 * This cleans the user services and cleanups the dirs.
+		 */
+		if (user_storage_dir || user_vpn_storage_dir) {
+			DBG("clean user dir %s vpn %s",
+						user_storage_dir,
+						user_vpn_storage_dir);
+
+			if (cbs && cbs->pre && !cbs->pre())
+				DBG("main user preparations failed");
+
+			/* Nothing to unload if user dir isn't initialized */
+			if (storage.user_initialized) {
+				DBG("unload user services");
+
+				items = __connman_storage_get_user_services(
+							NULL, &len);
+				if (items) {
+					if (cbs && cbs->unload)
+						cbs->unload(items, len);
+
+					g_strfreev(items);
+					len = 0;
+				}
+			}
+
+			if (user_storage_dir) {
+				DBG("clean user storage dir %s",
+							user_storage_dir);
+
+				storage_dir_cleanup(user_storage_dir,
+							STORAGE_DIR_TYPE_MAIN |
+							STORAGE_DIR_TYPE_USER);
+			}
+
+			if (user_vpn_storage_dir) {
+				DBG("clean user vpn storage dir %s",
+							user_vpn_storage_dir);
+
+				storage_dir_cleanup(user_vpn_storage_dir,
+							STORAGE_DIR_TYPE_VPN |
+							STORAGE_DIR_TYPE_USER);
+			}
+
+			g_free(user_storage_dir);
+			g_free(user_vpn_storage_dir);
+			user_storage_dir = NULL;
+			user_vpn_storage_dir = NULL;
+			user_reset = true;
+		}
+
+		/* Path given, cleanup system technologies and services.*/
+		if (root) {
+			DBG("change user dir to %s vpn %s", path, vpn_path);
+
+			if (!prepare_only && cbs && cbs->pre && !cbs->pre())
+				DBG("main system preparations failed");
+
+			/* Nothing to unload if storage isn't initialized */
+			if (!prepare_only && storage.initialized) {
+				DBG("unload system services");
+
+				items = __connman_storage_get_system_services(
+							&len);
+				if (items) {
+					if (cbs && cbs->unload)
+						cbs->unload(items, len);
+
+					g_strfreev(items);
+				}
+			}
+
+			DBG("clean system dirs");
+
+			storage_dir_cleanup(storage_dir,
+						STORAGE_DIR_TYPE_MAIN);
+			storage_dir_cleanup(vpn_storage_dir,
+						STORAGE_DIR_TYPE_VPN);
+
+			user_storage_dir = path;
+			user_vpn_storage_dir = vpn_path;
+		} else {
+			/*
+			 * User was not reset, already running as root.
+			 * Skip loading and post callbacks.
+			 */
+			if (!user_reset) {
+				err = -EALREADY;
+				DBG("already running as root, no user reset");
+				goto out;
+			}
+
+			DBG("going back to root (system %s vpn %s)",
+						storage_dir, vpn_storage_dir);
+			/* TODO: may be a better way to do reset */
+			storage_dir_cleanup(storage_dir,
+						STORAGE_DIR_TYPE_MAIN);
+			storage_dir_cleanup(vpn_storage_dir,
+						STORAGE_DIR_TYPE_VPN);
+		}
+
+		/*
+		 * If requested only to prepare technology setup and service
+		 * loading will be done by the component initialization using
+		 * the user set here in storage. Thus, load and post cb's are
+		 * skipped.
+		 */
+		if (prepare_only)
+			goto out;
+
+		break;
+	case STORAGE_DIR_TYPE_VPN:
+		path = build_filename(root, type);
+
+		if (user_vpn_storage_dir) {
+			if (!g_strcmp0(user_vpn_storage_dir, path)) {
+				err = -EALREADY;
+				g_free(path);
+				goto out;
+			}
+
+			if (cbs && cbs->pre && !cbs->pre())
+				DBG("VPN user preparations failed");
+
+			/*
+			 * Nothing to unload If the user dir isn't
+			 * initialized.
+			 */
+			if (storage.user_vpn_initialized) {
+				items = __connman_storage_get_user_providers(
+							NULL, &len);
+				if (items) {
+					if (cbs && cbs->unload)
+						cbs->unload(items, len);
+
+					g_strfreev(items);
+					len = 0;
+				}
+			}
+
+			storage_dir_cleanup(user_vpn_storage_dir,
+						STORAGE_DIR_TYPE_VPN |
+						STORAGE_DIR_TYPE_USER);
+
+			g_free(user_vpn_storage_dir);
+			user_vpn_storage_dir = NULL;
+			user_reset = true;
+		}
+
+		if (root) {
+			if (cbs && cbs->pre && !cbs->pre())
+				DBG("VPN system preparations failed");
+
+			if (storage.vpn_initialized) {
+				items = __connman_storage_get_system_providers(
+							&len);
+				if (items) {
+					if (cbs && cbs->unload)
+						cbs->unload(items, len);
+
+					g_strfreev(items);
+				}
+			}
+
+			storage_dir_cleanup(vpn_storage_dir,
+						STORAGE_DIR_TYPE_VPN);
+
+			user_vpn_storage_dir = path;
+		} else {
+			/* User was not set, already running as root */
+			if (!user_reset) {
+				err = -EALREADY;
+				DBG("already running as root");
+				goto out;
+			}
+
+			DBG("going back to root");
+
+			storage_dir_cleanup(vpn_storage_dir,
+							STORAGE_DIR_TYPE_VPN);
+		}
+
+		break;
+	case STORAGE_DIR_TYPE_USER:
+	case STORAGE_DIR_TYPE_STATE:
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (cbs && cbs->load) {
+		DBG("load services");
+		cbs->load();
+	}
+
+out:
+	/*
+	 * Restore the default behavior in storage to allow removal of the
+	 * service and provider files.
+	 */
+	storage.only_unload = FALSE;
+
+	return err;
+}
+
+int __connman_storage_create_dir(const char *dir, mode_t permissions)
+{
+	if (g_mkdir_with_parents(dir, permissions) < 0) {
+		if (errno != EEXIST) {
+			DBG("Failed to create storage directory "
+						"\"%s\", error: %s", dir,
+						strerror(errno));
+			return -errno;
+		}
+	}
+
+	return 0;
+}
+
+mode_t __connman_storage_dir_mode(void)
 {
 	return storage_dir_mode;
 }
 
-int __connman_storage_file_mode(void)
+mode_t __connman_storage_file_mode(void)
 {
 	return storage_file_mode;
 }
 
-int __connman_storage_init(const char *dir, int dir_mode, int file_mode)
+static struct passwd *check_user(uid_t uid, int *err,
+							bool *system_user)
+{
+	const char *shell;
+	struct passwd *pwd;
+	bool login_shell = false;
+
+	/*
+	 * Stated in the manual pages of getpwuid(): "If one wants to check
+	 * errno after the call, it should be set to zero before the call".
+	 */
+	errno = 0;
+
+	pwd = getpwuid(uid);
+	if (!pwd) {
+		if (!errno)
+			DBG("uid \"%d\" does not exist", uid);
+
+		*system_user = false;
+		goto out;
+	}
+
+	setusershell();
+
+	/* Exclude users that have no system accepted login shell set */
+	while ((shell = getusershell())) {
+		if (!g_strcmp0(pwd->pw_shell, shell)) {
+			login_shell = true;
+			break;
+		}
+	}
+
+	endusershell();
+
+	if (!login_shell) {
+		DBG("invalid user %d:%s login shell %s", uid, pwd->pw_name,
+					pwd->pw_shell);
+		pwd = NULL;
+		*system_user = false;
+		goto out;
+	}
+
+	*system_user = pwd->pw_uid == 0 || pwd->pw_uid == geteuid();
+
+	DBG("\"%d:%s\" is %s user", uid, pwd->pw_name,
+				*system_user ? "system" : "regular");
+
+out:
+	*err = errno;
+
+	return pwd;
+}
+
+static int set_user_dir(const char *root, enum connman_storage_dir_type type,
+			bool prepare_only)
+{
+	const char *dir;
+	int err;
+
+	DBG("");
+
+	/* This sets both main and VPN! */
+	err = change_storage_dir(root, type, prepare_only);
+	if (err) {
+		DBG("cannot change dir root to %s error %s", root,
+					strerror(-err));
+		return err;
+	}
+
+	/* Skip user storage dir creations if changing back to root */
+	if (!root || !*root)
+		goto out;
+
+	switch (type) {
+	case STORAGE_DIR_TYPE_MAIN:
+		dir = USER_STORAGEDIR;
+		break;
+	case STORAGE_DIR_TYPE_VPN:
+		dir = USER_VPN_STORAGEDIR;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	err = __connman_storage_create_dir(dir, storage_dir_mode);
+	if (err) {
+		DBG("cannot create connman user storage dir in %s error %s",
+					root, strerror(-err));
+		goto out;
+	}
+
+	/* connmand needs also VPN dir to be set */
+	if (type == STORAGE_DIR_TYPE_MAIN) {
+		err = __connman_storage_create_dir(USER_VPN_STORAGEDIR,
+					storage_dir_mode);
+		if (err) {
+			DBG("cannot create connman user VPN storage dir in %s "
+						" error %s", root,
+						strerror(-err));
+		}
+	}
+
+out:
+	if (err)
+		change_storage_dir(NULL, type, prepare_only);
+
+	if (cbs && cbs->post) {
+		DBG("Run post setup");
+
+		if (!cbs->post())
+			DBG("post setup did not complete");
+	}
+
+	return err;
+}
+
+struct change_user_data {
+	DBusMessage *pending;
+	connman_storage_change_user_result_cb_t result_cb;
+	void *user_cb_data;
+	uid_t uid;
+	char *path;
+	bool prepare_only;
+};
+
+static struct change_user_data *new_change_user_data(DBusMessage *msg,
+			connman_storage_change_user_result_cb_t cb,
+			void *user_cb_data, uid_t uid, const char *path,
+			bool system_user, bool prepare_only)
+{
+	struct change_user_data *data;
+
+	data = g_new0(struct change_user_data, 1);
+
+	if (msg)
+		data->pending = dbus_message_ref(msg);
+
+	data->result_cb = cb;
+	data->user_cb_data = user_cb_data;
+	data->uid = uid;
+
+	/* For system user path is NULL */
+	if (!system_user)
+		data->path = g_build_filename(path, user_storage_dir_path,
+					NULL);
+
+	data->prepare_only = prepare_only;
+
+	return data;
+}
+
+static void free_change_user_data(struct change_user_data *data)
+{
+	if (!data)
+		return;
+
+	if (data->pending)
+		dbus_message_unref(data->pending);
+
+	g_free(data->path);
+	g_free(data);
+}
+
+static void storage_change_uid(uid_t uid)
+{
+	storage.current_uid = uid;
+
+	if (cbs && cbs->uid_changed)
+		cbs->uid_changed(storage.current_uid);
+}
+
+static int send_change_user_msg(struct change_user_data *data);
+
+static gboolean send_delayed_user_change(gpointer user_data)
+{
+	struct change_user_data *data = user_data;
+	DBusMessage *reply;
+	int err;
+
+	DBG("");
+
+	/* Stop this if the user change has been already notified */
+	if (!send_vpnd_change_user) {
+		DBG("user change already notified, stopping");
+		goto out;
+	}
+
+	err = send_change_user_msg(data);
+	switch (err) {
+	case -EINPROGRESS:
+		DBG("sent user %u change to vpnd", data->uid);
+		goto out;
+	case -EBUSY:
+		DBG("pending call is still active, wait");
+		/*
+		 * EBUSY is reported if there is a pending call ongoing. In
+		 * such case reply to the pending request that change is in
+		 * progress to avoid potential sending of timeout. Callback is
+		 * eventually called in change_user_reply().
+		 */
+		if (data->pending) {
+			reply = __connman_error_in_progress(data->pending);
+			if (reply) {
+				g_dbus_send_message(connection, reply);
+				dbus_message_unref(data->pending);
+				data->pending = NULL;
+			}
+		}
+
+		return G_SOURCE_CONTINUE;
+	default:
+		connman_error("failed to send user change message, error %d",
+					err);
+
+		if (data->pending) {
+			reply = __connman_error_failed(data->pending, -err);
+			if (reply)
+				g_dbus_send_message(connection, reply);
+		}
+
+		if (data->result_cb)
+			data->result_cb(data->uid, err, data->user_cb_data);
+
+		break;
+	}
+
+	send_vpnd_change_user = false;
+	free_change_user_data(data);
+
+out:
+	delayed_user_change_id = 0;
+
+	return G_SOURCE_REMOVE;
+}
+
+static int init_delayed_user_change(gpointer user_data, guint timeout)
+{
+	DBG("");
+
+	if (delayed_user_change_id)
+		return -EALREADY;
+
+	delayed_user_change_id = g_timeout_add(timeout,
+				send_delayed_user_change, user_data);
+
+	return 0;
+}
+
+static void change_user_reply(DBusPendingCall *call, void *user_data)
+{
+	struct change_user_data *data;
+	DBusMessage *reply;
+	DBusError error;
+	int err = 0;
+	unsigned int delay = USER_CHANGE_DELAY;
+
+	data = user_data;
+
+	if (call != vpn_change_call) {
+		DBG("pending call not set or invalid (ongoing %p this %p)",
+					vpn_change_call, call);
+		return;
+	}
+
+	reply = dbus_pending_call_steal_reply(call);
+	if (!reply) {
+		err = -ETIMEDOUT;
+		goto err;
+	}
+
+	dbus_error_init(&error);
+
+	if (dbus_set_error_from_message(&error, reply)) {
+		if (g_str_has_suffix(error.name, ".InvalidArguments")) {
+			DBG("Cannot change user root for VPN");
+			err = -EINVAL;
+		} else if (g_str_has_suffix(error.name, ".AlreadyEnabled")) {
+			DBG("User is already active");
+			err = -EALREADY;
+		} else if (g_str_has_suffix(error.name, ".Timeout") ||
+				g_str_has_suffix(error.name, ".TimedOut")) {
+			DBG("Timeout with D-Bus occurred");
+			err = -ETIMEDOUT;
+		} else if (g_str_has_suffix(error.name, ".NotConnected")) {
+			DBG("D-Bus peering not complete yet, try later");
+			err = -ENOTCONN;
+		} else if (g_str_has_suffix(error.name, ".UnknownMethod") ||
+				g_str_has_suffix(error.name, ".NoReply")) {
+			DBG("vpnd server not available, try later");
+			err = -ENONET;
+		} else if (g_str_has_suffix(error.name, ".LimitsExceeded")) {
+			DBG("D-Bus is congested, try later with double limit");
+			err = -EBUSY;
+		} else {
+			DBG("unknown error %s", error.name);
+			err = -ENOENT;
+		}
+
+		dbus_error_free(&error);
+	}
+
+	dbus_message_unref(reply);
+
+	switch (err) {
+	case 0:
+	case -EALREADY:
+		/*
+		 * If connmand has crashed and tries to set vpnd to the same
+		 * user as the vpnd already had it is not an error. Just
+		 * continue as normal. Both D-Bus API and internal API handles
+		 the check for uid prior to this.
+		 */
+		break;
+	case -EBUSY:
+		/* D-Bus was congested, double delay */
+		delay += USER_CHANGE_DELAY;
+
+		/* fall through */
+	case -ETIMEDOUT:
+	case -ENOTCONN:
+	case -ENONET:
+		if (!init_delayed_user_change(data, delay)) {
+			send_vpnd_change_user = true;
+			goto out_no_free;
+		}
+
+		/*
+		 * Delayed user change already in progress. Reply the result if
+		 * changed via D-Bus, don't revert user.
+		 */
+		goto delayed;
+	default:
+		/*
+		 * Invalid user, permission denied or any other error reverts
+		 * to root user.
+		 */
+		goto err;
+	}
+
+	/*
+	 * Got a reply from vpnd with the same uid that is currently set =
+	 * vpnd has crashed and the current user was notified to it. No action.
+	 */
+	if (storage.current_uid == data->uid)
+		goto out;
+
+	/* Preparations are done prior to D-Bus message to vpnd */
+	if (!data->prepare_only) {
+		err = set_user_dir(data->path, STORAGE_DIR_TYPE_MAIN,
+					data->prepare_only);
+		if (err)
+			goto err;
+	}
+
+	storage_change_uid(data->uid);
+
+	if (data->pending) {
+		if (!g_dbus_send_reply(connection, data->pending,
+					DBUS_TYPE_INVALID))
+			connman_error("cannot reply to pending user change");
+
+		/* g_dbus_send_reply() always unrefs the message */
+		data->pending = NULL;
+	}
+
+	goto out;
+
+err:
+	/* When preparing revert to root user if vpnd fails to change user. */
+	if (data->prepare_only) {
+		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
+		data->uid = geteuid();
+		storage_change_uid(data->uid);
+	}
+
+delayed:
+	if (!data->pending)
+		goto out;
+
+	switch (err) {
+	case -EALREADY:
+		reply = __connman_error_already_enabled(data->pending);
+		break;
+	case -ENOENT:
+		reply = __connman_error_not_found(data->pending);
+		break;
+	default:
+		/* EINVAL, EPERM and ETIMEDOUT are handled correctly */
+		reply = __connman_error_failed(data->pending, -err);
+	}
+
+	if (!g_dbus_send_message(connection, reply))
+		connman_error("cannot send D-Bus error %d/%s reply", err,
+					strerror(-err));
+
+out:
+	if (cbs && cbs->finalize)
+		cbs->finalize(data->uid, cbs->finalize_user_data);
+
+	if (data->result_cb)
+		data->result_cb(data->uid, err, data->user_cb_data);
+
+	free_change_user_data(data);
+
+out_no_free:
+	dbus_pending_call_unref(vpn_change_call);
+	vpn_change_call = NULL;
+}
+
+static int send_change_user_msg(struct change_user_data *data)
 {
-	const char *root = dir ? dir : DEFAULT_STORAGE_ROOT;
+	DBusMessage *msg;
+	dbus_uint32_t uid;
+	int err = -EINPROGRESS;
+
+	if (!data)
+		return -EINVAL;
+
+	if (vpn_change_call) {
+		DBG("user change call already in progress");
+		return -EBUSY;
+	}
+
+	DBG("user %u", data->uid);
+
+	msg = dbus_message_new_method_call(VPN_SERVICE, VPN_STORAGE_PATH,
+				VPN_STORAGE_INTERFACE,
+				VPN_STORAGE_CHANGE_USER);
+	if (!msg) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	uid = (dbus_uint32_t)data->uid;
+
+	if (!dbus_message_append_args(msg, DBUS_TYPE_UINT32, &uid,
+				DBUS_TYPE_INVALID)) {
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (!g_dbus_send_message_with_reply(connection, msg, &vpn_change_call,
+				DBUS_TIMEOUT_USE_DEFAULT)) {
+		connman_error("Unable to call %s.%s()", VPN_STORAGE_INTERFACE,
+					VPN_STORAGE_CHANGE_USER);
+		err = -ECOMM;
+		goto out;
+	}
+
+	if (!vpn_change_call) {
+		err = -ECANCELED;
+		goto out;
+	}
+
+	if (!dbus_pending_call_set_notify(vpn_change_call, change_user_reply,
+				data, NULL)) {
+		connman_warn("Failed to set notify for change user request");
+		err = -ENOMEM;
+		dbus_pending_call_unref(vpn_change_call);
+		vpn_change_call = NULL;
+	}
 
-	DBG("%s 0%o 0%o", root, dir_mode, file_mode);
-	storage_dir = g_strconcat(root, "/connman", NULL);
-	vpn_storage_dir = g_strconcat(root, "/connman-vpn", NULL);
+out:
+	if (msg)
+		dbus_message_unref(msg);
+
+	return err;
+}
+
+static DBusMessage *change_user(DBusConnection *conn,
+					DBusMessage *msg, void *data)
+{
+	struct change_user_data *user_data;
+	struct passwd *pwd;
+	DBusError error;
+	dbus_uint32_t uid;
+	int err;
+	bool system_user;
+
+	DBG("conn %p", conn);
+
+	dbus_error_init(&error);
+
+	dbus_message_get_args(msg, &error, DBUS_TYPE_UINT32, &uid,
+				DBUS_TYPE_INVALID);
+
+	if (dbus_error_is_set(&error)) {
+		dbus_error_free(&error);
+		return __connman_error_invalid_arguments(msg);
+	}
+
+	if ((uid_t)uid == storage.current_uid) {
+		DBG("user %u already set", uid);
+		return __connman_error_already_enabled(msg);
+	}
+
+	/* No error set = invalid user */
+	pwd = check_user((uid_t)uid, &err, &system_user);
+	if (!pwd)
+		return __connman_error_failed(msg, err ? err : EINVAL);
+
+	user_data = new_change_user_data(msg, NULL, NULL, uid, pwd->pw_dir,
+				system_user, false);
+
+	DBG("path \"%s\"", user_data->path);
+
+	err = send_change_user_msg(user_data);
+	if (err != -EINPROGRESS) {
+		free_change_user_data(user_data);
+		return __connman_error_failed(msg, -err);
+	}
+
+	return NULL;
+}
+
+static DBusMessage *change_user_vpn(DBusConnection *conn,
+					DBusMessage *msg, void *data)
+{
+	struct passwd *pwd;
+	DBusMessage *error_reply = NULL;
+	DBusError error;
+	char *path = NULL;
+	dbus_uint32_t uid;
+	int err;
+	bool system_user;
+
+	DBG("conn %p", conn);
+
+	dbus_error_init(&error);
+
+	dbus_message_get_args(msg, &error, DBUS_TYPE_UINT32, &uid,
+				DBUS_TYPE_INVALID);
+
+	if (dbus_error_is_set(&error)) {
+		dbus_error_free(&error);
+		return __connman_error_invalid_arguments(msg);
+	}
+
+	if (cbs && cbs->get_peer_dbus_name) {
+		const char *sender = dbus_message_get_sender(msg);
+		const char *connman_dbus_name = cbs->get_peer_dbus_name();
+
+		if (!connman_dbus_name) {
+			connman_warn("D-Bus peer name not established yet");
+			return __connman_error_not_connected(msg);
+		}
+
+		if (g_strcmp0(sender, connman_dbus_name)) {
+			connman_warn("user change from %s, expected %s",
+						sender, connman_dbus_name);
+			return __connman_error_permission_denied(msg);
+		}
+	}
+
+	if ((uid_t)uid == storage.current_uid)
+		return __connman_error_already_enabled(msg);
+
+	pwd = check_user((uid_t)uid, &err, &system_user);
+	if (!pwd)
+		return __connman_error_failed(msg, err ? err : EINVAL);
+
+	DBG("user %d:%s", uid, pwd->pw_name);
+
+	if (!system_user)
+		path = g_build_filename(pwd->pw_dir, user_storage_dir_path,
+					NULL);
+
+	DBG("path \"%s\"", path);
+
+	err = set_user_dir(path, STORAGE_DIR_TYPE_VPN, false);
+	switch (err) {
+	case 0:
+		break;
+	case -EALREADY:
+		/* EALREADY in error.c is treated as in progress error. */
+		error_reply = __connman_error_already_enabled(msg);
+		break;
+	default:
+		error_reply = __connman_error_failed(msg, -err);
+		break;
+	}
+
+	g_free(path);
+
+	if (error_reply)
+		return error_reply;
+
+	if (cbs && cbs->finalize)
+		cbs->finalize((uid_t)uid, cbs->finalize_user_data);
+
+	return g_dbus_create_reply(msg, DBUS_TYPE_INVALID);
+}
+
+/*
+ * This function is called internally only. When doing the initial preparation
+ * at startup (prepare_only = true) the callback (cb) is called twice. First at
+ * the end of the function, and second when a reply from vpnd arrives.When
+ * calling this with prepare_only = false, the callback will be called when
+ * reply is received from vpnd.
+ *
+ * In case of an error, the callback is called only once, as the call to vpnd
+ * is not sent.
+ *
+ * When success this function returns -EINPROGRESS to indicate that the call
+ * to vpnd is sent and reply is pending.
+ */
+int __connman_storage_change_user(uid_t uid,
+			connman_storage_change_user_result_cb_t cb,
+			void *user_cb_data, bool prepare_only)
+{
+	struct change_user_data *user_data;
+	struct passwd *pwd;
+	int err;
+	bool system_user;
+
+	/* No error set = invalid user */
+	pwd = check_user(uid, &err, &system_user);
+	if (!pwd)
+		return err ? -err : -EINVAL;
+
+	/*
+	 * UID is normally an unsigned 32bit integer. Report error if the UID
+	 * value is bigger than that.
+	 */
+	if (uid > UINT32_MAX) {
+		connman_error("uid exceeds uint32 limit");
+		return -EINVAL;
+	}
+
+	if (storage.current_uid == uid)
+		return -EALREADY;
+
+	user_data = new_change_user_data(NULL, cb, user_cb_data, uid,
+				pwd->pw_dir, system_user, prepare_only);
+
+	DBG("path \"%s\"", user_data->path);
+
+	/* Use reverse order in preparation, set connmand paths before
+	 * communicating with vpnd. vpnd is initialized by systemd and has
+	 * initialized all when the message is processed. But connmand has
+	 * not initialized technology, service and device.
+	 */
+	if (user_data->prepare_only) {
+		err = set_user_dir(user_data->path, STORAGE_DIR_TYPE_MAIN,
+					user_data->prepare_only);
+		if (err)
+			goto out;
+	}
+
+	err = send_change_user_msg(user_data);
+
+out:
+	if (user_data->prepare_only) {
+		/* If sending of D-Bus message fails or the setup of user dir
+		 * is not successful revert back to root user in connmand.
+		 */
+		if (err != -EINPROGRESS) {
+			set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
+			user_data->uid = geteuid();
+		}
+
+		/* Inform the caller twice when preparing */
+		if (user_data->result_cb)
+			user_data->result_cb(user_data->uid, err,
+						user_data->user_cb_data);
+
+		storage_change_uid(user_data->uid);
+	}
+
+	if (err != -EINPROGRESS)
+		free_change_user_data(user_data);
+
+	return err;
+}
+
+/*
+ * This gets called after processing the reply. In case there was a delayed
+ * ongoing user change in progress the real error, EBUSY, ETIMEDOUT, ENOTCONN
+ * or ENONET is returned which do not require further actions.
+ */
+static void result_cb(uid_t uid, int err, void *user_data)
+{
+	switch (err) {
+	case 0:
+	case -EALREADY:
+		DBG("user %u changed to vpnd", uid);
+		break;
+	case -EBUSY:
+	case -ETIMEDOUT:
+	case -ENOTCONN:
+	case -ENONET:
+		DBG("user change to %u is in progress", uid);
+		break;
+	default:
+		connman_error("changing uid %u to vpnd failed (err: %d), "
+				"reset to uid %u", uid, err, geteuid());
+		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
+		storage_change_uid(geteuid());
+		break;
+	}
+}
+
+static void vpnd_created(DBusConnection *conn, void *user_data)
+{
+	struct change_user_data *data;
+	struct passwd *pwd;
+	bool system_user;
+	int err;
+
+	DBG("");
+
+	/* Send the user change only when vpnd was closed/crashed */
+	if (!send_vpnd_change_user)
+		return;
+
+	/* When user was not changed, only reset the flag */
+	if (storage.current_uid == geteuid())
+		goto out;
+
+	pwd = check_user(storage.current_uid, &err, &system_user);
+	if (!pwd) {
+		connman_warn("invalid current user %u", storage.current_uid);
+		goto out;
+	}
+
+	data = new_change_user_data(NULL, result_cb, NULL, storage.current_uid,
+				pwd->pw_dir, system_user, false);
+
+	err = send_change_user_msg(data);
+	switch (err) {
+	case -EINPROGRESS:
+		DBG("sent user %u change to vpnd", data->uid);
+		goto out; /* Success */
+	case -EBUSY:
+		DBG("ongoing pending call, delay user change");
+
+		/*
+		 * If vpnd crashes in between user change and comes up during
+		 * the timeout wait the user notify needs to be sent later to
+		 * vpn if there is a pending call waiting for reply.
+		 */
+		if (!init_delayed_user_change(data, USER_CHANGE_DELAY))
+			return;
+
+		goto free;
+	default:
+		connman_error("failed to send user change message, error: %d",
+					err);
+		goto free;
+	}
+
+free:
+	free_change_user_data(data);
+
+out:
+	send_vpnd_change_user = false;
+}
+
+static void vpnd_removed(DBusConnection *conn, void *user_data)
+{
+	DBG("");
+
+	send_vpnd_change_user = true;
+}
+
+static const GDBusMethodTable storage_methods[] = {
+	{ GDBUS_ASYNC_METHOD("ChangeUser", GDBUS_ARGS({ "uid", "u" }),
+				NULL, change_user) },
+	{ },
+};
+
+static const GDBusMethodTable storage_methods_vpn[] = {
+	{ GDBUS_ASYNC_METHOD(VPN_STORAGE_CHANGE_USER,
+				GDBUS_ARGS({ "uid", "u" }),
+				NULL, change_user_vpn) },
+	{ },
+};
+
+/*
+ * Registration of D-Bus and callbacks is to be called once per process using
+ * storage.
+ */
+int __connman_storage_register_dbus(enum connman_storage_dir_type type,
+				struct connman_storage_callbacks *callbacks)
+{
+	const GDBusMethodTable *methods;
+
+	if (!connection)
+		connection = connman_dbus_get_connection();
+
+	if (!connection)
+		return -ENOTCONN;
+
+	/*
+	 * Not the best practice, but TODO: enable this later when unit test
+	 * simulation is done using forking or threads, to avoid this being
+	 * called more than once.
+	if (dbus_interface && dbus_path)
+		return -EALREADY;
+	*/
+
+	switch (type) {
+	case STORAGE_DIR_TYPE_MAIN:
+		methods = storage_methods;
+		dbus_interface = CONNMAN_STORAGE_INTERFACE;
+		dbus_path = CONNMAN_STORAGE_PATH;
+		vpnd_watch = g_dbus_add_service_watch(connection, VPN_SERVICE,
+					vpnd_created, vpnd_removed, NULL,
+					NULL);
+		break;
+	case STORAGE_DIR_TYPE_VPN:
+		methods = storage_methods_vpn;
+		dbus_interface = VPN_STORAGE_INTERFACE;
+		dbus_path = VPN_STORAGE_PATH;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (!g_dbus_register_interface(connection, dbus_path, dbus_interface,
+				methods, NULL, NULL, NULL, NULL)) {
+		connman_error("cannot register %s D-Bus methods",
+					dbus_interface);
+		dbus_path = dbus_interface = NULL;
+		return -ENOENT;
+	}
+
+	cbs = callbacks;
+
+	return 0;
+}
+
+/* Update the finalize callback, when cb is NULL the callback is reset. */
+void connman_storage_update_finalize_cb(
+				void (*cb) (uid_t uid, void *user_data),
+				void *user_data)
+{
+	if (!cbs)
+		return;
+
+	cbs->finalize = cb;
+	cbs->finalize_user_data = user_data;
+}
+
+bool connman_storage_user_change_in_progress()
+{
+	return vpn_change_call ? true : false;
+}
+
+int __connman_storage_init(const char *dir, const char *user_dir,
+					mode_t dir_mode, mode_t file_mode)
+{
+	if (!dir || !user_dir)
+		return -EINVAL;
+
+	DBG("%s 0%o 0%o", dir, dir_mode, file_mode);
+	storage_dir = build_filename(dir, STORAGE_DIR_TYPE_MAIN);
+	vpn_storage_dir = build_filename(dir, STORAGE_DIR_TYPE_VPN);
+	user_storage_dir_path = g_strdup(user_dir);
 	storage_dir_mode = dir_mode;
 	storage_file_mode = file_mode;
+	storage.current_uid = geteuid();
 	keyfile_init();
+
 	return 0;
 }
 
 void __connman_storage_cleanup(void)
 {
 	DBG("");
-	storage_dir_cleanup();
+
+	storage_dir_cleanup(storage_dir, STORAGE_DIR_TYPE_MAIN);
+	storage_dir_cleanup(vpn_storage_dir, STORAGE_DIR_TYPE_VPN);
+
+	if (user_storage_dir)
+		storage_dir_cleanup(user_storage_dir, STORAGE_DIR_TYPE_MAIN |
+						STORAGE_DIR_TYPE_USER);
+
+	if (user_vpn_storage_dir)
+		storage_dir_cleanup(user_vpn_storage_dir,
+					STORAGE_DIR_TYPE_VPN |
+					STORAGE_DIR_TYPE_USER);
+
+	if (vpnd_watch)
+		g_dbus_remove_watch(connection, vpnd_watch);
+
+	if (delayed_user_change_id)
+		g_source_remove(delayed_user_change_id);
+
+	if (connection) {
+		if (dbus_path && dbus_interface) {
+			if (!g_dbus_unregister_interface(connection,
+						dbus_path, dbus_interface))
+				connman_error("cannot unregister interface %s",
+							dbus_interface);
+		}
+
+		dbus_connection_unref(connection);
+	}
+
 	keyfile_cleanup();
+	g_free(storage_dir);
+	g_free(vpn_storage_dir);
+	g_free(user_storage_dir);
+	g_free(user_storage_dir_path);
+	g_free(user_vpn_storage_dir);
+
+	storage_dir = NULL;
+	vpn_storage_dir = NULL;
+	user_storage_dir = NULL;
+	user_vpn_storage_dir = NULL;
+
+	dbus_path = NULL;
+	dbus_interface = NULL;
 }
-- 
2.47.3

