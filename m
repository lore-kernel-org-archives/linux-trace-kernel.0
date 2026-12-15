Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294474;
	b=g7lX5YmT1kcHxW6s70oDOuz/30CbksdCAmmsC2cWN7dDZEvZpyzWDZSo4sAn37HZQl/l
	 BJ7ep4DQJ1X00qFM+KsO6ZIvYb/5+zi3UpKwcuJR9ZezlGTmyCzQpTqM+Op8aFEGDwrbw
	 BWAZkhZXbi9Cgs7InZkCG7lX2eJuNYu2KXCKZai4bMq7eL4030mpRCc+pSGmgHxgGprbN
	 C3AjnmJQ69hCaqkEg8mMqsxn+AEwqsddhnzmEx0nGjdfYv8+yRjtMlk7OdeC83aNJZgk1
	 nnqz4H1Pof773ujccODHXXO2O1UqAAKUzY0hCw8osyhRhooqyT5Ktbgpf9NQBbtHSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
	b=QQPkyRmIsBg/1NouX9Kj85fBdFT0C87Tuv1UUPlbtYHkx6urV9LDFwCgXGe4M95M31nJ
	 V4o6/Cpoh6JoDUAhIm2ZNgxj1Iu2WsVp6nt8u5xB1Nq3i2EKQ+P6T4qxuwE18qj/PTVUp
	 rWol9K5vu1LrWM79PbYidMOXprgpwuDOlZHXdJ76qYdFQXacrZFYdrA3OnN2t3OOPFUqY
	 JkEbTkb6dfdniRVfzwPE1Tknh4/hKPBl+mK4qARAVpEvBksN27FolofokLbqwMlWNzJIX
	 JHvHG57Tz+x56nmXHyq6mch+Hhu/rYSu+5mj6H+Hx9kKj/S/V6KyxfPBWasB/zSbXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkZZF8Gd;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CF8606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UkZZF8Gd
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so307483c88.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294473; x=1797899273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
        b=UkZZF8Gd7BVaq3Z8ayhwxmk1knDCv+LWCOoDFgs4JfzKxo5w0HZ35YJrCdxiYDvNBe
         4miJS1b7+KXSNmorGd0VfQE3Qu/6izTG7iGdQyiB6IdcFSLz5BwJ6/+TF0KSGkt0abYn
         uU0jU7Pc5oaigBwtMDmNrsS53YYES2hCxlFrJ56u4mVcvDSerorOXYw51qMnCXXqFF/t
         MMzX0Mlw7Md/WzlxQzNYEU+bquRLJbVG07WucIEoHFoCwRx4BccZRtLL1QEhSam2xLq4
         oy7NZhG/eotNsnD9uSTx5TJnrqPf5fLIVOuWgLKEnl02VJeqPEXhAwtdCFcz7kYatL7E
         sIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294473; x=1797899273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZqQSA1vaVLItDSVWG0sFTuMWp+ym51l4lGQ33zXLLUw=;
        b=0ojwtbfrAc4fBZv/UgWAImSVW93AEf1TgeK1pqDcKo7WYaZ1L1UQyf2nelsIdyqtot
         mFII+dU1B1Yqf/I7rbsixsL3IMnEWyE6wBbTN1YAda5KKsH1a8ieE2eZUeQ7eGqaA+WY
         bDddCPFyWZrCPhoTewHJixN1aXXaVXDgarYhrFkvlotDb61ffo5A0qgRtDfmcqnM4gRv
         EhyKb2KFVwFNfJvMfGt8C41v929ZiuabQ/mz+RL4JwaXO2Cur+uHx7Lm2Vrnz7YmjpRZ
         Q61MelHVJd0hweKE9GpTymVxB4sa8sgD7506/GkqIDLOLx6IoLVaE0EJQQka/FrjByP3
         DTlA==
