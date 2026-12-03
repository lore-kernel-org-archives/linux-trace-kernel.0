Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316967;
	b=LFXo8jVhoVLeNS0BLdAgppJBVAL5oGiQppXAXuVhaXvy8YSLyLRuTHiQ3rU02CyacC2h
	 KMCKW78XqWGd4FAU27m3arQkgbgyJUHtMXq0JcsTnZPMh4MjD99M60KDyhTCNmAr0lrP3
	 eadrUB21xTQNsoJ6ZshSqR3ETrlv72+/7w8R0acuuBUciuwhRBHP17yunFTRNyHOyYU/l
	 ablIG7nlca9eJlWJSFihylGo1o+uByB56IBVd9AEnJ9RYEcGmoocxZlaXhNDTV0Pk81Ei
	 4s9FGu0faYdkAt6+0yUVKVM0UOcKovzb228gmQv4qrvNx4aLouhOuTev3ECbwKy4kbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316967;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9UwCWCZVCFBz4j2PdfuUbBH8jEgYc9a4SLjNYICaCsY=;
	b=34HvJZkekR8zlyXbmH6UvjQaXmUBiOwIu2+Im94xD8RDOL6Zvm5oir0i/y3dl4RB1W7K
	 DqW4V0luuCaQl4s9Uma4zr+bQU3yiYDcXDqZTIooU03QGt7OTcywlWz0YlZDE7rCtw4aS
	 OrDCzp7N8bx0qZhQSAMnYdpCXUv/XAW8gVGGUje7rSb35QVrHXoKTGt+CQDeGSqNeRoBf
	 aembXZ8ZYVqm8LgVljuqyn48mJhwE8kdD1RQv2Bu7DE5V2nWzmvtl/Z0u9tKTE6bJWieS
	 fA1IbEOLbNxjc4L1Lzt8cCmfdtRp47MlZd5qyH6T1DHGRNGifkAUGKCf4Qq3ubJ4UGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Xa1Pdfql;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=hihYw0ta;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ADC606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ADC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=Xa1Pdfql;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=hihYw0ta
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316964;
	bh=o57xv250x4ierP7qOZYJre7zyd/Jpj+vw+trpRpJ7xA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Xa1PdfqlVdauFKvzCJbSI+9N/QJoIeuX45nEBbC5ErgFK2C6VVEuOt3vzNuM2EnZF
	 S07VeHmFw1btOzMyQGhCLPY6N2s3Vdrd+oWnrGZC///5nQvLOhp3XA5XI0UZFhQ/M7
	 Fte3STGmvQILcHqQ8Cps6zSkAzQfocf8GDHWoGBuf7qQma+R9p+kDY/ZEWlDaErCXX
	 94JQztvCb9yN2oSfPqGPkaWKqhakyjlTs5yw0dLFUBLJVd1vSUkZjLk/KVb8ssJnPQ
	 oA+CvQQl/wTp9lY/S+J8YV3liATzFH1Qz1H9T36v0qKXlNk6MoEMnHJKwtAum0/IfC
	 3ULQWf9EC1LTQ==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id TlilPezrQiaBj1lTBpyWeQ
  for <linux-trace-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:56:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316964; bh=o57xv250x4ierP7qOZYJre7zyd/Jpj+vw+trpRpJ7xA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hihYw0taYqYDOjR+TiDbXEl9P26jq23shFo875t4S1s6grh+18ZTxpHvMJpCPipUB
	 XnUwvnYYKetnUxMD5OAcV9qImpyDz/HL8ju7F/lQUW6CYE1fB89MMvdFpuMxShBq/v
	 9RqHNsmM2P5eAWrMxEzOP0L3JscuGtdvV1v86UdqK4ULN5bmUSyJ7OFWHtCccMHseA
	 YwydJsRJEgMi+Odn+V48mukHqta4wtB3wVJefo7IPZror927Bq6eTft3Q0o/aLvxj/
	 +PGq/mkm7064OblpaIHbo0McjhygEqkdNOrlhNPABpFK1UrBZl0hRrnI9TNJBVWXKb
	 R+eHWAjTPXRiA==
