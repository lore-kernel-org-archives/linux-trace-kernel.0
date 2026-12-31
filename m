Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686669;
	b=Jbv3NSm+5hUGbqmeA+LUAgIlkK48BYNQfGWvsmq4+5u1e47N/1j0L97S5kqQXSxG5AwP
	 0X2lHUlPaorMjoLir+zpyC9bcLqnS5PeIPgr4HvImOgC/hxyF/0ALz4g+hs3sDfA+HSEH
	 +5k+JoUsBFmmHUyi+EGY0AbZW1iieXK/P3mnyCrziRJSJMCVyvlpHUUh/KYfsXmF+a1sp
	 xOsXp0Irgm8pq21LAQeghoLu+le9lwWkbva+AiZPmttLmF2MsmzTrGyCqG+Lnj42k6tHq
	 hryxgISMLQaSgdaIEmzL0vbxgpPmcOVdMFJpWSstl9+1hJtA1MqQV4HGdXVd1rWo8uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
	b=u70H1AICZDbsUJICUBW/8MiNzvPXerMxS0z7Fq1C5UopvtkpHe2KKezSnfi1QPCZCPMQ
	 Z28CVB4JOHPonPCUf45I9k8kPwuwtI8EJ2QGh8VxBMi49yo01fAqdHLB3k37ZO4Y8mE7c
	 31zB6Adc2dJKQF3WS/s5PoqjM8fB7XO4GCeVcVci3zOCEPqsWuM9zWmF1F7KU/dS9Me2c
	 G/CZhd62OyYqoJoSkuSD8EK0y6lflmSVQWtgsIVz2ufEWNu95Zkf9j5jJsyE9xddSYTMC
	 Ha58LzajH/SgHu6jz1iMST2BpOfrU6SFErwQRJq5zwunpfQAi0JkvD8MvBBK0II+Xpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm2JDWj0;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7B1606A683
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A7B1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm2JDWj0
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so2805415a91.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686667; x=1799291467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
        b=wm2JDWj0yezkpHxn+fmyZjkkVkR0jSgSmOBDrYVHdzWdBrvERm9CDIZFfPchW+2g5c
         GOuYgiXEjCG7KnN/vMNVQUANAMbAKLrc2wFmHRWB4r/KmTE/DEMf2fhkNT28NcwGQ7dC
         R8tbvwc6UG8MPbrSk6O0J7/LHlWn+KfVkaD21L5DF2jWCTeGsEOEFGBMeMBjzVSLueJZ
         vcsGQY06B+BPfRStAuS1fzjirnlDTNnZUqrOqgKmwC800sU7i4SWYt19h/vk7Jj9Smoq
         Dc3mBWFKWRlcq7FOiRBhylSEw5k5ez2dReOJV6hUaU4OIxt2y/BuFXRP/7gLToF4e8kU
         o4sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686667; x=1799291467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCZuTDK3OKKk6daW6rrvHf5yONRdjQNqo8lQ1KszzUM=;
        b=llDe06bjvDAUmS0P/tCwXSdUKhrAALWTWmSVxbCmLxdYVMrOX6toBDdKaldQJXdoMm
         UmPiDz1O2Q5vb4RLV1WcH9Zq2CySVVrZzF1qQvxOy0fkoGuN1eIGwh3Ld3TmR5G8ITT9
         wcRsQ3B23xmonsMl26Lz0qNhfZyDxlj3HOsJGmw8fyj92K6chzHGHUQnHDnpQUmnUH1/
         CgpvQ8qvK0kpi94qQ8/fVkaS6nlHamrwdxpx3xpKeNGsHPb4mJV6ekRtIPbyGZRyoi9g
         b/314HivtPN53ACv2l8Q177Kcxrami6l+Ds9mCWWGD0GvrECNW/+QIzJYQEKTRdO0x7R
         UU/g==
X-Forwarded-Encrypted: i=1; AL+hErEUf+FmY/KURavSu/V6X3a5hXR4600Y12beLONOz+wqLpauOIzuV2RkJdzCLZLzOK0rBO9ud5oLcIAdBw3/MhHoX7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0iTN1yKRyt0kpDbO3kFdLWGIFdbxAKV5eEHQ6GazSIP8+EiTM
	Oxd2au5DPEYile/Zr3/RpmRjylrGVBcbNzRQUgknJylga6ZFo3hhF6ss
