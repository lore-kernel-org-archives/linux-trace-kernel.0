Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067582;
	b=BwiCFRiW07OlhsWNEiSQSYJU6B5wNIS2LZQ3XYTNLJzmwOXt2DPiHUjH1iXJay31eG1C
	 LnoGJbcLGuuFagjfKq57wfFs98WLAU23EdiBdBrZdMY913RxwRl9tIRIdxjYJ8AuYQeoc
	 MCDLA/bZ/G6bctGjSNtyMklK4iB+P5p6XHTcDrqoVOv6S5oXfzzs1Ix4To6MmJ+Lv+3k7
	 xXVOxKQcnawYF2i+WkTEctp8U3bzQieHNYtYqpJrIJmIrxslPSBdMvGv2xr3CMnz52ch1
	 JfeZLPDKaMwCAPaisnvya0O2pWF/J9c8IicYVZ0OC4FnUDQTDJ4qNVaguOrfJD6Zn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067582;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YDe+3ECreWu6dALn51G64oIvYsOJNwnkH7gMQpQKg5U=;
	b=I9zKvORdNlFsCpvqZNS9Zeqf8evuHQVzMzoTkw1kuhAx1eaP3b+8puOCCkVco8//NNX9
	 wUy5AEPRRc0SFb44Iyi6XBgQf0X6O9A1RC1n2jB7tUVdJKhyqlk1hyX3ajU6BxXdMEYk7
	 ZPAta1cqgDZyfL2Ye9ek0RVoHgCwPu8xoWqFVh5vkOKcihM61d5QNhwSh3avqNWMtP9D+
	 vsejJ6bXoOCHPzuYhlB4VSrApoN7KCAIBNR+Iopv7I35ixiM8TDL66TZJPUyAdlnPQYty
	 KkLHINRtEWc9MCU3V3IxaXVLwmdRwjyFgmqdG68q5efg//TlfLj6o4VWBf7TmnpBlIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xeoe5qj4;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nfR2B74U;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BBF606A32D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78BBF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=xeoe5qj4;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=nfR2B74U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067573;
	bh=gF9sv7uquWqF98F1Ay/hNUEftf/YMB4/W9yeNF8ZwPk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=xeoe5qj4FqSWD3rNDqZ7k7vHBN0JT5lHp/DbdKZ2Gb9V4xFN0BAbOmDuccg1riHW6
	 xMfi2GQh5uaVT4eBZoYL19ESMyi3xiNXvTjq/LHoM/MofUq53KYA8xCBlAxV1ObFfZ
	 7jInLdZ9SbS4yDhc+pIDhFe+9inxMDWaDkGAZCKuY4BoerAfa5egzJMQ5f3NqrB8HO
	 C70yDhg7h2GcwxckLjMgBKKPkNxx7bIhkvx6bydW6RAup5lqoNN8euUqXm6eY2MTq1
	 ONxgDxQKabVUHGSwOaN5pTSlXAVB5uT7ch4k/WjCijT5GQgf8vgOcT5NMQILYzxV/+
	 HOaZ5nyjEyeEQ==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id 55MZ1I8WT2OR-OU-3L+-vA
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067573; bh=gF9sv7uquWqF98F1Ay/hNUEftf/YMB4/W9yeNF8ZwPk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nfR2B74U+LRK9kFeWW6rdBmeivMUM+7ktgTcFapkbNF7B9Dxxl4mgt6kfZ3Adk5Gn
	 QD/ZQpFsLovVmHZjNJjmHQGNueocq8NrLHt9BZjqbZIrnMLKrA/rPMrKnuZ3SVDPex
	 kkubXS5EQBOKx1exVh/PODhzrd2jeSTcOAe1WHvV/Ys7DoZF/5uut+02jsOJoNwu4Y
	 0HNweMyqcFTaizi4U2ycrrlIpUiMMlZRotH3Zk9bgknyJ4fWytYImx/6Zhbp2+X4QR
	 FtbKnTVb5yPptKZ0YadKBfB26atZ0w7MRcwW0y6NqoaywKxB2AxxtpVKDQbEfvvPxF
	 CwdPjfiE/JDDw==
X-Session-ID: 1BCE87IARfyDajQJ45vgiw
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: sqKqKAblFqJZ+HmqFqu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 1BCE87IARfyDajQJ45vgiw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:13 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Fengguang Wu <fengguang.wu@intel.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] tracing: Compare named histogram expressions recursively
Date: Sat, 12 Dec 2026 18:26:11 +0900
Message-ID: <3a9a63487a181aeacf857382c12add2176d59baf.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

hist_trigger_match() compares only the top-level hist_field of each key
and value. An expression field keeps its subexpressions in operands[],
so two named histogram triggers whose expressions differ below the top
level, for example in the event fields they read, still share the
histogram data. The second trigger then evaluates the first trigger's
expression tree on the records of its own event, which can read beyond
the end of those records.

