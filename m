Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269906;
	b=eT+es+z8t8KPl1PGdLQCXnfH+Ml4HCMU4KE7E/ap4buEOeykRCnZ/PXW3PXY5/U/Bnzl
	 dqbUkx+kpdqYiLL+AnNt0R3Hgi2RxwGjkox+fJBKbbHseqAkZZ6ejoJ7vR5sy8WF2YXnm
	 MQL39dnTPjVS92tOFD4U6/U3D8DJ/TRh2xhA/mcVnaP+1AudPccsHmOI4TuOrR7k+FGoL
	 2AKsGoDEyvhZyGp4osDd8n5ZvpZ9BW5bKJxAGNh/IPg4pNjuubp2sIR5zkitrYLkf7TcM
	 WQu6otRN9ixJvw5fgGCFt3+vij3aHYI8p6EX6qPtFUnKL8VJNM8nRFBORKh/5jWc+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/kWp49Pa+lzUUDN+aqfK5O0jJGXRbz9hNdDMpUCHazY=;
	b=Ly6B46JNpI+ccaIxsYxsUfi9mtp74gJsNAUg7FlE6vgO1CGearizx5cLhtTTHELT1HEy
	 0qS+OMiRsoyuYb2FhbVfYMzeuosyJu1ABYnz5uRKBMem9vI9gtdsGk47PFfjlK8jfJFUx
	 QeeRLDr/ovFO0UHhnWySk+I8BNRDAJiLXzR5eaFUXwrBGqb1UCCEwS5Gap64JXpFwEe4b
	 CU1us2wGrWa1K3JTXiRPWZOjbeoA3T3xgbr/vBZrshkzw84up8Bcr2HgNCVgIJUdorT1L
	 yocEP/6z3K2FuyWpBfOy4wyzKL0gYRVivW8AzAM8ZEyyyq8fMGQZqfq6wM7DifS6hig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV7wXZPL;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED90606A32E
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED90606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV7wXZPL
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so5083675c88.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269905; x=1797874705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/kWp49Pa+lzUUDN+aqfK5O0jJGXRbz9hNdDMpUCHazY=;
        b=yV7wXZPLfO43eONKakzmtI4BWeaSKTnbCcnmxnZif0xk3obJruO/NrVlI0phVfd4lY
         y9N49XJ51O7Q5dgnoh5wRL+b9V37tqCp3FVVv+ttMXcsHFL34ppUYLpM0nMgISpt+owo
         jtN2t6VrVibWX/m6cMpiFc+2P6PtlvjRUatf1KQT7odLc/yMp/57+fxS39kOBE7dr/Vn
         9xxI7nykCP8T4B7N21qcIJqe/kYfhqniS5ehNClrM+F3uUYu12kw2j0TM5rLx+8fCsKX
         VfpA3VHlqLA+2myGw5Kc21zmEcSiseOaQHUBmNgfS6PZS18cIOAZ1+jRx/KUSeNWpgAt
         gnEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269905; x=1797874705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/kWp49Pa+lzUUDN+aqfK5O0jJGXRbz9hNdDMpUCHazY=;
        b=WROS+vGTrm2pILI0SGiiB4g4pzn/Vg3Xb/u0sJPBtldmMWK0Is/jd4tVWNihCLHmmM
         7ro/C/cxxUDLKVWHBTP1xeWk1gqHmFCE+E20NZNh95SPREUxo1Tm287HWa2wlvDffiCk
         Moi1CBhk6UyibZi91f8XpEovoP23J2q10DpH5OuQZu5wBT1XOg1fcq14wKfBDnkuUhQp
         /LhRp45zCqgVSLv5n5gsacAq6lRsJKm26v5AA37BcMxPogKlJ9SZbQCJxCsPgKmNQZRE
         g770j5+SzZVul7TJlCGNpaoEGc8ri4XU6rrqHfud9LhxP+iz5e0i6hQoCPwdzkeNmvhN
         x/YA==
X-Forwarded-Encrypted: i=1; AL+hErE2te2lXoMS7aqrnYy2e3h8y2QL4Su/fUxFGYkZtbE1S4FHDE8XPl2m7MZSlv8yJPOx4kywc/+dreDJzOqREEMw4WM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AOWVHkIDgT//uxJlv4sWMLYEsl1s2V9MKLmfLfnP/TeWuuZIK
	uyMDzWpUxn948pCtI3TKMtYZPbpMsfSRpix5HvVcsM1hl8R6fqRV1fXw