X-Session-ID: 5wlsOEcUReWCrcnmOjg0gA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iqn/KoMlFqJZ+HmqFoEd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 5wlsOEcUReWCrcnmOjg0gA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:56:03 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: compare named histogram expressions recursively
Date: Fri,  4 Dec 2026 01:56:03 +0900
Message-ID: <179620737571.2194197.15463715908322121429@skku.edu>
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

Named histogram matching checks only the outer hist_field properties.
Different expressions with compatible wrapper fields can therefore share
the first trigger expression tree, which can read beyond records of the
second event.

Compare the complete operand trees before sharing named histogram data.

Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer creates a large synthetic event, installs an x+1 named
histogram on it, and attaches a same-name id+2 histogram to sys_enter.
Firing the second event then evaluates the first event's expression tree
against the shorter syscall record. Access to tracefs requires root in
the initial namespace.

The decoded trace is:

  BUG: KASAN: use-after-free in hist_fn_call
  Read of size 8
  hist_fn_call (kernel/trace/trace_events_hist.c:480
                kernel/trace/trace_events_hist.c:4426)
  hist_fn_call (kernel/trace/trace_events_hist.c:333
                kernel/trace/trace_events_hist.c:4446)
  event_hist_trigger (kernel/trace/trace_events_hist.c:5462)
  event_triggers_call (kernel/trace/trace_events_trigger.c:154
                       kernel/trace/trace_events_trigger.c:209)
  trace_event_buffer_commit (kernel/trace/trace.h:1735
                             kernel/trace/trace.c:2033)
  trace_event_raw_event_sys_enter (include/trace/events/syscalls.h:18)

The patch was tested on v7.4-rc5, rebased onto tracing commit
175e5f3eddc6 ("tracing: Use test_bit() in event_enable_count_probe()"),
and built there.

 kernel/trace/trace_events_hist.c | 65 +++++++++++++++++++++++---------
 1 file changed, 47 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..63d06f39a5cb 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6474,6 +6474,51 @@ static bool compatible_field(struct ftrace_event_field *field,
 	return true;
 }
 
+static bool compatible_optional_string(const char *str, const char *test_str)
+{
+	if (!str || !test_str)
+		return str == test_str;
+
+	return strcmp(str, test_str) == 0;
+}
+
+static bool compatible_hist_field(struct hist_field *field,
+				  struct hist_field *test_field)
+{
+	unsigned int i;
+
+	if (field->flags != test_field->flags ||
+	    field->fn_num != test_field->fn_num ||
+	    !compatible_field(field->field, test_field->field) ||
+	    field->offset != test_field->offset ||
+	    field->size != test_field->size ||
+	    field->is_signed != test_field->is_signed ||
+	    field->buckets != test_field->buckets ||
+	    field->operator != test_field->operator ||
+	    field->constant != test_field->constant ||
+	    !compatible_optional_string(field->type, test_field->type) ||
+	    !compatible_optional_string(field->name, test_field->name) ||
+	    !compatible_optional_string(field->var.name,
+					test_field->var.name) ||
+	    !compatible_optional_string(field->system, test_field->system) ||
+	    !compatible_optional_string(field->event_name,
+					test_field->event_name))
+		return false;
+
+	for (i = 0; i < HIST_FIELD_OPERANDS_MAX; i++) {
+		if (!field->operands[i] || !test_field->operands[i]) {
+			if (field->operands[i] != test_field->operands[i])
+				return false;
+			continue;
+		}
+		if (!compatible_hist_field(field->operands[i],
+					   test_field->operands[i]))
+			return false;
+	}
+
+	return true;
+}
+
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6481,7 +6526,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 {
 	struct tracing_map_sort_key *sort_key, *sort_key_test;
 	struct hist_trigger_data *hist_data, *hist_data_test;
-	struct hist_field *key_field, *key_field_test;
 	unsigned int i;
 
 	if (named_data && (named_data != data_test) &&
@@ -6506,23 +6550,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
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
+		if (!compatible_hist_field(hist_data->fields[i],
+					   hist_data_test->fields[i]))
 			return false;
 	}
 
-- 
2.43.0

