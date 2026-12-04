Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360867;
	b=qdS4algiDtDIsTEV18I2LyEHDFPlKXVDOX3lXFsTB/gMWmFdhJK0SD+WVuaB7djcTj14
	 +JvX76UTvbZjvu81rVufDEiQnt39rQ65eOVSrRvmZfunsG9Lxc/+1YGH+sL8/4wwziztc
	 IJa4n+sOSdVuieIm+UtWcP2dkXvDGE901p6lp7Lc5hoWmhATW+5hHt9B98Ed/IyTAvdmP
	 LfWowrlK9UGlbL9cyIk9ZuEDJrqNQdu2b2Z+ULo/mrwfaCf3nXCo0XH12kkT7AZr+xPCb
	 eCByw7t8TDkDjGAjMvcQa5O6ITp9QJBf2soqQFlAqu65XKhhw151onXnF2Yu4ewftIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360867;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PUVahAtFpmeqAfmDeuiifRHmef70xHCWiczlBw9Vw4g=;
	b=LDZFOyQ3JU28AFS9mwUX/k8C+9SqNh5MNed+odupHOch2pVQQ3cwl85g287LCaEVasBq
	 CCm6E0HrDidcYtBbRsYmxi7PrFp9Ii3Uc/y3nTlDjeAzsPkchepucLijOJ6/9riacB/JP
	 Rgx88uHyZ94MR1hcQPruQckgtv8Ol0mGRNUC7JH+DGFWxdeSm/itRyzzakoOSidgAj7AL
	 MzMf2GKh+KigB4tZbrRRUuvc2nhoViGd/s8r5MeaJ8bDmzA9lgqM8YUArG7vdz8gOEMlA
	 6LyrhhBa82QXZvtRuMQN580vZYHO523DHWp3/O4SutHZSFsfQKjPjNMH5QDW1RbdnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qL09x7Es;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Of+KsBTs;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A642606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A642606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=qL09x7Es;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Of+KsBTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360864;
	bh=bXZ0ZgXYktDMP4AYpDhftJtx7RKOI0pi1L4UOz0IjDU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qL09x7EspKaqQYpOLR0hM+EQC3jPdxYrWDiff/UjqrKzm3FyOxl8Q1Re1tuFO5hrU
	 v/wdThtFY2VMB6Q/kG/3eUxUprq3qMMNUug4yjZYK/RgCiBC5UuZkfbcTm0dusfD1i
	 7tioZ6XOcFfnBp4agJx1/27yTR3uv4vHNeHOmICdp7wkAeS/8cyS3wIdj06EOe+deO
	 25maPxcfUnDhvOB3SQoHce1Bp+PzZZZ8i7cJRBM9hqCMIzvTz48D1YfQJM9pCgLt7B
	 GKKlfapnZz9YEILgUh/Y+119RxOhzWcMLbIpuwmGqHuuKkMi72q3c2zdJxYtr1t9Zt
	 44TgeogOzl2FQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id ea4PPk+VSq+Fkn6EMpbsbw
  for <linux-trace-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 05:07:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360864; bh=bXZ0ZgXYktDMP4AYpDhftJtx7RKOI0pi1L4UOz0IjDU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Of+KsBTsGj61uJlSiLURy02R15NB2h1W97z3CQ+HeqvdzKwcHXarWavuyUW3TBmvn
	 LG8/JoMNoXG3zkFuBNyeMlUvJLZhuuisZmBsUMPnlK21D+pDpAlR9TKk+6rMVE+Fbh
	 6+7sEPTBnHlapOJ86Az94DwYCXmOXcmfFMNQo/vjXU8zH+P9Nkv7QZEoUqd37JFE9x
	 TGctfIGr0kA3bnj8CXWhokxkK8uLF6VP+HkhkpykHh2+1Tpo/1nMT6hkNAxseGaJcp
	 v7z8Y0KG7cfcr2fZ2oBIMgwgkw9SuynUqV23tKCQhZ2SEDJaqRwwafqpv+kXD5XNZX
	 EX51NsFV4kSLQ==
X-Session-ID: Lh4+kntmQbecCtu1ARjurg
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YdbZKqMlFqJZ+HmqFot/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id Lh4+kntmQbecCtu1ARjurg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:07:43 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	sashiko-reviews@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3] tracing: compare named histogram expressions recursively
Date: Fri,  4 Dec 2026 14:07:43 +0900
Message-ID: <179633347054.69950.8886355849048927258@skku.edu>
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

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Ignore the presentation-only field name when comparing constant fields,
  as identified by the Sashiko review. A folded constant is printed as a
  literal and reparsed without a name.
- Rebase onto trace/for-next.

v2: https://lore.kernel.org/all/179632407670.3855722.5777623149223641405@skku.edu/
v1: https://lore.kernel.org/all/179620737571.2194197.15463715908322121429@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 kernel/trace/trace_events_hist.c | 66 +++++++++++++++++++++++---------
 1 file changed, 48 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..67cdf64f06c2 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6474,6 +6474,52 @@ static bool compatible_field(struct ftrace_event_field *field,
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
+	    (!(field->flags & HIST_FIELD_FL_CONST) &&
+	     !compatible_optional_string(field->name, test_field->name)) ||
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
@@ -6481,7 +6527,6 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 {
 	struct tracing_map_sort_key *sort_key, *sort_key_test;
 	struct hist_trigger_data *hist_data, *hist_data_test;
-	struct hist_field *key_field, *key_field_test;
 	unsigned int i;
 
 	if (named_data && (named_data != data_test) &&
@@ -6506,23 +6551,8 @@ static bool hist_trigger_match(struct event_trigger_data *data,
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