X-Gm-Gg: AZFdTZfh/xwcaeVThQot1T+UzceZcK4XCYImM1ygngEJlztVrvmg26KIGx5UNgd4lx6
	a464kwALzNWt09asLSttiIdh5XMsyXejJoBv2SAXuyYM/YrAsPwR0KbSL7GPIhAW8YfWlQSDVeC
	oOkM4IIHes0gDnvRSEUPu8NFd+KWJcdgkN7IE+Dwa6XqRdShvkznI7ezu4TeTU3eG+S0ycco4td
	aOxnwUoVvvHu8CAooA7aUB1tOSz+F/zNyirST1sE+Itc965uXfQOtWjvjyrXMqofLGxNkDNTZYc
	k6CngXKNdzp5EBMujlVYZ2IjhmyVP5GrI3zpxW3vmLrSiihg+ZPQ1perv3oZslJPz0LQ3JZNsEh
	MQqytL73QstuVojm83vcmpxrAlzScm+at0I+MgMg6kGC9XfVleDWGQlm3ya3K+Ht9jvNrmLI8/m
	ooKAoQNlCNbCRb/4qd4F09Dt/71JXtL5UOFC+zHccoTnJeQgfli2lfVn5whSk8nRFrlXDyhLYz3
	gaSEk6sI0QNf1tqT4iPFhxneOCa0EGuWmCmui5mq001XjGzrSZY3Q45Ndt7/huZAJLSSiPNC7Px
	q1pJQnZtzg==
X-Received: by 2002:a05:7022:b198:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1b77abc7911mr1192992c88.12.1797269904927;
        Mon, 14 Dec 2026 09:38:24 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm25888141c88.2.2026.12.14.09.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:38:23 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: [PATCH] tracing: Batch evaluation maps by trace system
Date: Mon, 14 Dec 2026 09:38:17 -0800
Message-ID: <20261214173817.4179345-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

trace_event_update_all() scans an event's print format and sanitizes
its fields for every matching evaluation map. On a Cobalt Qube2 with
1,074 events and 899 maps, this processes nearly 24 MB of format strings
for 2,194 substitutions. Only one field needs a substitution.

Pass each contiguous run of maps for the same system to both helpers.
Parse the print format once per run and check candidate identifiers
against the maps in order. Sanitize each field once per run and search
the maps only for symbolic array dimensions. Keep sanitizing fields
for events without a matching map.

With event tracing enabled, measure trace_event_update_all() with
ktime_get_ns() and report the median of three boots per build,
except for the Qube2 measurement marked below.

CPU                                    Before     After  Reduction
BCM4708 2x Cortex-A9 (SR400AC)      110.61 ms  30.00 ms      72.9%
A20 2x Cortex-A7 (Lamobo R1)       1696.09 ms 225.47 ms      86.7%
BCM1250 2x SB1 (Sentosa, 32-bit)    126.37 ms  48.97 ms      61.3%
BCM1250 2x SB1 (Sentosa, 64-bit)    125.36 ms  40.00 ms      68.1%
JZ4780 XBurst (CI20, UP)           1097.47 ms 210.00 ms      80.9%
Alchemy Au1500 (MTX-1)             1006.61 ms 414.29 ms      58.8%
88F6282 Feroceon (EA4500)           286.47 ms  97.32 ms      66.0%
4x Cortex-A72 (Pi 4B, 32-bit)       419.45 ms  86.53 ms      79.4%
4x Cortex-A72 (Pi 4B, 64-bit)       331.94 ms  61.30 ms      81.5%
RM52xx 250 MHz (Qube2, 64-bit) *      1808 ms    452 ms      75.0%