Move the per-field checks of hist_trigger_match() into a new helper,
compatible_hist_field(), and have it compare the operands of each field
recursively. Bound the recursion to the depth the expression parser
allows: three parsed subexpressions plus one modifier or alias wrapper.

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_hist.c | 103 +++++++++++++++++++------------
 1 file changed, 64 insertions(+), 39 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index c8a966b21d82..115a7060e2b9 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -92,6 +92,7 @@ typedef u64 (*hist_field_fn_t) (struct hist_field *field,
 				void *event);
 
 #define HIST_FIELD_OPERANDS_MAX	2
+#define HIST_FIELD_DEPTH_MAX	4
 #define HIST_FIELDS_MAX		(TRACING_MAP_FIELDS_MAX + TRACING_MAP_VARS_MAX)
 #define HIST_ACTIONS_MAX	8
 #define HIST_DIV_SHIFT		20  /* For optimizing division by constants */
@@ -6482,6 +6483,67 @@ static bool compatible_optional_string(const char *str, const char *test_str)
 	return strcmp(str, test_str) == 0;
 }
 
+static bool compatible_hist_field(struct hist_field *key_field,
+				  struct hist_field *key_field_test,
+				  unsigned int level)
+{
+	unsigned int i;
+
+	/* Three parsed subexpressions plus one modifier or alias wrapper */
+	if (level > HIST_FIELD_DEPTH_MAX)
+		return false;
+
+	if (key_field->flags != key_field_test->flags)
+		return false;
+	if (!compatible_field(key_field->field, key_field_test->field))
+		return false;
+	if (key_field->offset != key_field_test->offset)
+		return false;
+	if (key_field->size != key_field_test->size)
+		return false;
+	if (key_field->is_signed != key_field_test->is_signed)
+		return false;
+	if (!!key_field->var.name != !!key_field_test->var.name)
+		return false;
+	if (key_field->var.name &&
+	    strcmp(key_field->var.name, key_field_test->var.name) != 0)
+		return false;
+	if (key_field->fn_num != key_field_test->fn_num)
+		return false;
+	if (key_field->buckets != key_field_test->buckets)
+		return false;
+	if (key_field->operator != key_field_test->operator)
+		return false;
+	if (key_field->constant != key_field_test->constant)
+		return false;
+	if (!compatible_optional_string(key_field->type,
+					key_field_test->type))
+		return false;
+	if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
+	    !compatible_optional_string(key_field->name,
+					key_field_test->name))
+		return false;
+	if (!compatible_optional_string(key_field->system,
+					key_field_test->system))
+		return false;
+	if (!compatible_optional_string(key_field->event_name,
+					key_field_test->event_name))
+		return false;
+
+	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
+		struct hist_field *operand = key_field->operands[i];
+		struct hist_field *operand_test = key_field_test->operands[i];
+
+		if (!operand && !operand_test)
+			continue;
+		if (!operand || !operand_test ||
+		    !compatible_hist_field(operand, operand_test, level + 1))
+			return false;
+	}
+
+	return true;
+}
+
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6489,7 +6551,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 {
 	struct tracing_map_sort_key *sort_key, *sort_key_test;
 	struct hist_trigger_data *hist_data, *hist_data_test;
-	struct hist_field *key_field, *key_field_test;
 	unsigned int i;
 
 	if (named_data && (named_data != data_test) &&
@@ -6514,44 +6575,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 	}
 
 	for_each_hist_field(i, hist_data) {
-		key_field = hist_data->fields[i];
-		key_field_test = hist_data_test->fields[i];
-
-		if (key_field->flags != key_field_test->flags)
-			return false;
-		if (!compatible_field(key_field->field, key_field_test->field))
-			return false;
-		if (key_field->offset != key_field_test->offset)
-			return false;
-		if (key_field->size != key_field_test->size)
-			return false;
-		if (key_field->is_signed != key_field_test->is_signed)
-			return false;
-		if (!!key_field->var.name != !!key_field_test->var.name)
-			return false;
-		if (key_field->var.name &&
-		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
-			return false;
-		if (key_field->fn_num != key_field_test->fn_num)
-			return false;
-		if (key_field->buckets != key_field_test->buckets)
-			return false;
-		if (key_field->operator != key_field_test->operator)
-			return false;
-		if (key_field->constant != key_field_test->constant)
-			return false;
-		if (!compatible_optional_string(key_field->type,
-						key_field_test->type))
-			return false;
-		if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
-		    !compatible_optional_string(key_field->name,
-						key_field_test->name))
-			return false;
-		if (!compatible_optional_string(key_field->system,
-						key_field_test->system))
-			return false;
-		if (!compatible_optional_string(key_field->event_name,
-						key_field_test->event_name))
+		if (!compatible_hist_field(hist_data->fields[i],
+					   hist_data_test->fields[i], 0))
 			return false;
 	}
 
-- 
2.43.0