X-Forwarded-Encrypted: i=1; AL+hErHpWH0c3E0BT0oX90SfYEWsT858Txyfq32uQAoAOIjBmnd1YRNI7u2/YBI01GW2BoQqKpmlDZmT5E0iQDgMUHchZDM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aYDQKR6u7U88u2lV1WqrM8CUEFDGxVri86oooRLkg96pljBIK
	pP1omj8KJ03QeC+jMJzzqvSOnQZgWrMx1bWIOItyK/VwAFEucn8elmogE73w5A==
X-Gm-Gg: AZFdTZfYPKqzRXmQUyqciUScl53rO7++DOsSxfLt2TQzVVnmCdcKYiWOc1bKv8dahMw
	uKhapnfE3BrQbAJiKblPIuR52TSJZtM/1ES8WeR48kwW4FuBWDWEMd+rVUDbAraI0s1BlYPX9Qx
	bMbInsMBqKxHPqgY8ROlcRnBLHUF4JVXCmIkqxDrWskCWczS/xbNxG1tP9M0/+rU9P7YNY6mitv
	vOd9edrNKrzFwZN0OGwC4EVdhUbNdTcRJZijo2UBE5r6IT1myzxvX0Rt/L4f7O/WXGIgQf1fyjG
	EYfZiEnsTnQ0MAl/6L5w9w7JAu91mDQXJ5Xbwh/ew1jjEq0TeJwHZ1pU28a+l7AQUOTL/3LbhcH
	wT1uRksoLnppJRcyH1AGuPXhV2FtrF4Jz8zEsx0PhvxTJf3XGao6alWeDNpdHFf/wd85kTR57BZ
	zRIF/1+VUSRckNldLxTMFbfUhYlfGD+linsFBNlyUKr5m7pH0FJxg9Auj7mcJEtVy1lmvw90IBH
	HkeRx2oJJf2DHZpkiVZJR+ywAVIsDZSndCZSalZCKZcN0BhcKQEAkkmN7nGc+miADXq2DbNNygc
	0xUDwlCw
X-Received: by 2002:a05:701b:4286:20b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1b625340fcbmr6177498c88.22.1797294472827;
        Mon, 14 Dec 2026 16:27:52 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm403705c88.4.2026.12.14.16.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:27:52 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: [PATCH v2] tracing: Batch evaluation maps by trace system
Date: Mon, 14 Dec 2026 16:27:47 -0800
Message-ID: <20261215002747.4194147-1-f.fainelli@gmail.com>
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
Changes in v2:
- Keep the original cursor when eval_replace() fails and skip the
  offending token instead of abandoning the rest of the batch. This
  lets later tokens in the same print format be replaced. Thanks to
  Sashiko for pointing this out.

 kernel/trace/trace_events.c | 90 +++++++++++++++++++------------------
 1 file changed, 47 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..d7b865590417 100644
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
@@ -3531,12 +3531,22 @@ static void update_event_printk(struct trace_event_call *call,
 			continue;
 		}
 		if (isalpha(*ptr) || *ptr == '_') {
-			if (strncmp(map->eval_string, ptr, len) == 0 &&
-			    !isalnum(ptr[len]) && ptr[len] != '_') {
-				ptr = eval_replace(ptr, map, len);
-				/* enum/sizeof string smaller than value */
-				if (WARN_ON_ONCE(!ptr))
-					return;
+			for (i = 0; i < nr; i++) {
+				struct trace_eval_map *map = maps[i];
+				char *next;
+				int len;
+
+				if (*map->eval_string != *ptr)
+					continue;
+				len = strlen(map->eval_string);
+				if (strncmp(map->eval_string, ptr, len) ||
+				    isalnum(ptr[len]) || ptr[len] == '_')
+					continue;
+				next = eval_replace(ptr, map, len);
+				/* Skip only the token that is too short. */
+				if (WARN_ON_ONCE(!next))
+					goto skip_more;
+				ptr = next;
 				/*
 				 * No need to decrement here, as eval_replace()
 				 * returns the pointer to the character passed
@@ -3544,8 +3554,10 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3640,33 +3652,12 @@ static char *sanitize_field_type(const char *type)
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
@@ -3676,19 +3667,24 @@ static void update_event_fields(struct trace_event_call *call,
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
@@ -3704,6 +3700,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3762,14 +3759,21 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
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

