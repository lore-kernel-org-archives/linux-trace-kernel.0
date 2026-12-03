Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324435;
	b=hkPEyjjGDZ6wFsv/M4bnRVraj5QBJPRcGGrjTMP1EBhNqtJgrAAufKjyTQQVsGDlAhf1
	 HU2vEyOJn7FA6U5YC1OK8VbJ3trF0x+mG5PeFYo29olsBHGjlTARAg6ZCqVfHVHQyRIKI
	 3qyld7bCpMQRiBz1gCYte2/8+06FseTcWmMGV6q24CIhhY9NfaSQMH04NxP0IvH7WniG8
	 05kJWLCnIHyZMe7TBPHsqZep6hBHTKPmkShS8lwgTy+f8nSbwAh/Wq1Fh/K/8zZ619pPe
	 +maha3R0N/sEQHfSoWEsda6TPXw4TpREyCBLiEDRL5CrxR8G7bsis4FNfdtPju89+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
	b=T3N0lcD9wnQp0cpgV3tg/S09O7stn85YJ8Y9qo2p3F1ny5SNEx1psCqr9PG7zPI6ceP+
	 +wDhAGrQrQWzPKAU0cECznSkW7u7yySN1BHi66ReeXTxH0V1RINZCrjSyvdaak5A+UqHl
	 HH7kqwATt1oRZi3fRjZMHK/mrTF8mu0fKo0KF6H6smUulauiE5a+2ka2pdjkzVkVVz40E
	 wk4tsBA2XAqv18S+NYh0tWCM3/ZoGMevofmXJBL8A2dxINZRODXvoCO2o8FSveyd9X7Bq
	 cfubMce/2bU77V1xBGOYlevNQGHvoA3QwFj4Z/MD1yAyQubQ6/r7HKPsIhLtPWYEACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oH0aVcUR;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0031060A5BE3
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0031060A5BE3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oH0aVcUR
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49d70f45b22so126009f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324433; x=1796929233; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
        b=oH0aVcURqUrMIgir6b6UfKqsFwzDR1c0dQI4e3y9pS1wC3fOFE9ue3K09LMYdCb6Iz
         6P0j4J2emnvH8Gs+oqj9Keb+AdA4w+PDIYZiOTwil7Ybg+MntBIAZ75NvCxr+M2kOlku
         2ko0XPhARSMuaOJCthRtRkwvYpZKR5oOpOSpupIDQn5Nr3aD7CjRudlCh0C0hW0NY6u+
         VRCYwit5DAL33IafmAfmZ+ohms6OqYSpWYZjrcVj66rrvU5aguqw9+bz9eufYCAZpqP4
         Qs0zqDcGeQ5eTTa8DTDn8Hmgseiphv83EmNJmIAyPkHJHyxs1NTqqB08IveN9HDpAbro
         8OLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324433; x=1796929233;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BW2HY2wvKkggvyHiWJIS42shvsk3JH1/xmN+7+EXFxs=;
        b=agOqo417JCZcSeUeXPX3rDoQypBD9OmLiADQVvPRqoaEVWckx5q2mYnQ8vStaQIH+L
         TUsoLqx8ceKKlSU1JAqQbogXfOa6BC9oFzie7+EupPVcsK/whva4x0hcje3YrTpnR9zz
         cs8FjNLGIdHHjCCwOYd+zlG6w6V1veb0ijJE0JgjX7jUZQemXm4EmDMkkrES9K3zAcw5
         AyPaxwRzFJ/Ric6YFHm3LCCg6l0rIj6rTOMBoV3JXREJ1nRLUPCW2Zb5nIFMjN/nola1
         JhDmUgFsPQmshthmwAcsS1tVTtQriBGTdau4tdiulk0KOGPEDLKTyB5AQYC5+byfbpI/
         iWvA==
X-Forwarded-Encrypted: i=1; AL+hErEmrfDCwZWZqZsTwKaDT7TtK3NEEHuwYtFMLcBt82g8xy6tIv14x4CttQ3knU7Gc1W2alCak1ZVg794MyLPT1/4Gck=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hwC5nGRY8hL5kqRQbXWIo22fN3ekjKutMWpmfeOrWI8pSaKoT
	L9vMthd9tjWDz2Xy2RqonEKkiXHLJ8SNjrhV/bES+59D2IoJ9CeU+2f38lyxTTtpmILxtnN88Qb
	SfGEpZFGXgolUy9hEFYACdA==
X-Received: from wmpe33.prod.google.com ([2002:a05:600c:4ba1:b0:4b6:b851:c655])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:a:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bbaa4fc151mr483968275e9.1.1796324433212;
 Thu, 03 Dec 2026 11:00:33 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:05 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-18-vdonnefort@google.com>
Subject: [PATCH v10 17/19] tracing/remotes: Add trace_remote cmdline options
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Following the same format as trace_instance, add a cmdline to configure
a trace remote on registration:

  trace_remote=<remote>^<opt1>^<opt2>,<evt1>,<evt2>

Enabling events automatically turns on tracing.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 145 ++++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index 7a79e43dcd46..70415ecf45b7 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -14,6 +14,8 @@
 #include <linux/trace_seq.h>
 #include <linux/types.h>
 
+#include <asm/setup.h>
+
 #include "trace.h"
 
 #define TRACEFS_DIR		"remotes"
@@ -1177,6 +1179,136 @@ static int poll_ms_show(struct seq_file *s, void *unused)
 }
 DEFINE_TRACE_REMOTE_ATTRIBUTE(poll_ms);
 
