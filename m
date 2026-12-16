Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460821;
	b=yvh7xpxkmTuf8V4d+eGHnWBkdMNaiOB9YW8Djm2x5QiuFeS2fmK67CMpo+sV4Ik2fZmZ
	 jCAK70M1CWSq/Q2UbHPhZd0zNoZSjf3mb+pWmJbCZDgtbx3Q1y0jvhweLgkKOWNpW8TAs
	 +BqfzTsIHyxziG5YK/czP4vVp/EgoG6xPyvcLmUtYrifreZ5fJosYNq/fTyDzndUA/Ayx
	 ZkDtbz+Muv5hRCGFjCURKn6SLvFrFTNVdCOKkht713dswa2rjiJokswV7tYKI1UvR7Z9i
	 Qdfr0SJ4hL9HnNE+iLknBhetPuEkDSpYrfHiiaPOGjv3B4EF71ut3LwVGoAQZ5ReeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
	b=GiVD8NaV/bmLMCv8gjCFBmbXCJBkRWrh0xxZhhJvMCfLX4PN//Zf8qKusZrDeoGR9Zxk
	 NjDnV5CRk3x9Q++vMywkHGiHnv3LoET4Knn6XZY/fC/+TOD2drGNgLNFifu1Kq3LI+1kD
	 5Agr5V/gDIA5JJORnvjbEKDqRPi7Yh2oLvtz91LqRdgVmj3sWR0CwzGdIfJUsc+57/qLF
	 xZPbRN29x1S35sXahNinv4fwVuXdRvT01YnECQxDCKEzgeSnpwL0tMYoG8gGYIMYnNL2n
	 4st8vzBaBxXXto0ZwnEG0sqvxz4IgPRQLMp2xZwhXJB/W7Z2GfrrpyReBuoclHQ720Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIigTopD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB737606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB737606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIigTopD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so64597eec.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797460820; x=1798065620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
        b=mIigTopDNxPipi+1kiwPL967vYy/vZlnw/haMwKApBkwJGBfgb++kp/unWkFjKBcpr
         5jqmY1isdvd6/an/XvdLJuYbABC37EcZ+nLM5MWXulbD5Itm7jDxlYyfxLAGVDm9ULzb
         osgvHMVXsnss+MtNVWKSjT5TVhbbrklNA9qFLKlEx1Z0+DY5DqdOPwgSPCViPY/KSXM1
         L5ogGzawsNWyLVu0Fbm/vXx0WzTRheC6+RHZwJTN2lxr0jE0ChTvJj0URcwY7L8Fp5ei
         ePyFSeTzDL+PxzA+XruhSqFLJev41+5AQ03llKb6lSNj/w+PNGt9sNsaPGH9TRnqI3P6
         ZElA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460820; x=1798065620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EFWfWnKau5St5BJ2omLM5mV133GhAF8QGYiFiYI0MyA=;
        b=RId670bTrubAiIv5q61vTC3uRlKhybFm20KDx0oq2BlxOiQTvMzkf9dpBky0Hxa/aM
         n/3c5Yr+JJl/kuXMnz6A6OQhKeKdR0auF33L0hhtcUwdYnZvhvgMzjN58HcAugGlImQJ
         PpGOQSTk3s5/lVTGT05WwwweA3f84M79NTROdURLZCkp3SGCM+7KJfG0ZvF9j3OpnC5O
         +O0rY51FvPxGW7y/0ZaUYliuPal8FZyXpheb9wyuWom3oS7FShAxyX8QLMjBfIyTE24h
         FbHXL764mX6kJvKPLw+FEdK5YQeDiatHBZOlBo+MxuRt3TsmfnCNAPCx/3g0pFhF0YP+
         LEoA==
X-Forwarded-Encrypted: i=1; AL+hErFFAP/1WRKt7TFN6fzqaR9L+iSrmSOy9qJL+7gs8PVCW7WzNj6boiISKFxnH3vnar39IA7pbeZJ64FAA6A0WEAp8BI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2HNe0eRA9PR7RbGGLcHpD+0pCBxEUwVhIyojp9+Gcm6g4CVvW
	MKGNdDf49Ev6QndheP6EZufz89txOX7W9JwihvKA8dFsUyVUEhLBVKnX19iE0Q==