X-Gm-Gg: AZFdTZf3Img7gr5CthrWMjmhSm0zSMPkwK5xypWgLlVHwrgEtcLmc7l47LaU6w5cVj4
	om4BY1SlaR0VJJVowGO6eraYP7dj6D5Dr0Q9o4KPv87eeMWoBJBztTifhGLTm1yavydbIj8qrB9
	zEVx2kKpPiTQd4TlJMM+M2jPzqFjyDFk9vPQCjw+fsUdC7MLwMVNSflTX9FV1jUDiI6SwK15wOo
	3S3bFmWN6wxplK9NBYWogpUrJDXuw//uxqvG1H4HyBpCkPSdTp1vXGp/713th7zHzirOsRyzpvS
	eBFZ2FtcoxndXqnjs2XiWtXWLFiGmvJ8TKyM3r9o6gYj1RFOetTPzCVEGBKUv0QR1ScYqJGmAYa
	QdsfZGYr03f65z9jvMnTZi6Y3/9RVexQ8XBn+3UJmwtQLTMIjI6i3Z1EBDChLUzWiGHkn19Bzhy
	t5j7+FwZevW9xVo18BF6+l5srsavzSYxGNgtZG/4eM//Oc+/r5a3WPEpJHqrjhGfSyi2rbsGOLP
	lHo5TLzs06I2fk+Qkbj9OB9ztEg6y+4nD9Aosji7NI0zafMtFEzpAUCM1zcs22LGFTRY4PjJvSe
	thaHi/MDiUhn8J4CxtYlREEbeC2cTw/uFZn3WZH0o3AUfXhnWdQsOqGNSHb6hfJ5
X-Received: by 2002:a17:90b:4a12:b0:3b9:7cd0:2eac with SMTP id 98e67ed59e1d1-3bbbb0e89bbmr20150643a91.9.1798686667219;
        Wed, 30 Dec 2026 19:11:07 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm57765370a91.17.2026.12.30.19.11.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:11:06 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	zhenwenliang@google.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Fix tracer selection for boot-time instances
Date: Thu, 31 Dec 2026 03:11:02 +0000
Message-ID: <20261231031102.515804-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

With the following bootconfig, the graph instance stays on nop:

  ftrace.instance.graph.tracer = function_graph

  trace_boot: Failed to set given tracer: function_graph

Since tracing_set_tracer() switched from walking trace_types to walking
tr->tracers, it cannot find a tracer for a newly created boot instance.
The instance's list is not populated until its tracefs directory is
created, after bootconfig has already tried to select the tracer.

Populate the list when creating an early instance and defer only the
option files. Skip repopulating the list when tracefs becomes available.

An instance created by trace_instance= can also predate registration of
the tracer itself. New instances are added at the head of the list, so
walk it in reverse when registering a tracer to set up the global flags
before any instance tries to inherit them.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 428add559b69 ("tracing: Have tracer option be instance specific")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
This patch depends on Zhenwen Liang's v2:
https://lore.kernel.org/r/20261222102103.2478717-1-zhenwenliang@google.com/
Please apply that first. It allocates the graph ops before tracefs is
ready, which is required to start function_graph at boot.

With v2 alone, both function and function_graph instances stayed on
nop. With this patch on top, both recorded driver_register() before
userspace in x86-64 QEMU with lockdep enabled. This also worked with
the instances created earlier by trace_instance=.

 kernel/trace/trace.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f7c08effc6..3244ea7665 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1511,7 +1511,8 @@ int __init register_tracer(struct tracer *type)
 	if (ret < 0)
 		goto out;
 
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+	/* Register on the global array first so instances can inherit its flags. */
+	list_for_each_entry_reverse(tr, &ftrace_trace_arrays, list) {
 		ret = add_tracer(tr, type);
 		if (ret < 0) {
 			/* The tracer will still exist but without options */
@@ -8095,6 +8096,8 @@ static int add_tracer_options(struct trace_array *tr, struct tracers *t)
 	/* Only add tracer options after update_tracer_options finish */
 	if (!tracer_options_updated)
 		return 0;
+	if (!tr->dir && !(tr->flags & TRACE_ARRAY_FL_GLOBAL))
+		return 0;
 
 	return create_trace_option_files(tr, tracer, flags);
 }
@@ -8105,10 +8108,6 @@ static int add_tracer(struct trace_array *tr, struct tracer *tracer)
 	struct tracers *t;
 	int ret;
 
-	/* Only enable if the directory has been created already. */
-	if (!tr->dir && !(tr->flags & TRACE_ARRAY_FL_GLOBAL))
-		return 0;
-
 	/*
 	 * If this is an instance, only create flags for tracers
 	 * the instance may have.
@@ -8679,6 +8678,10 @@ static int trace_array_create_dir(struct trace_array *tr)
 	}
 
 	init_tracer_tracefs(tr, tr->dir);
+	/* Boot-time instances already have their tracers. */
+	if (!list_empty(&tr->tracers))
+		return 0;
+
 	ret = __update_tracer(tr);
 	if (ret) {
 		event_trace_del_tracer(tr);
@@ -8767,8 +8770,13 @@ trace_array_create_systems(const char *name, const char *systems,
 		ret = trace_array_create_dir(tr);
 		if (ret)
 			goto out_free_tracers;
-	} else
+	} else {
+		/* Bootconfig can select a tracer before tracefs is ready. */
+		ret = __update_tracer(tr);
+		if (ret)
+			goto out_free_tracers;
 		__trace_early_add_events(tr);
+	}
 
 	list_add(&tr->list, &ftrace_trace_arrays);
 

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
prerequisite-patch-id: faa0ce8fa97e79b68e5aaf9a97a8ae0b953b588d
