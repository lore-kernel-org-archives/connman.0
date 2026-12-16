Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418891;
	b=bv1SlAlIrqfFrxk0zjWsN+4saf7AxaWR2pVi6y/JEBq95iOYoWo3S4fMpoc3tuTsV1Ya
	 U/2vsWVarLl2Bvu4mOevzbWiQxoL59NXgt9V/0l3yX45nE7qoLJHYa+J8d4utW3bsBpFZ
	 UAQ5tM8N+dVFaM+H6m7zdaxgupuikhQa/FPbJi58LYwiidRTuexsPQQrB1rsbgF3n23+F
	 Wd6kJg6pg+y0lDk26+AOFF5ccflZYbxGLpnmEGQoPkzD6NVOijrf6g+NSLnJcUUcHWx1K
	 K4ZSWJ5mLgPnfZ+0uLnItHgcg5tbeF6/uRh4I+uLWNftZlMwvz9tt1qlu2bX4fNHqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418891;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=mptLO/mIhoBgKLQXvxPYvY0cBdeBQGtJBOFHMhOpcG0=;
	b=t5Sm9dJIr58zTcesA8bfZtkP2foJ9B2PRuG4V7tMJpC0+2MGmeE1JRNBlFXe98y4zVUV
	 pCfTjHUcOnOgZQqA3pJGM8cLYJAbJsHFmkj+fKKGnLRUYPc0kMF4gLnNVCWduMlO4PMKT
	 kKWpukkJV+1Rega4CQkjm1khOiee+adbPhaL7GGsYsuD7cjXFxD6XvyuQj2mSDke0kqkG
	 Nv/rGb8+9K6m2e+Bd8CXdegsEwhNOTuurE2pW74Y1noP6kzA73nhNJrGvSUN25KXlmf/W
	 PUjsY1p6Qm/dEEuwaTFA5vvzmKQAfeI+8soytsYQV79Hqh601IB6lILFKuxWIHQ76CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=vHP+CrjF;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B566606A326
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B566606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=vHP+CrjF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=mptLO/mIhoBgKLQXvxPYvY0cBdeBQGtJBOFHMhOpcG0=; b=vHP+CrjFNEdGS/U3Dk6PDv+Uu2
	Ef59tsCIBDoRg21AIZ/wvIpb4A0hXsNYfv7JbhW4huTqSLvuek/FIxoBEwaRBn4fcZaNHmNfESsC/
	qpVixVJKgVMWGW3AF18EP9nKU/wbp2zTH3/18qEcoHW6BEK3wcrJH6I1rNGEpy1ezebBhK9bqTAKG
	nuwtnuH7jNQsb8o/qfxga+H9qjCY8342Sfv6A8oFknhR4U6Jxc14Wj7JF0Ul9Vy8rRLm0Mha2R/D/
	7qMe/JAllJe+zYSe/D8oCcAUzyBgyggc3AiQ+K8kOXoFfMc76GpwmkGYhzrWDfxzuZYP83/gzeCJF
	OxcDjmTQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmlE-0000000BFTK-3Wmw
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:01:29 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 25/41] systemd login: Implement systemd login manager
Date: Wed, 16 Dec 2026 12:58:57 +0200
Message-ID: <20261216105953.1634433-26-jussi.laakkonen@jolla.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-Score: 0.9 (/)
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
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: RCPT_COUNT_ONE(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 Message-ID: 20261216105953.1634433-26-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Implement systemd login manager using libsystemd with GIOChannel fd
watcher. The systemd login manager has a state machine documented in the
source file. States are tracked one step backwards (i.e., old state) to
ensure that transition is correct. This will aid in future development.

The systemd login manager registers to systemd to listen for login
changes based on "session". When there is an event in the systemd login
fd a status check is initialized as a delayed check (100ms delay). If
there is already a pending check new one is not started. Every status
check removes itself after doing the active user check on systemd login.
The check uses "seat0" as the default seat to get the session status and
uid.

In case the user's state is "active" the user change is done using
__connman_storage_user_change() using the active user or when the user
is loggin out (state is "logout") user is changed to root user (uid =
0). This is done to make it possible to hide (unload) all previous user
services in order to ensure that the new user wouldn't be able to access
them (and to see, e.g., WiFi service passwords).

The user change request is always pending for a reply from vpnd and
while waiting for the reply a new status check is not made. In case
there is a timeout error sent back new status check is initialized.
In case of a timeout the active uid is not changed and the new status
check initiates new user change process if the user is still in
"active" state.

When user login is changed via systemd login monitor in some occasions
root user, the default system user, may have technologies enabled which
may be confusing to the user and system components when the user is
opening up session. This change ensures that prior to user change
happening after the session is active the technologies are disabled.

This allows some technolgies, such as rfkill enabled WiFi, to be put
down in time before it is enabled again by the user configuration. This
can be the case in both boot and user change. The reason is that when
user is logging out root user is enabled, and the technologies enabled
on the root user are thus enabled as well.

The delayed check will get the most recent information when it is
changed. Having it delayed has both up and downsides: upside is that not
every fd action is a session change that requires connman action, downside
is that some session changes may come at fast pace and in theory these may
be missed. But the latest state is still the utmost intrest and this is
achieved with the delayed check.

The connection to systemd login is attempted to be restored if the fd is
detected to be closed by the GIOChannel watch. In this case both
GIOChannel and the systemd login connection are re-established, with a
500ms delay between the attempts until success. However, failure to
connect to systemd login may yield bigger problems and is not dealt in
much finesse here by anything else than a mere re-connection attempt.

Handle ENOENT as a report of session not being ready yet (undocumented
in the man pages but kind of obvious from systemd code). In such case
the polling should be kept in main loop since this is reported only when
the system is starting. Also handle ENODATA similarly to ENOENT error.
This is reported by systemd when the data is not prepared yet. User
change is monitored anyways, so getting this error simply means that we
do not quit the main loop just yet and wait for the data to get ready to
indicate what user is logged in. This way handling of ENOENT and ENODATA
helps to avoid the situation where systemd_login.c quits too early in
attempting to get the active user for the session. The result would be
improper use of the autologin user as root user, which is not desired.
---
 Makefile.am         |    4 +
 src/connman.h       |    5 +
 src/login_manager.c |   15 +
 src/systemd_login.c | 1145 +++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 1169 insertions(+)
 create mode 100644 src/systemd_login.c

diff --git a/Makefile.am b/Makefile.am
index a93b1ae7..c124d518 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -138,6 +138,10 @@ if SYSTEMD_RESOLVED_DNS_BACKEND
 src_connmand_SOURCES += src/dns-systemd-resolved.c
 endif
 
+if SYSTEMD_LOGIN
+src_connmand_SOURCES += src/systemd_login.c
+endif
+
 src_connmand_LDADD = gdbus/libgdbus-internal.la $(builtin_libadd) \
 			@GIO_LIBS@ @GLIB_LIBS@ @DBUS_LIBS@ @GNUTLS_LIBS@ \
 			-lresolv -ldl -lrt
diff --git a/src/connman.h b/src/connman.h
index e5c52258..0868b5c3 100644
--- a/src/connman.h
+++ b/src/connman.h
@@ -1199,3 +1199,8 @@ void __connman_util_cleanup(void);
 
 int __connman_login_manager_init();
 void __connman_login_manager_cleanup();
+
+#ifdef SYSTEMD_LOGIN
+int __systemd_login_init();
+void __systemd_login_cleanup();
+#endif
diff --git a/src/login_manager.c b/src/login_manager.c
index 98ddbfd3..7ae0dc52 100644
--- a/src/login_manager.c
+++ b/src/login_manager.c
@@ -34,6 +34,17 @@ int __connman_login_manager_init()
 	if (!connman_setting_get_bool("EnableLoginManager"))
 		return -EOPNOTSUPP;
 
+#ifdef SYSTEMD_LOGIN
+	int err;
+
+	err = __systemd_login_init();
+	if (err)
+		connman_warn("cannot initialize systemd login manager (%s)",
+					strerror(-err));
+
+	return err;
+#endif
+
 	return 0;
 }
 
