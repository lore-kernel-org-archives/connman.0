Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418839;
	b=Y7FGw/6NBqZGikuKKCpTshi8PrMyhoAPxJjrwCgVH27uYBGw8vzQbcdHQnEW1JJ0Vf1p
	 bA5dSN/cLXGNK3iY35cFYta9QnBX1MoakFqK4AS3rb6b+gSFxWkEFEeT0qTgwdxhAXBl7
	 sUfc3lYZmmxFkIkGsZKmLN8wDjri+kEDlbi4tojR2QFJweCVAdI1RGtgeF5dDb0HcU//3
	 OmyNjMJFT8SYwI+QOSil7dgmohSSso9ecudcmBt8NrAugKMeqFR4JuFnBq/3wwcLtJcJ6
	 cSE/hAzSK8aQbUmegy49804FiqFu8XSoCY1o7KiQ/pGoZMIxibN1ia/YdF/K5eKcvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=frZpNRo/3itqzGGcPlTgC+UnDnz72RB8bYSOKznHujQ=;
	b=x2atXfSOsmekmzMsHKMxduu4ZYOGyjDc2CrJZlOhS2HFtNZAbsnfOmKkg2vbEHtGxc0r
	 NHiNkEMHnOs5buyS+c43KFEFyHowaXdwaGf6z4h+ud3s56EEzxtT++e6OSyJ+PSWlBHWS
	 Jnf05NeVSuPD7D1vByFKIgq9S35Q1zOy/snQzXQyxxvBUJf9bxUdulYZQo2V/13xywOA7
	 ZGTTmCWCO9IdsJ9cok+/LQUGNW3JRE55Zr+2PTs397g5uGbMBoCCN+kkI6z3Nhezy9j2V
	 l5MfQyLJlFTKwOljIw2wKZS17gL60CcuV+Kpy7JOeeFNjEe9jTZrq/AlP1Qhy7oyQ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="b+R/mvGi";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A6D606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A6D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=b+R/mvGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=frZpNRo/3itqzGGcPlTgC+UnDnz72RB8bYSOKznHujQ=; b=b+R/mvGi/Pcn8tqCxYS1c/O/vo
	6fHUIteeGmRsPWVzSR2te97n27i3bV/iWqemlgLKt9rQU4CpoUjxGLziCTVxEnQYO5C7/Mu0N9viR
	CysNbnfslpYkYRkc2FwFXAGA6og85FnlKQYod2HQAGfM90m2XmW+O2EhW7pN8LecoNA6MmnGE+aIm
	LOVVsjhDe7apVUDpf1NPCKNOlV3W6nsodZ4Mk7Zb2T27nMaZ/KFqqGTHYr/gVa9fMjLdAWVlFbkCI
	VsUBB6+fvQ6tqryD0oRuhlq8EnjHULfUVtqumSoV/bYO8TGuPk5VwlwMJftUnN/6f3Enudo6rrfkH
	Cu6ZEJig==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmkL-0000000BFTK-0wkA
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:37 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 07/41] service: Implement service unload and load functionality for multi-user
Date: Wed, 16 Dec 2026 12:58:39 +0200
Message-ID: <20261216105953.1634433-8-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.6 (-)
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
 Symbol: BAYES_HAM(-2.99)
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
 X-Symbol: BAYES_HAM(-2.99); Message probably ham, probability:  [99.94%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-8-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Implement __connman_service_unload_services() for removing services from
use and __connman_service_load_services() for triggering and adding
load_wifi_services() to main loop for loading services. In this case
services are loaded immediately without timeout, different from
initialization of service.c.

Unload also the VPN services when changing user in multiuser
environment. This is to cover situations when the user change from vpnd
hasn't yet signaled about removed VPNs.

Always send a reply from GetProperties. This may not be reached but
returning NULL and leaving the pending call awaiting will make D-Bus
daemon unhappy as the default maximum amount of pending call replies
is limited.

Unloading of the services is done as the last step before the user paths
are changed when changing user. After unloading the services the changes
must be immediatelly sent (signaled).

This is required because if there are identical services used (e.g. two
different users use the same WiFi network) then the delayed change signal
can contain same identifier in both changed and removed lists. This would
otherwise cause confusion in other components relying on these changed
signals.

Add a new boolean "removing" for service struct to indicate that this
service is being removed. Trigger it on in __connman_service_remove()
before disconnect is being attempted to avoid the IPv6 connection
getting re-attempted for online state if it happens to be in ready state
whereas the IPv4, already disconnected, is in online state when removing
a service.

In this case the service would be re-added by service_save() called in
service_indicate_state() as the combined state of disconnect + ready =
ready. As an result, the service file is saved and user cannot get rid
of this service. The changes made here address a deficiency in the
service state machine.

The boolean is not yet propagated upwards to D-Bus nor it is notified to
any other notifier register component. It is meant to be internal only
and when the service is still being kept as the network is present this
boolean is reverted back to "false", the default.
---
 src/service.c | 198 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 197 insertions(+), 1 deletion(-)

diff --git a/src/service.c b/src/service.c
index ae86db45..97d17c6b 100644
--- a/src/service.c
+++ b/src/service.c
@@ -224,6 +224,7 @@ struct connman_service {
 	bool hidden_service;
 	char *config_file;
 	char *config_entry;
+	bool removing;
 };
 
 static bool allow_property_changed(struct connman_service *service);
@@ -4500,6 +4501,14 @@ bool connman_service_set_autoconnect(struct connman_service *service,
 	return true;
 }
 
+static void service_set_removing(struct connman_service *service,
+							bool removing)
+{
+	const bool newval = removing ? true : false;
+	if (service->removing != newval)
+		service->removing = newval;
+}
+
 static void append_security(DBusMessageIter *iter, void *user_data)
 {
 	struct connman_service *service = user_data;
@@ -6071,7 +6080,7 @@ static DBusMessage *get_properties(DBusConnection *conn,
 
 	reply = dbus_message_new_method_return(msg);
 	if (!reply)
-		return NULL;
+		return __connman_error_failed(msg, ENOMEM);
 
 	dbus_message_iter_init_append(reply, &array);
 
@@ -7434,6 +7443,27 @@ bool __connman_service_remove(struct connman_service *service)
 	if (!service->favorite && !is_idle(service->state))
 		return false;
 
+	/*
+	 * We don't want the service files to stay around forever unless the
+	 * service file belongs to a VPN connection, or it is a new service.
+	 *
+	 * The VPN connection specific configuration files contain autoconnect
+	 * and split routing information that should be kept between connman
+	 * restarts. Otherwise autoconnect for VPNs cannot operate. The VPN
+	 * connection service file is removed when vpnd removes the connection.
+	 * It should not be removed here.
+	 */
+	if (service->type != CONNMAN_SERVICE_TYPE_VPN &&
+							!service->new_service) {
+		__connman_storage_remove_service(service->identifier);
+
+		/*
+		 * Prevent other IP family type from propagating in state
+		 * machine after one is disconnected during removal.
+		 */
+		service_set_removing(service, true);
+	}
+
 	__connman_service_disconnect(service);
 	if (service->network)
 		__connman_network_forget(service->network);
@@ -9316,6 +9346,13 @@ static int service_indicate_state(struct connman_service *service)
 		break;
 
 	case CONNMAN_SERVICE_STATE_READY:
+		/*
+		 * If the service is being removed and when the other IP type
+		 * is in ready state (most likely IPv6)
+		 */
+		if (service->removing)
+			break;
+
 		clear_error(service);
 
 		if (service->new_service &&
@@ -9438,6 +9475,13 @@ notifier:
 		__connman_notifier_disconnect(service->type);
 	}
 
+	/*
+	 * If the service is being removed and is either ready or online skip
+	 * any remaining actions.
+	 */
+	if (is_connected(new_state) && service->removing)
+		return 0;
+
 	if (is_online(new_state)) {
 		__connman_notifier_enter_online(service->type);
 		DEFAULT_CHANGED();
@@ -10181,6 +10225,104 @@ static struct connman_service *service_get(const char *identifier)
 	return service;
 }
 
+/* Deduce the security type from the service identifier */
+static enum connman_service_security security_from_ident(const char *ident)
+{
+	const char *str = NULL;
+
+	if (ident) {
+		const char *sep = strrchr(ident, '_');
+
+		if (sep) {
+			str = sep + 1;
+		}
+	}
+
+	return __connman_service_string2security(str);
+}
+
+static inline char *service_path(const char *ident)
+{
+	return g_strconcat(CONNMAN_PATH, "/service/", ident, NULL);
+}
+
+static struct connman_service *service_create_from_ident(
+						enum connman_service_type type,
+						const char *ident)
+{
+	struct connman_service *service = connman_service_create();
+
+	service->identifier = g_strdup(ident);
+	service->path = service_path(ident);
+	service->type = type;
+	service->security = security_from_ident(ident);
+	stats_init(service);
+	return service;
+}
+
+static void service_initialize_loaded(struct connman_service *service)
+{
+	/* Autoconnect is confused by the UNKNOWN state */
+	service->state = service->state_ipv4 = service->state_ipv6 =
+						CONNMAN_SERVICE_STATE_IDLE;
+
+	g_hash_table_replace(service_hash, service->identifier, service);
+	service_list = g_list_insert_sorted(service_list,
+			connman_service_ref(service), service_compare);
+
+	connman_service_create_ip4config(service, -1);
+	connman_service_create_ip6config(service, -1);
+
+	/* Register only the interface as the service is loaded before. */
+	g_dbus_register_interface(connection, service->path,
+				CONNMAN_SERVICE_INTERFACE, service_methods,
+				service_signals, NULL, service, NULL);
+}
+
+static void load_wifi_service(const char *ident)
+{
+	struct connman_service *service = service_create_from_ident(
+					CONNMAN_SERVICE_TYPE_WIFI, ident);
+
+	if (service_load(service) == 0) {
+		DBG("service %p path %s", service, service->path);
+		service_initialize_loaded(service);
+		// TODO: check if this can be dropped, also the ref() from above
+		connman_service_unref(service);
+	} else {
+		service_free(service);
+	}
+}
+
+static gboolean load_wifi_services(gpointer unused)
+{
+	char **services = connman_storage_get_services();
+
+	if (services) {
+		int i;
+
+		for (i = 0; services[i]; i++) {
+			const char *ident = services[i];
+			const enum connman_service_type type =
+				__connman_service_string2type(ident);
+
+			DBG("service %d:%s", i, services[i]);
+
+			if (type == CONNMAN_SERVICE_TYPE_WIFI &&
+					!g_hash_table_contains(service_hash,
+								ident))
+				load_wifi_service(ident);
+			else if (g_hash_table_contains(service_hash, ident))
+				DBG("is in hash table, not loaded");
+		}
+
+		g_strfreev(services);
+		SERVICE_LIST_SORT();
+	}
+
+	return G_SOURCE_REMOVE;
+}
+
 static int service_register(struct connman_service *service)
 {
 	DBG("service %p", service);
@@ -11014,6 +11156,60 @@ static struct connman_agent_driver agent_driver = {
 	.context_unref	= agent_context_unref,
 };
 
+/* This is used as a callback for user change unload services. */
+void __connman_service_unload_services(gchar **services, int len)
+{
+	struct connman_service *service;
+	int i;
+
+	DBG("services %d/%p", len, services);
+
+	if (!services)
+		return;
+
+	for (i = 0; i < len && services[i]; i++) {
+		DBG("service %d:%s", i, services[i]);
+
+		service = connman_service_lookup_from_identifier(services[i]);
+		if (!service) {
+			DBG("no service for %s", services[i]);
+			continue;
+		}
+
+		switch (connman_service_get_type(service)) {
+		case CONNMAN_SERVICE_TYPE_WIFI:
+			if (service->network)
+				__connman_service_remove_from_network(
+							service->network);
+			break;
+		case CONNMAN_SERVICE_TYPE_VPN:
+			break;
+		default:
+			DBG("skip non WiFi/VPN %p/%s", service,
+						service->identifier);
+			continue;
+		}
+
+		if (!__connman_service_remove(service))
+			connman_warn("cannot unload service %s", services[i]);
+	}
+
+	/*
+	 * Immediately inform about the service changes. If there were
+	 * services removed the services_notify->id is set.
+	 */
+	if (services_notify->id != 0) {
+		g_source_remove(services_notify->id);
+		services_notify->id = 0;
+		service_send_changed(NULL);
+	}
+}
+
+void __connman_service_load_services(void)
+{
+	load_wifi_services(NULL);
+}
+
 int __connman_service_init(void)
 {
 	int err;
-- 
2.47.3