* On Qube2, time trace_eval_init() with an explicit worker flush
  in one boot per build. With normal scheduling, /init started at
  7.27 s instead of 8.73 s. All 1074 event formats matched.

Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 kernel/trace/trace_events.c | 80 +++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 39 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..9fa36ea1a4b0 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3496,11 +3496,11 @@ static char *eval_replace(char *ptr, struct trace_eval_map *map, int len)
 }
 
 static void update_event_printk(struct trace_event_call *call,
-				struct trace_eval_map *map)
+				struct trace_eval_map **maps, int nr)
 {
 	char *ptr;
 	int quote = 0;
-	int len = strlen(map->eval_string);
+	int i;
 
 	for (ptr = call->print_fmt; *ptr; ptr++) {
 		if (*ptr == '\\') {
@@ -3531,8 +3531,16 @@ static void update_event_printk(struct trace_event_call *call,
 			continue;
 		}
 		if (isalpha(*ptr) || *ptr == '_') {
-			if (strncmp(map->eval_string, ptr, len) == 0 &&
-			    !isalnum(ptr[len]) && ptr[len] != '_') {
+			for (i = 0; i < nr; i++) {
+				struct trace_eval_map *map = maps[i];
+				int len;
+
+				if (*map->eval_string != *ptr)
+					continue;
+				len = strlen(map->eval_string);
+				if (strncmp(map->eval_string, ptr, len) ||
+				    isalnum(ptr[len]) || ptr[len] == '_')
+					continue;
 				ptr = eval_replace(ptr, map, len);
 				/* enum/sizeof string smaller than value */
 				if (WARN_ON_ONCE(!ptr))
@@ -3544,8 +3552,10 @@ static void update_event_printk(struct trace_event_call *call,
 				 * back to back without something in between.
 				 * We can skip that something in between.
 				 */
-				continue;
+				break;
 			}
+			if (i < nr)
+				continue;
 		skip_more:
 			do {
 				ptr++;
@@ -3640,33 +3650,12 @@ static char *sanitize_field_type(const char *type)
 	return ret;
 }
 
-static char *find_replacable_eval(const char *type, const char *eval_string,
-				  int len)
-{
-	char *ptr;
-
-	if (!eval_string)
-		return NULL;
-
-	ptr = strchr(type, '[');
-	if (!ptr)
-		return NULL;
-	ptr++;
-
-	if (!isalpha(*ptr) && *ptr != '_')
-		return NULL;
-
-	if (strncmp(eval_string, ptr, len) != 0)
-		return NULL;
-
-	return ptr;
-}
-
 static void update_event_fields(struct trace_event_call *call,
-				struct trace_eval_map *map)
+				struct trace_eval_map **maps, int nr)
 {
 	struct ftrace_event_field *field;
-	const char *eval_string = NULL;
+	struct trace_eval_map *map;
+	int i;
 	struct list_head *head;
 	int len = 0;
 	char *ptr;
@@ -3676,19 +3665,24 @@ static void update_event_fields(struct trace_event_call *call,
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return;
 
-	if (map) {
-		eval_string = map->eval_string;
-		len = strlen(map->eval_string);
-	}
-
 	head = trace_get_fields(call);
 	list_for_each_entry(field, head, link) {
 		str = sanitize_field_type(field->type);
 		if (!str)
 			return;
 
-		ptr = find_replacable_eval(str, eval_string, len);
-		if (ptr) {
+		ptr = strchr(str, '[');
+		if (ptr && (isalpha(ptr[1]) || ptr[1] == '_')) {
+			ptr++;
+			for (i = 0; i < nr; i++) {
+				map = maps[i];
+				len = strlen(map->eval_string);
+				if (!strncmp(map->eval_string, ptr, len))
+					break;
+			}
+			if (i == nr)
+				goto sanitized;
+
 			if (str == field->type) {
 				str = kstrdup(field->type, GFP_KERNEL);
 				if (WARN_ON_ONCE(!str))
@@ -3704,6 +3698,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3762,14 +3757,21 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 					last_i = i;
 					first = false;
 				}
-				update_event_printk(call, map[i]);
-				update_event_fields(call, map[i]);
+				/* Keep disjoint runs in their original order. */
+				{
+					int start = i;
+
+					while (i + 1 < len && map[i + 1]->system == last_system)
+						i++;
+					update_event_printk(call, map + start, i - start + 1);
+					update_event_fields(call, map + start, i - start + 1);
+				}
 				updated = true;
 			}
 		}
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
-			update_event_fields(call, NULL);
+			update_event_fields(call, NULL, 0);
 		cond_resched();
 	}
 	up_write(&trace_event_sem);
-- 
2.53.0