@@ -41,4 +52,8 @@ void __connman_login_manager_cleanup()
 {
 	if (!connman_setting_get_bool("EnableLoginManager"))
 		return;
+
+#ifdef SYSTEMD_LOGIN
+	__systemd_login_cleanup();
+#endif
 }
diff --git a/src/systemd_login.c b/src/systemd_login.c
new file mode 100644
index 00000000..42955bc6
--- /dev/null
+++ b/src/systemd_login.c
@@ -0,0 +1,1145 @@
+/*
+ *
+ *  Connection Manager
+ *
+ *  Copyright (C) 2020  Jolla Ltd.
+ *  Copyright (C) 2020  Open Mobile Platform LLC.
+ *
+ *  This program is free software; you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License version 2 as
+ *  published by the Free Software Foundation.
+ *
+ *  This program is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with this program; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ *
+ */
+
+#ifdef HAVE_CONFIG_H
+#include <config.h>
+#endif
+
+#include <errno.h>
+#include <stdio.h>
+#include <string.h>
+#include <strings.h>
+
+#include <glib.h>
+#include <systemd/sd-login.h>
+
+#include "connman.h"
+
+#define DEFAULT_SEAT "seat0"
+
+enum sd_session_state {
+	/* Invalid and for handling future states, which are ignored. */
+	SD_SESSION_UNDEF,
+	/* user not logged in */
+	SD_SESSION_OFFLINE,
+	/* user not logged in, but some user services running */
+	SD_SESSION_LINGERING,
+	/*
+	 * non-documented state - apparently preceeds session active state.
+	 * https://github.com/systemd/systemd/blob/master/src/login/
+	 * logind-user.c#L878
+	 */
+	SD_SESSION_OPENING,
+	/*
+	 * user logged in, but not active, i.e. has no session in the
+	 * foreground
+	 */
+	SD_SESSION_ONLINE,
+	/*
+	 * user logged in, and has at least one active session, i.e. one
+	 * session in the foreground.
+	 */
+	SD_SESSION_ACTIVE,
+	/*
+	 * user not logged in, and not lingering, but some processes are still
+	 * around.
+	 */
+	SD_SESSION_CLOSING,
+};
+
+/*
+ * The state machine used here contains 7 different states:
+ *  0. idle (SL_IDLE),
+ *  1. systemd initialized (SL_SD_INITIALIZED)
+ *  2. connected (SL_CONNECTED)
+ *  3. initial status check (SL_INITIAL_STATUS_CHECK)
+ *  4. status check (SL_STATUS_CHECK)
+ *  5. waiting for user change reply (SL_WAITING_USER_CHANGE_REPLY)
+ *  6. waiting for user change reply with a delayed status check
+ *     (SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED)
+ *
+ * The initial status check (3.) is always done at initialization and only in
+ * initialization. Depending on the current active user id (uid) the state is
+ * changed either back to systemd initialized (1.) or to waiting for user
+ * change reply (5.).
+ *
+ * If the initial status check (3.) completes without any change before the
+ * GIOChannel listener for the systemd login fd is created state is changed
+ * back to initialized. After this the state is changed to connected (2.) if
+ * the systemd login fd listener can be created. If not, the change to
+ * connected state (2.) is delayed until the listener is established. State
+ * changes back to idle (0.) when re-establishing the listener in order to make
+ * sure that the systemd login connection is working.
+ *
+ * If there is a uid change while waiting for a reply to initial request (5.)
+ * the listener for the systemd login fd has been created using GIOChannel. The
+ * state transfer depends on this, and if there is activity in the fd while
+ * waiting for reply (5.) state is transferred to waiting for reply with a
+ * delayed status check (6.). There can be only one delayed status check as
+ * the most recent status of the user will be retrieved with the check and
+ * further status checks are not necessary.
+ *
+ * After the systemd login fd listener is created and in connected state the
+ * events on the fd will trigger a change to status check state (4.) and if
+ * there is a change on the uid state is transferred to waiting for reply (5.).
+ * In this state, similarly when transferring from initial status check (3.)
+ * other fd events create a delayed status check and state is changed (to 6.).
+ * Either without change to uid or after a reply state is changed back to
+ * connected (2.).
+ *
+ * The key difference between initial status check (3.) and status check (4.)
+ * is that initial status check (3.) will get 2 replies and change to connmand
+ * active uid is immident, and a reply from connman-vpnd is expected. The
+ * initial status check (3.) does only preparation for connmand since at the
+ * time of the check the other components normally involved in the user change
+ * are not initialized yet. The regular status check (4.) will behave as if the
+ * user change would have become via D-Bus API. One reply is expected and after
+ * this the state changes back to connected (2.).
+ *
+ * The following depicts the state transition diagram with additional
+ * clarifications on certain state changes:
+ *
+ *      |===================|
+ *      |                   |
+ *      |    0. SL_IDLE     |
+ *      |                   |
+ *      |===================|
+ *           ^         |
+ *          / \        |
+ *           |        \ /
+ *           |         v
+ *      |======================|  [initialized]  |============================|
+ *      |                      |---------------->|                            |
+ *      | 1. SL_SD_INITIALIZED |                 | 3. SL_INITIAL_STATUS_CHECK |
+ *      |                      |    [!change]    |                            |
+ *      |======================|<----------------|============================|
+ *           ^      |      ^                                 |
+ *          / \     |     / \                                |
+ *           |      |      |   [reply && !fd listener]       | [change]
+ *           |      |      \-------------------------\       |
+ *           |     \ /                               |      \ /
+ *           |      v                                |       v
+ *      |===================|                |================================|
+ *      |                   | [reply &&      |                                |
+ *  /-->|  2. SL_CONNECTED  |  fd listener ] | 5.SL_WAITING_USER_CHANGE_REPLY |
+ *  |   |                   |<---------------|                                |
+ *  |   |===================|                |================================|
+ *  |           ^      |                            ^       |
+ *  |          / \     |                           / \      |
+ *  | [!change] |      | [fd triggered]             |       | [!reply &&
+ *  |           |     \ /                           |       |  new fd trigger]
+ *  |           |      v                            |       |
+ *  |   |====================|                      |       |
+ *  |   |                    |       [change]       |       |
+ *  |   | 4. SL_STATUS_CHECK |-----------------------/      |
+ *  |   |                    |                              |
+ *  |   |====================|                             \ /
+ *  |                                                       v
+ *  |                           |=============================================|
+ *  |          [reply]          |                                             |
+ *  \---------------------------| 6. SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED |
+ *                              |                                             |
+ *                              |=============================================|
+*/
+
+enum sl_state {
+	SL_IDLE						= 0x0000, // 0
+	SL_SD_INITIALIZED				= 0x0001, // 1
+	SL_CONNECTED					= 0x0002, // 2
+	SL_INITIAL_STATUS_CHECK				= 0x0004, // 3
+	SL_STATUS_CHECK					= 0x0008, // 4
+	SL_WAITING_USER_CHANGE_REPLY			= 0x0010, // 5
+	SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED	= 0x0020, // 6
+};
+
+struct systemd_login_data {
+	enum sl_state state;
+	enum sl_state old_state;
+	uid_t active_uid;
+	sd_login_monitor *login_monitor;
+	guint iochannel_in_id;
+	guint restore_sd_connection_id;
+	guint delayed_status_check_id;
+	bool prepare_only;
+	unsigned int pending_replies;
+};
+
+struct systemd_login_data *login_data = NULL;
+
+static const char *state2string(enum sl_state state)
+{
+	switch (state) {
+	case SL_IDLE:
+		return "idle";
+	case SL_SD_INITIALIZED:
+		return "initialized";
+	case SL_CONNECTED:
+		return "connected";
+	case SL_INITIAL_STATUS_CHECK:
+		return "initial status check";
+	case SL_STATUS_CHECK:
+		return "status check";
+	case SL_WAITING_USER_CHANGE_REPLY:
+		return "waiting reply";
+	case SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED:
+		return "waiting reply and delayed";
+	}
+
+	return "invalid state";
+}
+
+/*
+ * To ease debugging, have state numbers as integers. Return the index of the
+ * first bit set.
+ */
+static int state2int(enum sl_state state)
+{
+	return ffs((int)state);
+}
+
+static bool change_state(struct systemd_login_data *login_data,
+			enum sl_state new_state, bool change, bool force)
+{
+	enum sl_state old_state;
+
+	if (!login_data)
+		return false;
+
+	if (login_data->state == new_state) {
+		DBG("no change");
+		return true;
+	}
+
+	if (force && change) {
+		DBG("force state change %d:%-26s -> %d:%s",
+					state2int(login_data->state),
+					state2string(login_data->state),
+					state2int(new_state),
+					state2string(new_state));
+
+		/* Drop history when forced */
+		login_data->old_state = new_state;
+		login_data->state = new_state;
+
+		return true;
+	}
+
+	old_state = login_data->old_state;
+
+	switch (login_data->state) {
+	case SL_IDLE:
+		switch (new_state) {
+		case SL_SD_INITIALIZED:
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_SD_INITIALIZED:
+		switch (new_state) {
+		case SL_IDLE:
+			if (old_state & ~(SL_INITIAL_STATUS_CHECK |
+						SL_CONNECTED |
+						SL_WAITING_USER_CHANGE_REPLY))
+				goto err;
+
+			break;
+		case SL_CONNECTED:
+			if (old_state & ~(SL_IDLE | SL_INITIAL_STATUS_CHECK |
+						SL_WAITING_USER_CHANGE_REPLY))
+				goto err;
+
+			break;
+		case SL_INITIAL_STATUS_CHECK:
+			if (old_state != SL_IDLE)
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_CONNECTED:
+		switch (new_state) {
+		case SL_SD_INITIALIZED:
+			if (old_state & (SL_IDLE | SL_INITIAL_STATUS_CHECK))
+				goto err;
+
+			break;
+		case SL_STATUS_CHECK:
+			if (old_state & (SL_IDLE | SL_INITIAL_STATUS_CHECK))
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_INITIAL_STATUS_CHECK:
+		switch (new_state) {
+		case SL_SD_INITIALIZED:
+			if (old_state != SL_SD_INITIALIZED)
+				goto err;
+
+			break;
+		case SL_WAITING_USER_CHANGE_REPLY:
+			if (old_state != SL_SD_INITIALIZED)
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_STATUS_CHECK:
+		switch (new_state) {
+		case SL_CONNECTED:
+			if (old_state != SL_CONNECTED)
+				goto err;
+
+			break;
+		case SL_WAITING_USER_CHANGE_REPLY:
+			if (old_state != SL_CONNECTED)
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_WAITING_USER_CHANGE_REPLY:
+		switch (new_state) {
+		case SL_SD_INITIALIZED:
+			if (old_state != SL_INITIAL_STATUS_CHECK)
+				goto err;
+
+			break;
+		case SL_CONNECTED:
+			/*
+			 * While waiting for reply connection may have been
+			 * established if in initial status check state.
+			 */
+			if (old_state & ~(SL_INITIAL_STATUS_CHECK |
+						SL_STATUS_CHECK))
+				goto err;
+
+			break;
+		case SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED:
+			if (old_state & ~(SL_INITIAL_STATUS_CHECK |
+						SL_STATUS_CHECK))
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	case SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED:
+		switch (new_state) {
+		case SL_CONNECTED:
+			if (old_state != SL_WAITING_USER_CHANGE_REPLY)
+				goto err;
+
+			break;
+		default:
+			goto err;
+		}
+
+		break;
+	}
+
+	if (change) {
+		DBG("state %d:%-26s -> %d:%s",state2int(login_data->state),
+					state2string(login_data->state),
+					state2int(new_state),
+					state2string(new_state));
+
+		login_data->old_state = login_data->state;
+		login_data->state = new_state;
+	}
+
+	return true;
+
+err:
+	DBG("invalid state change %d:%-26s -> %d:%s (old state %d:%s)",
+				state2int(login_data->state),
+				state2string(login_data->state),
+				state2int(new_state), state2string(new_state),
+				state2int(old_state), state2string(old_state));
+
+	return false;
+}
+
+static bool is_preparing(struct systemd_login_data *login_data)
+{
+	if (!login_data)
+		return false;
+
+	return login_data->prepare_only && !login_data->iochannel_in_id;
+}
+
+static enum sd_session_state get_session_state(const char *state)
+{
+	if (!g_strcmp0(state, "online"))
+		return SD_SESSION_ONLINE;
+
+	if (!g_strcmp0(state, "active"))
+		return SD_SESSION_ACTIVE;
+
+	if (!g_strcmp0(state, "closing"))
+		return SD_SESSION_CLOSING;
+
+	if (!g_strcmp0(state, "offline"))
+		return SD_SESSION_OFFLINE;
+
+	if (!g_strcmp0(state, "lingering"))
+		return SD_SESSION_LINGERING;
+
+	if (!g_strcmp0(state, "opening"))
+		return SD_SESSION_OPENING;
+
+	connman_warn("unknown sd_login state %s", state);
+
+	return SD_SESSION_UNDEF;
+}
+
+/*
+ * This may report -ENOENT, which is not necessarily an error but an indication
+ * that the session is not ready yet, which must be handled by caller.
+ */
+static int get_session_uid_and_state(uid_t *uid,
+					enum sd_session_state *session_state)
+{
+	char *session = NULL;
+	char *state = NULL;
+	int err;
+
+	DBG("");
+
+	*uid = 0;
+	*session_state = SD_SESSION_UNDEF;
+
+	err = sd_seat_get_active(DEFAULT_SEAT, &session, uid);
+	if (err < 0) {
+		/* No not regard -ENOENT as error, session is not ready yet */
+		if (err != -ENOENT && err != -ENODATA)
+			connman_warn("err %d failed to get active session "
+						"and/or user for seat %s", err,
+						DEFAULT_SEAT);
+
+		goto out;
+	}
+
+	if (!session) {
+		DBG("no session");
+		err = -EINVAL;
+		goto out;
+	}
+
+	if (sd_session_is_remote(session) == 1) {
+		DBG("ignore remote session %s", session);
+		err = -EREMOTE;
+		goto out;
+	}
+
+	err = sd_uid_get_state(*uid, &state);
+	if (err < 0) {
+		connman_warn("err %d failed to get state for uid %d "
+					"session %s", err, *uid, session);
+		goto out;
+	}
+
+	*session_state = get_session_state(state);
+
+out:
+	g_free(session);
+	g_free(state);
+
+	if (err)
+		return err;
+
+	return (*session_state != SD_SESSION_UNDEF && *uid != 0) ? 0 : -EINVAL;
+}
+
+static int init_delayed_status_check(struct systemd_login_data *login_data);
+
+static void user_change_result_cb(uid_t uid, int err, void *user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+
+	if (login_data->state & ~(SL_WAITING_USER_CHANGE_REPLY |
+				SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED)) {
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return;
+	}
+
+	if (!change_state(login_data, is_preparing(login_data) ?
+				SL_SD_INITIALIZED : SL_CONNECTED, false,
+				false)) {
+		DBG("cannot change state");
+		return;
+	}
+
+	if (!login_data->pending_replies) {
+		connman_warn("not expecting a reply on user change result");
+		return;
+	}
+
+	login_data->pending_replies--;
+
+	DBG("pending_replies %d", login_data->pending_replies);
+
+	/*
+	 * In case there is an error the user change is not done and the
+	 * active uid should be changed what is reported back. Usually
+	 * storage reverts back to using root as user.
+	 */
+	switch (err) {
+	case 0:
+		connman_info("user changed to %u", uid);
+		break;
+	case -EINPROGRESS:
+		if (login_data->pending_replies) {
+			DBG("user change to %u is pending for reply", uid);
+			return;
+		}
+
+		/*
+		 * If there are no reply is pending the next reply would be
+		 * ignored anyways. Change state to appropriate one.
+		 */
+		goto out;
+	case -ETIMEDOUT:
+		/* In case of D-Bus timeout try to initialize delayed check */
+		init_delayed_status_check(login_data);
+		goto out;
+	case -EALREADY:
+		/* User is already set, clear pending count and stop */
+		connman_info("user already set to %u", uid);
+		login_data->pending_replies = 0;
+		goto out;
+	default:
+		connman_warn("user change to %u not successful %d:%s",
+					login_data->active_uid, err,
+					strerror(-err));
+	}
+
+	if (uid != login_data->active_uid) {
+		connman_warn("changed to different user %d than "
+					"requested (%d)", uid,
+					login_data->active_uid);
+		login_data->active_uid = uid;
+	}
+
+out:
+	change_state(login_data, is_preparing(login_data) ?
+				SL_SD_INITIALIZED : SL_CONNECTED, true, false);
+}
+
+static int check_session_status(struct systemd_login_data *login_data)
+{
+	enum sd_session_state state;
+	uid_t uid;
+	int err = 0;
+
+	DBG("");
+
+	if (login_data->state & ~(SL_SD_INITIALIZED | SL_CONNECTED)) {
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return -EINVAL;
+	}
+
+	if (!change_state(login_data, is_preparing(login_data) ?
+				SL_INITIAL_STATUS_CHECK : SL_STATUS_CHECK,
+				true, false)) {
+		DBG("invalid state change");
+		return -EINVAL;
+	}
+
+	err = get_session_uid_and_state(&uid, &state);
+	switch (err) {
+	case 0:
+		break;
+	case -ENOENT:
+		/* Session is not proabably ready yet */
+		DBG("session not ready yet");
+		goto out;
+	case -ENODATA:
+		/* Session data is not ready yet */
+		DBG("session data is not prepared yet");
+		goto out;
+	default:
+		DBG("failed to get uid %u and/or state %d", uid, state);
+		err = -EINVAL;
+		goto out;
+	}
+
+	switch (state) {
+	case SD_SESSION_OFFLINE:
+		DBG("user %u is offline", uid);
+		goto out;
+	case SD_SESSION_LINGERING:
+		DBG("user %u is lingering", uid);
+		goto out;
+	case SD_SESSION_OPENING:
+		DBG("user %u is opening session", uid);
+
+		/*
+		 * The system main user (root) is in use prior to user change
+		 * is in effect. This ensures that all technologies are off
+		 * when logging in also after boot. get_session_uid_and_state()
+		 * ignores remote sessions so this is not triggered by, e.g.,
+		 * new ssh connection.
+		 */
+		__connman_technology_disable_all();
+		goto out;
+	case SD_SESSION_ACTIVE:
+		if (uid == login_data->active_uid) {
+			DBG("user %u already active", uid);
+			goto out;
+		}
+
+		DBG("active user changed, change to uid %d", uid);
+		login_data->active_uid = uid;
+		goto reply;
+	case SD_SESSION_ONLINE:
+		if (uid == login_data->active_uid)
+			DBG("user %u left foreground, wait for logout", uid);
+
+		DBG("uid %u is online", uid);
+		goto out;
+	case SD_SESSION_CLOSING:
+		DBG("logout, go to root");
+		login_data->active_uid = 0;
+		goto reply;
+	case SD_SESSION_UNDEF:
+		DBG("unsupported status");
+		err = -EINVAL;
+		goto out;
+	}
+
+reply:
+	/*
+	 * Change state before because when doing initial check.
+	 * __connman_storage_change_user() calls the result cb immediately.
+	 */
+	if (!change_state(login_data, SL_WAITING_USER_CHANGE_REPLY, true,
+				false)) {
+		DBG("invalid state change");
+		err = -EINVAL;
+		goto out;
+	}
+
+	/* Initial check expects 2 replies */
+	login_data->pending_replies = login_data->prepare_only ? 2 : 1;
+
+	err = __connman_storage_change_user(login_data->active_uid,
+				user_change_result_cb, login_data,
+				login_data->prepare_only);
+	/* In case of error change state */
+	if (err && err != -EINPROGRESS)
+		goto out;
+
+	return err;
+
+out:
+	if (!change_state(login_data, is_preparing(login_data) ?
+				SL_SD_INITIALIZED : SL_CONNECTED, true,
+				false)) {
+		DBG("invalid state change");
+		err = -EINVAL;
+	}
+
+	return err;
+}
+
+static gboolean delayed_status_check(gpointer user_data);
+static void clean_delayed_status_check(gpointer user_data);
+
+static int do_session_status_check(struct systemd_login_data *login_data)
+{
+	int err;
+
+	DBG("");
+
+	if (!login_data)
+		return -ENOENT;
+
+	switch (login_data->state) {
+	case SL_IDLE:
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return -ENOTCONN;
+	case SL_SD_INITIALIZED:
+		DBG("initial session status check");
+		login_data->prepare_only = true;
+		return check_session_status(login_data);
+	case SL_CONNECTED:
+		DBG("check session status");
+		login_data->prepare_only = false;
+		return check_session_status(login_data);
+	case SL_INITIAL_STATUS_CHECK:
+		/* fall through */
+	case SL_STATUS_CHECK:
+		return -EINPROGRESS;
+	case SL_WAITING_USER_CHANGE_REPLY:
+
+		DBG("user change is pending");
+
+		err = init_delayed_status_check(login_data);
+		if (err)
+			return err;
+
+		if (!change_state(login_data,
+				SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED,
+				true, false))
+			return -EINVAL;
+
+		return -EINPROGRESS;
+	case SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED:
+		return -EINPROGRESS;
+	}
+
+	return 0;
+}
+
+static gboolean delayed_status_check(gpointer user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+	int err;
+
+	DBG("");
+
+	if (login_data->state == SL_WAITING_USER_CHANGE_REPLY_AND_DELAYED) {
+		DBG("reply pending and check already delayed, continue");
+		return G_SOURCE_CONTINUE;
+	}
+
+	if (login_data->state != SL_CONNECTED) {
+		DBG("invalid state %d:%s - continue",
+					state2int(login_data->state),
+					state2string(login_data->state));
+		return G_SOURCE_CONTINUE;
+	}
+
+	err = do_session_status_check(login_data);
+	switch (err) {
+	case 0:
+		break;
+	case -EINPROGRESS:
+		break;
+	case -ENOENT:
+	case -ENODATA:
+		/* Session is not ready yet, keep in loop */
+		return G_SOURCE_CONTINUE;
+	default:
+		DBG("failed to check session status: %d:%s", err,
+					strerror(-err));
+	}
+
+	login_data->delayed_status_check_id = 0;
+	return G_SOURCE_REMOVE;
+}
+
+#define DELAYED_STATUS_CHECK_TIMEOUT 100
+
+static int init_delayed_status_check(struct systemd_login_data *login_data)
+{
+	DBG("");
+
+	if (!login_data)
+		return -ENOENT;
+
+	if (login_data->delayed_status_check_id) {
+		DBG("delayed_status_check_id exists");
+		return -EINPROGRESS;
+	}
+
+	login_data->delayed_status_check_id = g_timeout_add_full(
+				G_PRIORITY_DEFAULT,
+				DELAYED_STATUS_CHECK_TIMEOUT,
+				delayed_status_check, login_data,
+				clean_delayed_status_check);
+
+	return 0;
+}
+
+static void clean_delayed_status_check(gpointer user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+	guint id;
+
+	DBG("");
+
+	if (login_data->delayed_status_check_id) {
+		/*
+		 * g_source_remove() calls this function as well and it is
+		 * required to set the id to zero before this happens to avoid
+		 * double removal.
+		 */
+		id = login_data->delayed_status_check_id;
+		login_data->delayed_status_check_id = 0;
+		g_source_remove(id);
+	}
+}
+
+#define RESTORE_CONNETION_TIMEOUT 500
+
+static gboolean restore_sd_connection(gpointer user_data);
+static int init_restore_sd_connection(struct systemd_login_data *login_data);
+static void clean_restore_sd_connection(gpointer user_data);
+static void close_io_channel(struct systemd_login_data *login_data);
+
+static gboolean io_channel_cb(GIOChannel *source, GIOCondition condition,
+			gpointer user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+	int err;
+
+	DBG("");
+
+	if (login_data->state < SL_CONNECTED) {
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return -EINVAL;
+	}
+
+	if (condition & G_IO_IN) {
+		err = init_delayed_status_check(login_data);
+		if (err && err != -EINPROGRESS)
+			DBG("failed to check session status");
+
+		if (sd_login_monitor_flush(login_data->login_monitor) < 0)
+			connman_warn("failed to flush systemd login monitor");
+
+	} else if (condition & G_IO_ERR) {
+		DBG("iochannel error, closing");
+
+		/* Clean the id to avoid double removal before closing */
+		login_data->iochannel_in_id= 0;
+		close_io_channel(login_data);
+
+		err = init_restore_sd_connection(login_data);
+		if (err == -EALREADY || err == -EINPROGRESS)
+			DBG("re-connection pending");
+
+		return G_SOURCE_REMOVE;
+	}
+
+	return G_SOURCE_CONTINUE;
+}
+
+static int init_io_channel(struct systemd_login_data *login_data)
+{
+	GIOChannel *io_channel_in;
+	int fd;
+
+	DBG("");
+
+	if (!login_data || !login_data->login_monitor)
+		return -ENOENT;
+
+	if (login_data->iochannel_in_id)
+		return -EALREADY;
+
+	if (login_data->state < SL_SD_INITIALIZED) {
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return -EINVAL;
+	}
+
+	if (!change_state(login_data, SL_CONNECTED, false, false)) {
+		DBG("invalid state change");
+		return -EINVAL;
+	}
+
+	fd = sd_login_monitor_get_fd(login_data->login_monitor);
+	if (fd < 0) {
+		connman_error("cannot init connection to systemd logind");
+		return -ECONNABORTED;
+	}
+
+	/* GIOChannel is released when the watch source is removed */
+	io_channel_in = g_io_channel_unix_new(fd);
+	login_data->iochannel_in_id = g_io_add_watch(io_channel_in,
+				G_IO_IN | G_IO_ERR, io_channel_cb, login_data);
+
+	/* user_change_result_cb() will set to SL_CONNECTED after completed */
+	if (login_data->state != SL_WAITING_USER_CHANGE_REPLY)
+		change_state(login_data, SL_CONNECTED, true, false);
+
+	return 0;
+}
+
+static void close_io_channel(struct systemd_login_data *login_data)
+{
+	guint id;
+
+	DBG("");
+
+	/* Ignore invalid state */
+	if (login_data->state < SL_CONNECTED)
+		DBG("invalid state %d:%s - state change is forced",
+					state2int(login_data->state),
+					state2string(login_data->state));
+
+	if (login_data->iochannel_in_id) {
+		id = login_data->iochannel_in_id;
+		login_data->iochannel_in_id = 0;
+		g_source_remove(id);
+	}
+
+	change_state(login_data, SL_SD_INITIALIZED, true, true);
+}
+
+static int init_sd_login_monitor(struct systemd_login_data *login_data)
+{
+	int err;
+
+	DBG("");
+
+	if (!login_data)
+		return -ENOENT;
+
+	if (login_data->login_monitor)
+		return -EALREADY;
+
+	if (login_data->state > SL_SD_INITIALIZED) {
+		DBG("invalid state %d:%s", login_data->state,
+					state2string(login_data->state));
+		return -EINVAL;
+	}
+
+	if (!change_state(login_data, SL_SD_INITIALIZED, false, false)) {
+		DBG("invalid state change");
+		return -EINVAL;
+	}
+
+	err = sd_login_monitor_new("session", &login_data->login_monitor);
+	if (err < 0) {
+		connman_error("failed to init systemd login monitor %d:%s)",
+					err, strerror(-err));
+		login_data->login_monitor = NULL;
+		err = -ECONNABORTED;
+	}
+
+	change_state(login_data, SL_SD_INITIALIZED, true, false);
+
+	return err;
+}
+
+static void close_sd_login_monitor(struct systemd_login_data *login_data)
+{
+	DBG("");
+
+	if (!login_data || !login_data->login_monitor)
+		return;
+
+	/* When closing ignore the state and go to idle */
+	if (login_data->state > SL_SD_INITIALIZED)
+		DBG("invalid state %d:%s - state change is forced",
+					state2int(login_data->state),
+					state2string(login_data->state));
+
+	/* sd_login_monitor_unref returns NULL according to C API. */
+	login_data->login_monitor =
+			sd_login_monitor_unref(login_data->login_monitor);
+
+	change_state(login_data, SL_IDLE, true, true);
+}
+
+static gboolean restore_sd_connection(gpointer user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+	int err;
+
+	DBG("");
+
+	if (login_data->state < SL_SD_INITIALIZED) {
+		DBG("invalid state %d:%s", state2int(login_data->state),
+					state2string(login_data->state));
+		return G_SOURCE_CONTINUE;
+	}
+
+	if (login_data->login_monitor)
+		close_sd_login_monitor(login_data);
+
+	err = init_sd_login_monitor(login_data);
+	switch (err) {
+	case 0:
+		break;
+	case -ENOENT:
+		connman_error("failed to initialize sd login monitor, "
+					"missing data, stop retry");
+		break;
+	case -EINVAL:
+		/*
+		 * State machine in invalid state, force state change and
+		 * initialize systemd login monitor at next call.
+		 */
+		change_state(login_data, SL_IDLE, true, true);
+	default:
+		DBG("failed to initialize sd login monitor, retry");
+		return G_SOURCE_CONTINUE; /* Try again later */
+	}
+
+	err = init_io_channel(login_data);
+	switch (err) {
+	case 0:
+		break;
+	case -ENOENT:
+		connman_error("failed to initialize sd login monitor io "
+					"channel (missing data) stop retry");
+		break;
+	case -EINVAL:
+		/*
+		 * State machine in invalid state, force state change and
+		 * initialize systemd login monitor at next call.
+		 */
+		change_state(login_data, SL_SD_INITIALIZED, true, true);
+	default:
+		DBG("failed to init io channel, retry");
+		close_io_channel(login_data);
+		return G_SOURCE_CONTINUE; /* Try again later */
+	}
+
+	login_data->restore_sd_connection_id = 0;
+	return G_SOURCE_REMOVE;
+}
+
+static int init_restore_sd_connection(struct systemd_login_data *login_data)
+{
+	DBG("");
+
+	if (!login_data)
+		return -EINVAL;
+
+	if (login_data->restore_sd_connection_id) {
+		DBG("restore_sd_connection_id exists");
+		return -EALREADY;
+	}
+
+	login_data->restore_sd_connection_id = g_timeout_add_full(
+				G_PRIORITY_DEFAULT, RESTORE_CONNETION_TIMEOUT,
+				restore_sd_connection, login_data,
+				clean_restore_sd_connection);
+
+	return -EINPROGRESS;
+}
+
+static void clean_restore_sd_connection(gpointer user_data)
+{
+	struct systemd_login_data *login_data = user_data;
+	gint id;
+
+	if (login_data->restore_sd_connection_id) {
+		id = login_data->restore_sd_connection_id;
+		login_data->restore_sd_connection_id = 0;
+		g_source_remove(id);
+	}
+}
+
+static void uid_changed(uid_t uid)
+{
+	if (!login_data)
+		return;
+
+	DBG("uid change from %u to %u", login_data->active_uid, uid);
+
+	login_data->active_uid = uid;
+}
+
+static struct connman_notifier systemd_login_notifier = {
+	.name			= "systemd_login",
+	.priority		= CONNMAN_NOTIFIER_PRIORITY_DEFAULT,
+	.storage_uid_changed	= uid_changed
+};
+
+int __systemd_login_init()
+{
+	int err;
+
+	DBG("");
+
+	if (login_data)
+		return -EALREADY;
+
+	login_data = g_new0(struct systemd_login_data, 1);
+	connman_notifier_register(&systemd_login_notifier);
+
+	err = init_sd_login_monitor(login_data);
+	if (err) {
+		connman_warn("failed to initialize login monitor");
+		goto delayed;
+	}
+
+	/*
+	 * With early, initial call do only preparing steps for user change
+	 * since everything is not initialized yet. Both connmand and vpnd
+	 * will return replies in this case.
+	 */
+	login_data->prepare_only = true;
+
+	err = do_session_status_check(login_data);
+	if (err && err != -EINPROGRESS)
+		DBG("failed to get initial user login status");
+
+	err = init_io_channel(login_data);
+	if (err) {
+		connman_warn("failed to initialize io channel");
+		goto delayed;
+	}
+
+	return 0;
+
+delayed:
+	DBG("do delayed start");
+
+	return init_restore_sd_connection(login_data);
+}
+
+void __systemd_login_cleanup()
+{
+	DBG("");
+
+	if (!login_data)
+		return;
+
+	clean_restore_sd_connection(login_data);
+	clean_delayed_status_check(login_data);
+
+	close_io_channel(login_data);
+	close_sd_login_monitor(login_data);
+
+	connman_notifier_unregister(&systemd_login_notifier);
+
+	g_free(login_data);
+	login_data = NULL;
+}
-- 
2.47.3

