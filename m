Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067531;
	b=PoiXABwV5aWQQEun4L3NaQNZaUq7RoeuK0J4JFmX9EUh8hY9ckJjN5HMIhjfsQnwCCss
	 4JY/92AE/9pG00Ajax+S5bciVRGhA7b6fWFtlh5Dsg5q7eQDnZnnSbUXO1LhGXKzdCYKp
	 TK91XoxgMHoukzZ2csNkd5YXJ4WvrZ1F0LYkSr2/CA+zioXcajxDB5BoLN8JIAkYj/zrp
	 oheiUQQfHFjBjN6HT6KZr9Oo5Hd7KumNQ2JjIrKwzh3sTP/rek/Qd+mhOQT1MSqV5c3ao
	 7r+etJRQjPpr8I6Ga88SNN6vzpF2mqqjo13ce/10yJK8db/3n/0WQk4XNDg78XdwUUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067531;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2QleGG80QCCDzEmI2rLAlbs3el+GxtsEsDE6pcet8mE=;
	b=EZpsCmf5q4Cv8KEhR5/8qh0Yv2hQ2KZcoPGkVDpHQ8ZKDxzrIX4hgM5N8uwB3ghoNaQa
	 B9KEUTQ4OT36DjiSVwIvLDviUET6uL8lYrdtePGhpBZTNXSymJTcjY6gIRzqoLKXMl/Hb
	 QI41mVoXhERI6ssGhh3IS7UGjd5Z0k6v9KmzcRwnTrfhN3ofowLG677+SnAoVdYgY5N/o
	 j9cYrgs7gbDLx3KdXwhpTupR6XNXsipUgHoCQ496MIvT3QzgStZF5RRDHCz7Xd0WumPS9
	 Uav8tAn/pPUao6biIX7mrTG9n4MlvPYR0fXMAm8kbDUga17hzSiDGCbq2xrPRfr0qPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=EfnVxuQ5;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TBhoh1KH;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1111606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1111606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=EfnVxuQ5;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=TBhoh1KH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067522;
	bh=07qH6TY4641cxG/ZXWwCmhd89A7EhXkqkETY6pHx5Fc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EfnVxuQ5kaIWG3slY/W0b9WctjS5BcAToKqR4f+riFtQ89iM2gWKw4Zwt0knvgReL
	 UNpZM9osC2+4WmYF4fT1xv6JpBMRtNX1n4ZIiSDR+q+G+ajo6FRhrpBW1LnE0EvR0U
	 UnSJbGx0PYXVdcm8RC6qlUFf6zOow7uhqCHR7tOit7cavH0VZBmRRHae4Gg3nx7EfI
	 7v2lPzLY67m58DNvSdV+Nj5pODQ7TaU5qNkStoO8cWWp4Om4R18rLxMoCFZ8lf7Kyb
	 yzlXJ1xqhqGN6gP/sCxG/lrewGhxbXPfdfR6fmxmMKIZBK0W2AK/eVOknp4LhnYHr1
	 7cPYejQnzaWYA==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id cx8s8Oo8SPW4LBQVc28TIg
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:25:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067522; bh=07qH6TY4641cxG/ZXWwCmhd89A7EhXkqkETY6pHx5Fc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=TBhoh1KHsRSj01Gq4HrlcWiER6tf4SZVR7tqluUoJRMTnTpaPqmxVeSnoT53jU8xC
	 l7bL/6a4Xjo70466VHyFBy3S7GNN/7LDSzZKXetYR8mzWUYwq31kVE8LM0OT2xlhGK
	 ZcSR/+Hs/l1l39np+ozi+0BPtz7ZobohmMDATHZUO7zwDCvG3gO0oFLj82Z0DIFHOT
	 8NGLRFJ9J6Q9z5UaUjSCAe8b37BsJQSxzOl+9eX2hwJyiVhZiyWH/ijRsC9FMe1uYo
	 VJemVRHBM5oX0z9jb8+QFCY0u8u2fTzwe8fuyY5bJrzlEyJGi8R4ILLXvtRYxdTPRG
	 jaV3yKcmY1mFg==
X-Session-ID: CuQX8-HnSyu98iXdxX+xEA
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: swnqKAblFqJZ+HmZKou9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id CuQX8-HnSyu98iXdxX+xEA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:25:22 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Fix double free of event probe data on registration failure
Date: Sat, 12 Dec 2026 18:25:21 +0900
Message-ID: <179703903735.1977124.4627732198425535429@skku.edu>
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

event_enable_func() hands a newly allocated event_probe_data to
register_ftrace_function_probe(), and event_enable_init() takes a
reference on it for each function it maps. If the update of the probe's
filter hash then fails, register_ftrace_function_probe() calls the free
callback for those functions. Dropping the last reference in
free_probe_data() removes the soft mode, puts the event reference and
frees the data, and the error path of event_enable_func() then does all
three a second time.

Let event_enable_func() hold its own reference on the data while the
probe is registered and drop it once the registration succeeds. A failed
registration can then no longer release the data, and the error path
releases it once.

Fixes: 8d70725e452c ("ftrace: If the hash for a probe fails to update then free what was initialized")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

register_ftrace_function_probe() fails at that point when an allocation
in ftrace_hash_move_and_update_ops() fails. The reproducer forces this
with failslab fail-nth while writing
"schedule:enable_event:sched:sched_switch" to set_ftrace_filter, which
needs root in the initial namespace. The decoded report is:

  BUG: KASAN: double-free in event_enable_func
  event_enable_func (kernel/trace/trace_events.c:4672)
  ftrace_process_regex.isra.0 (kernel/trace/ftrace.c:5857)
  ftrace_regex_write.part.0.isra.0 (kernel/trace/ftrace.c:5892)
  vfs_write (fs/read_write.c:665)
  ksys_write (fs/read_write.c:719)

  Freed by task 117:
  kfree (mm/slub.c:6930)
  free_probe_data (kernel/trace/trace_events.c:4527)
  register_ftrace_function_probe (kernel/trace/ftrace.c:5643)
  event_enable_func (kernel/trace/trace_events.c:4661)
  ftrace_process_regex.isra.0 (kernel/trace/ftrace.c:5857)

The second __ftrace_event_enable_disable(file, 0, 1) on the error path
then also hits the WARN_ON_ONCE(!trace_buffered_event_ref) in
trace_buffered_event_disable().

Tested on trace/for-next 7765e45cb979. A reproducer is available on
request.

 kernel/trace/trace_events.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 0d4195b43208..4e933420d426 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4657,6 +4657,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4666,8 +4667,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	 */
 
 	/* Just return zero, not the number of enabled functions */
-	if (ret > 0)
+	if (ret > 0) {
+		data->ref--;
 		return 0;
+	}
 
 	kfree(data);
 
-- 
2.43.0

