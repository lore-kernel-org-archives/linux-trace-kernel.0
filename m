Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934867;
	b=ko6JlJX40bS3anDjJUmyY/x/z5hpdlbvXGqerx4LAq+nMTzWF30FEY22Q+F8OEKTyUu1
	 Fpuj+s/MsZepFCgMKU+Yn80p9mqfsvv/BtLkdr1JR1IuJSYw1uT75/MSwQwKL9fXdKP4l
	 +ROGqxXejQtEKh91Vq1k3B11NTs0hOy6KR8Ye44q1ZwvOKS3qcnA18b3HaQfPV3HIXT+J
	 n+jXvY1ikZIk39S0lqMJFvSVDXIyqC0REsxXbPz61OkHwVlxD04TXQYS3/VuNrPm0B/al
	 xdm6DnR225iYYNzeWlHZykDD9AwwXM1ffcL6ykOMaYdMAsbTKYxThfXdlvIcxRA5ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xjFgyOd+C0qpuXRQgI5oqinIXMSIOrUpajnxkhj0Pas=;
	b=ORWc/WHHpJmeXrouRpjFQEMSmpIzJ31++QNm/yQBcWN0S3DZTHVV7Qodik+8i0gxiV1V
	 37LRkOiPCo3teSS8Ns/PqFU6fIpDbw1FrnqkiXYRU587fauGEi7ac5iL2JSQNixUocj6s
	 i5jhi/KgZEUdHIL1BMGNvmVw1sxFvsS65IX+76pP8fuj+JzeMcf1+bEnqeESpoTCrA0Uo
	 r+3pwT+9uZakMT/VPehaBNkfpnmRjaOjUGhDH9WUOkhWj/u5N+hG8HpCfi2P73gWFEBZG
	 jCfi987mlHU64+RMvAjHer0UACP+UXsjfLkNCsYXNkCvjA/BsvPwIejENsuNX4o2uJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ErtQfEAH;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166BF606A33A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166BF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ErtQfEAH
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-451d80641efso617236fac.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797934866; x=1798539666; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xjFgyOd+C0qpuXRQgI5oqinIXMSIOrUpajnxkhj0Pas=;
        b=ErtQfEAHU6NwojwpbldE6QVtSKMLGzvQavwOn/67kmvWOSaZgHEJLFI6KO0SAvjmj4
         bYZ//UTMmptHk1Akjb3OQahOHkK3IpOorU+Pkw0Bz5Fnen1m/km46MwgBpFLIAyHdvS7
         NzB1YJNad2tIy7wwxYmYql4X8LKBWbp74T/thNYzZd9+ZJ8MXmCH2xYvToBkG95nYoWI
         X+tEYQNkzAN+qpTxwRDBqdY6SsjDRP4lR3pXFsVhnb0Xoz9kau94qT9nWeG/WYZhF5xB
         oPrO8IpaO/K2YduutUuLJYmP9zKm1K0/4u7SDcbWh84rhvCkC+hyxi3Ncfmqhwd9QOTk
         By/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934866; x=1798539666;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjFgyOd+C0qpuXRQgI5oqinIXMSIOrUpajnxkhj0Pas=;
        b=cwCEpoil9N3U8h6SzXaxEJUpofXz+KjC7bbc11wbfso9sXXq96ULv7t+nNNzxED60f
         EJpchRy1wMYvqwZ/G2xInKjKXGjsSVnCzT13MboJc2SNL259RJ46i3xgtE0Rya1rGcyk
         mDB18porxr3qeCNUEztLHIM/Gt3rkC546e91/6q3dycokSgEN+E0ZRYKBmX/2ZaBuLEQ
         sUi37sP//dqJpwOy6Xl6i1wJ2HTaEoR6EvRASTOtWxMJYO4a66aLDy0Vuwi9U2fbColI
         9FXTfIJgySMlujkgJifsvJA5N/Q7tpf8cwlaNFBU4V1Tv8LVYJ7BsSPVsBsE0a6ijgT6
         cFng==
