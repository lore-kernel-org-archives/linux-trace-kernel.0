Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163432;
	b=3h8eyW9+ur6rujd07jRC711gD+40jBJwkoNd0NrmwmiqYREenFNmAHyueI1tfkLN1FrV
	 27R3RNMDnm1xZO8cdHa6C6/r061ry+ZCBNiaG+w1pE7XnqQBnC4P7nerLs1CrTqDW4yZW
	 s38O1ce70rw9YmGtxHPBjZI2OFoGMKZAz2yWiuvC1CTuUPQ6mENSJ5gmJS/RR/NhdlniF
	 Fw/b96BzO9Jes9PUo/Op2XTwkoyeaPd2zVkuOjfGU0dtmvDuaKyMMGrUb0UJsQxktaWqY
	 /XvYt8b/f1E2hsmGqevkS13crfo5CPFrlP2erzhpfkdPSGPlH04hgj/bVj7gDAsHn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163432;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IlX9eixH2BbJ8W4jGMKexDmOi2Qa+LDvzx7z79BT/Og=;
	b=wJPY2MVejIWDqV8lx+SBq1a1zb4GciWWCMhxo1wYr0GsWykNM+Jq4/EgztCVTBy9pUWD
	 tTgltQjAU7e7tcscTxoFzP0Z6XEJ2pAR/Ydz4k+ZniKqDZCaQhmW4cO+ZkhzHd9Jr3dg8
	 ymGVecPwhm13xUR1Aotr6ZRPo3XySxnh8ZJN8KgiVWTK6oDsxsU7DRAfzByjHjNy2n510
	 um1wnd3VvoPHZaLQ304wpJ64HWHnE2bDXOea1yGUlqQln+EOBBL+JL/6rggdyyxXjjTQ4
	 CEatKLJixA5x+U3xSMCAD+hsCElRee99gQI43EGEt6Edw86DzsrEOdKRu2luUUEUdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=d9iXEEtH;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rZXwnLbs;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E076606A32C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E076606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=d9iXEEtH;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rZXwnLbs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797163423;
	bh=7YsZ2rlBIeyrPQevTOVeUPyVPQJI0ochAQpA46LfC/A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=d9iXEEtH04X8F5VK0dq7pFqh61KoCDWKL4Fi0qwqSWWjM9uFRsV0+3hFhCRuN8FLM
	 j6FJThslLWkfEitZ+M4ZkKcGVC2CDJm1SN2MZ6MXuQwirUy0BDqsGcJYn0Zj7AQKu2
	 1lot+kVRKWdvqAaC+2xlkf2mTE4t5cwsRFE7ra0P0m+WxBNgXgy5m+DEWgjuZiDnq4
	 g/fICKkqECRKZD2OpD1AFJB4mBnqcWBrw/HyVxB3yts3zyxA2Gd+pCfTrYiyS/Jz/l
	 1eYSSLGRxq5cRqu+N+VXvUN0AWniRdwgjeqyJom+vDMZttyno3derlbYPwifRnllPr
	 X+7GjEyEoxsyw==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id KRaWHvtOSCyWOvLYy35-bQ
  for <linux-trace-kernel@vger.kernel.org>;
  Sun, 13 Dec 2026 12:03:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797163423; bh=7YsZ2rlBIeyrPQevTOVeUPyVPQJI0ochAQpA46LfC/A=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rZXwnLbsAWuSkA6pLN7nGkKl1ibvek7XQ9/Vrt7iLa7vRGvKQt+VFUFsXgLZuyYw9
	 pISOIAVHw8zTJCb1lhIr6YnjX1XwxJr9ASTH5qnaaFsz7Iahw/1dPHANUM+iTAGgjI
	 P4EwZfY3ajz0r3UB24bTUT1Qg73wYpp/OFPZnDdLFvZTAg8yC/ndZcZKqaqzgzkQnY
	 b76lpogWk3zeMCkJijMjBSX01J2SCMkVa+W053X8WcBVU+U9bR7xKkd6MinPKgo+/z
	 yBib8g9xBbBx4uZl2ZXd8u9tAo+q0L2wYHKL/XINa/w08q2N8GlvHGlEWGbYRftgoo
	 cAYIqShj28FSQ==
X-Session-ID: xH8FCD7oQgWcOWolETlrfA
X-Works-Send-Opt: wlnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA0YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YmbqKxblFqJZ+HmZKogw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id xH8FCD7oQgWcOWolETlrfA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 13 Dec 2026 12:03:42 -0000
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
Subject: [PATCH v6 1/2] tracing: Compare more hist field properties for named histograms
Date: Sun, 13 Dec 2026 21:03:40 +0900
Message-ID: <fa05db10f6fdb1b1b9c97a5ed8ecc9934c718e3d.1797148495.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797148495.git.kyuwon.cho@skku.edu>
References: <cover.1797148495.git.kyuwon.cho@skku.edu>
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

hist_trigger_match() decides whether a new named histogram trigger can
share the histogram data of an existing trigger. For each field it
compares only the flags, the event field, the offset, the size, the
signedness and the variable name. Fields that differ in their function,
bucket size, operator, constant, type, name, or in the system and event
of a variable reference compare as equal, and the new trigger then uses
the fields of the first trigger on the records of its own event.

Compare these properties as well. A folded constant is printed as a
bare literal and reparsed without a name, so do not compare the name of
constant fields. Compare the constant only for constant fields: a
variable reference used as a constant divisor caches the divisor in its
constant member, and the reference is shared with other uses of the same
variable in the trigger. The printed trigger shows the folded division
as a literal, so the reference parsed back from it has no cached divisor,
and comparing it would keep the trigger from being removed using its
printed text.

This is also needed by the following patch, which moves these checks
into a helper that compares the operands of expression fields.

Fixes: 100719dcef44 ("tracing: Add simple expression support to hist triggers")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_hist.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..7fd65fabfc68 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6474,6 +6474,14 @@ static bool compatible_field(struct ftrace_event_field *field,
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
 static bool hist_trigger_match(struct event_trigger_data *data,
 			       struct event_trigger_data *data_test,
 			       struct event_trigger_data *named_data,
@@ -6524,6 +6532,28 @@ static bool hist_trigger_match(struct event_trigger_data *data,
 		if (key_field->var.name &&
 		    strcmp(key_field->var.name, key_field_test->var.name) != 0)
 			return false;
+		if (key_field->fn_num != key_field_test->fn_num)
+			return false;
+		if (key_field->buckets != key_field_test->buckets)
+			return false;
+		if (key_field->operator != key_field_test->operator)
+			return false;
+		if ((key_field->flags & HIST_FIELD_FL_CONST) &&
+		    key_field->constant != key_field_test->constant)
+			return false;
+		if (!compatible_optional_string(key_field->type,
+						key_field_test->type))
+			return false;
+		if (!(key_field->flags & HIST_FIELD_FL_CONST) &&
+		    !compatible_optional_string(key_field->name,
+						key_field_test->name))
+			return false;
+		if (!compatible_optional_string(key_field->system,
+						key_field_test->system))
+			return false;
+		if (!compatible_optional_string(key_field->event_name,
+						key_field_test->event_name))
+			return false;
 	}
 
 	for (i = 0; i < hist_data->n_sort_keys; i++) {
-- 
2.43.0