+static char trace_remote_cmdline[COMMAND_LINE_SIZE];
+
+static int __init set_trace_remote_cmdline(char *str)
+{
+	trace_append_boot_param(trace_remote_cmdline, str, '\t', COMMAND_LINE_SIZE);
+	return 1;
+}
+__setup("trace_remote=", set_trace_remote_cmdline);
+
+static bool trace_remote_apply_cmdline_opts(struct trace_remote *remote, char *cmdline)
+{
+	bool dmesg_on = false;
+	char *opt;
+
+	while ((opt = strsep(&cmdline, "^"))) {
+		if (!*opt)
+			continue;
+
+		if (!strcmp(opt, "dump_on_panic")) {
+			WRITE_ONCE(remote->panic_on, true);
+		} else if (!strcmp(opt, "dmesg")) {
+			dmesg_on = true;
+		} else if (!strncmp(opt, "buf_size=", 9)) {
+			unsigned long long size;
+			char *end;
+
+			size = memparse(opt + 9, &end);
+			if (!*end && size && size < ULONG_MAX)
+				WRITE_ONCE(remote->trace_buffer_size, size);
+			else
+				pr_warn("Invalid trace remote buffer size '%s'\n", opt);
+		} else if (!strncmp(opt, "poll=", 5)) {
+			unsigned int poll_ms;
+
+			if (!kstrtouint(opt + 5, 10, &poll_ms) && poll_ms)
+				WRITE_ONCE(remote->poll_ms, poll_ms);
+			else
+				pr_warn("Invalid trace remote poll '%s'\n", opt);
+		} else {
+			pr_warn("Unknown trace remote option '%s'\n", opt);
+		}
+	}
+
+	return dmesg_on;
+}
+
+static struct remote_event *
+trace_remote_find_event_by_name(struct trace_remote *remote, const char *name);
+
+static int
+trace_remote_enable_event(struct trace_remote *remote, struct remote_event *evt, bool enable);
+
+static bool trace_remote_apply_cmdline_events(struct trace_remote *remote, char *cmdline)
+{
+	bool tracing_on = false;
+	char *token;
+
+	while ((token = strsep(&cmdline, ","))) {
+		struct remote_event *evt;
+		int ret;
+
+		if (!*token)
+			continue;
+
+		evt = trace_remote_find_event_by_name(remote, token);
+		if (!evt) {
+			pr_warn("trace remote event '%s' not found\n", token);
+			continue;
+		}
+
+		ret = trace_remote_enable_event(remote, evt, true);
+		if (ret)
+			pr_warn("Failed to enable trace remote event '%s' (%d)\n", token, ret);
+		else
+			tracing_on = true;
+	}
+
+	return tracing_on;
+}
+
+static void trace_remote_apply_cmdline(const char *name, struct trace_remote *remote)
+{
+	char *cmdline, *curr, *next;
+	char *events_cmdline = NULL;
+	char *opts_cmdline = NULL;
+	bool tracing_on = false;
+	bool dmesg_on = false;
+	int ret;
+
+	if (!trace_remote_cmdline[0])
+		return;
+
+	cmdline = kstrdup(trace_remote_cmdline, GFP_KERNEL);
+	if (!cmdline)
+		return;
+
+	guard(mutex)(&remote->lock);
+
+	next = cmdline;
+	while ((curr = strsep(&next, "\t"))) {
+		char *token = strsep(&curr, ",");
+		char *rname = strsep(&token, "^");
+
+		if (strcmp(rname, name))
+			continue;
+
+		opts_cmdline = token;
+		events_cmdline = curr;
+
+		if (opts_cmdline)
+			dmesg_on |= trace_remote_apply_cmdline_opts(remote, opts_cmdline);
+		if (events_cmdline)
+			tracing_on |= trace_remote_apply_cmdline_events(remote, events_cmdline);
+	}
+
+	if (dmesg_on) {
+		ret = trace_remote_enable_dmesg(remote, true);
+		if (ret)
+			pr_warn("Failed to enable trace remote dmesg (%d)\n", ret);
+	}
+
+	if (tracing_on) {
+		ret = trace_remote_enable_tracing(remote);
+		if (ret)
+			pr_warn("Failed to enable trace remote tracing (%d)\n", ret);
+	}
+
+	kfree(cmdline);
+}
+
 static int trace_remote_init_tracefs(const char *name, struct trace_remote *remote)
 {
 	struct dentry *remote_d, *percpu_d, *d;
@@ -1353,6 +1485,7 @@ int trace_remote_register(const char *name, struct trace_remote_callbacks *cbs,
 	}
 
 	list_add(&remote->node, &trace_remotes);
+	trace_remote_apply_cmdline(name, remote);
 	retain_and_null_ptr(remote);
 
 	return 0;
@@ -1840,3 +1973,15 @@ static struct remote_event *trace_remote_find_event(struct trace_remote *remote,
 	return bsearch((const void *)(unsigned long)id, remote->events, remote->nr_events,
 		       sizeof(*remote->events), __cmp_events);
 }
+
+static struct remote_event *
+trace_remote_find_event_by_name(struct trace_remote *remote, const char *name)
+{
+	int i;
+
+	for (i = 0; i < remote->nr_events; i++) {
+		if (!strcmp(remote->events[i].name, name))
+			return &remote->events[i];
+	}
+	return NULL;
+}
-- 
2.56.1.915.g69d5ec7298-goog