X-Forwarded-Encrypted: i=1; AL+hErFoNNAdrRZUUfbgf3q/L1PQvVBYGKttjbpW8B3IaZvxTESGilN7Pvni1q8864SIvfhC7BACQ4/aSn6j+7/BqeZRyWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLa1P3exIhaBp01y54BPRTvdNfrYE2PmfVuIdw8zaGXd01LkT7
	y1ey0Hks77sYf8j/uxSwQn3atfJWO9j9tfsoehsXD6q8i0CFDhWn+mdctZkq88+oxaGNryRwE1E
	tF8I/M9A0NOqZC9qrYcrZutE+nKBrxw==
X-Received: from iocot27-n1.prod.google.com ([2002:a05:6602:c29b:10b0:9ea:166b:89a1])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c106:b0:582:5d97:8135 with SMTP id 5614622812f47-5899d5c1c08mr1266442b6e.64.1797934865199;
 Tue, 22 Dec 2026 02:21:05 -0800 (PST)
Date: Tue, 22 Dec 2026 10:21:03 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222102103.2478717-1-zhenwenliang@google.com>
Subject: [PATCH v2] ftrace: Fail instance creation if the fgraph ops cannot be allocated
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset="UTF-8"

ftrace_create_function_files() allocates the fgraph ops of a tracing
instance, and if that fails it frees tr->ops but leaves the pointer set.
The caller only warns and keeps the instance, so removing it uses and
frees tr->ops again, and selecting function_graph in it dereferences
the NULL tr->gops.

Allocate the fgraph ops together with the ftrace ops, so that creating
the instance fails with -ENOMEM instead.

Reproduced with failslab on allocate_fgraph_ops() during mkdir of an
instance: rmdir then hits a KASAN slab-use-after-free in
ftrace_destroy_filter_files(), and writing function_graph to
current_tracer oopses in graph_trace_init(). With this patch the mkdir
fails with ENOMEM.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 26dda5631d1b ("ftrace: Allow function_graph tracer to be enabled in instances")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
v2: Fail instance creation instead of keeping the instance without
fgraph ops; v1 left function_graph usable on it and dropped the filter
files. Thanks to the sashiko-bot review.
v1: https://lore.kernel.org/r/20261221100703.2134264-1-zhenwenliang@google.com/

 kernel/trace/trace.c           |  1 +
 kernel/trace/trace_functions.c | 13 ++++++-------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 57ae1c6..bce49b5 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8811,6 +8811,7 @@ trace_array_create_systems(const char *name, const char *systems,
 	free_tracers(tr);
 	free_tracer_options(tr);
  out_free_tr:
+	free_fgraph_ops(tr);
 	ftrace_free_ftrace_ops(tr);
 	free_trace_buffers(tr);
 	free_cpumask_var(tr->pipe_cpumask);
diff --git a/kernel/trace/trace_functions.c b/kernel/trace/trace_functions.c
index acaba99..659c19a 100644
--- a/kernel/trace/trace_functions.c
+++ b/kernel/trace/trace_functions.c
@@ -72,6 +72,12 @@ int ftrace_allocate_ftrace_ops(struct trace_array *tr)
 	tr->ops = ops;
 	ops->private = tr;
 
+	if (allocate_fgraph_ops(tr, ops)) {
+		tr->ops = NULL;
+		kfree(ops);
+		return -ENOMEM;
+	}
+
 	return 0;
 }
 
@@ -84,7 +90,6 @@ void ftrace_free_ftrace_ops(struct trace_array *tr)
 int ftrace_create_function_files(struct trace_array *tr,
 				 struct dentry *parent)
 {
-	int ret;
 	/*
 	 * The top level array uses the "global_ops", and the files are
 	 * created on boot up.
@@ -95,12 +100,6 @@ int ftrace_create_function_files(struct trace_array *tr,
 	if (!tr->ops)
 		return -EINVAL;
 
-	ret = allocate_fgraph_ops(tr, tr->ops);
-	if (ret) {
-		kfree(tr->ops);
-		return ret;
-	}
-
 	ftrace_create_filter_files(tr, parent);
 
 	return 0;