X-Gm-Gg: AZFdTZfuX/RBaZk4i5V0hKCBELWpy14uuGX+cobSO6/2wN5esT3p1fGf4zg2NrgNBGl
	IyFfWbdYOcVA/c7cxdSMNl1KAf5CFSqg88SSUDu9lJcZ/hFs9/xGbgpYxRfZ6+iMy7h6gprafVp
	IfS0rI7nnpUKQQXC8uT/cLu+iPiNLAFWZKH3C2r6Jr2Du7qSm+cSTJh4pfyKtoUjMZjiTcQgfVT
	xcVPxN4AJ9k2uS+E0MhQqy0JDfuob0uDPylFtajTuGpuk0Ya61xmW2uoSFX2IPjXB88JJtYGNqm
	Q+BCFclJiohZ2jYvtWQHIXeh6OPlw23sOjCZSg4TiI77tOg1dSX3G63VhaM2G3Mli0BKMorRKLe
	2Cw4V64RivBa6loF9l7My4uBQFmBQdW1Bai55mFKnwNvLwPPcR7CCAj3L8z3JhN0soIWQfJ6jKA
	fPYHJG1BwJzFKemL/2emdANkNiul1yC6eYwBmxFnpkxngpqxC+1wlT8UpLil4giFeNtyL1wvUBC
	OiOLo+26MLw8sshwbazJJPOOSAwHAOwMQjAF7LCuPLFGpL7QcaaJHZmHECidDICKhaJYuxTda6E
	TlLSSbjhuvtsUQXts7C0uEJGs8nOkA==
X-Received: by 2002:a05:7300:2d04:b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-38a577f775emr4427872eec.30.1797460819648;
        Wed, 16 Dec 2026 14:40:19 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm14908441eec.7.2026.12.16.14.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:40:18 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: kaloz@kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org (open list:TRACING)
Subject: [PATCH v3] tracing: Batch evaluation maps by trace system
Date: Wed, 16 Dec 2026 14:40:14 -0800
Message-ID: <20261216224015.137562-1-f.fainelli@gmail.com>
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
Changes in v3:

- Added comment to explain the shortcut when then first character in a
  string don't match (Steven)
- Removed the anonymous block (Steven)

Changes in v2:
- Keep the original cursor when eval_replace() fails and skip the
  offending token instead of abandoning the rest of the batch. This
  lets later tokens in the same print format be replaced. Thanks to
  Sashiko for pointing this out.

 kernel/trace/trace_events.c | 93 ++++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a1..d8c8b3fc2a2a 100644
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
@@ -3531,12 +3531,26 @@ static void update_event_printk(struct trace_event_call *call,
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
+				/*
+				 * Skip strlen() and strncmp() if the first
+				 * characters differ.
+				 */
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
@@ -3544,8 +3558,10 @@ static void update_event_printk(struct trace_event_call *call,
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
@@ -3640,33 +3656,12 @@ static char *sanitize_field_type(const char *type)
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
@@ -3676,19 +3671,24 @@ static void update_event_fields(struct trace_event_call *call,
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
@@ -3704,6 +3704,7 @@ static void update_event_fields(struct trace_event_call *call,
 			}
 		}
 
+sanitized:
 		if (str == field->type)
 			continue;
 		/*
@@ -3757,19 +3758,25 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		 */
 		for (i = last_i; i < len; i++) {
 			if (call->class->system == map[i]->system) {
+				int start = i;
+
 				/* Save the first system if need be */
 				if (first) {
 					last_i = i;
 					first = false;
 				}
-				update_event_printk(call, map[i]);
-				update_event_fields(call, map[i]);
+
+				/* Keep disjoint runs in their original order. */
+				while (i + 1 < len && map[i + 1]->system == last_system)
+					i++;
+				update_event_printk(call, map + start, i - start + 1);
+				update_event_fields(call, map + start, i - start + 1);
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

