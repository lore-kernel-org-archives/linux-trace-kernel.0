Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225875;
	b=Sk8/sGQlHiZDZOPtBrihb/R/5NKLQgyyCHZLmXG03T+HBUD0Xnc2Crbd/NGY43r2H9Gj
	 F/WwWHyJFiHry6dOZEtyV8G+eSarELRx6QtdvIOg503KFBDZtvW/Id4nO5bsBRTxFkWXq
	 paExDMaiVDn6CEBocvYW+R0H3mthDyV1Z1+FU3+YjdIUJpi7JcrjA7K2JCEWMZaE9IRtX
	 0kSGjfsYasjzHgMbLsPm9yvhnDjrDSu2La0q1mxr9ptUYH5Bg+WU4WsakZqkcQfs5wzWO
	 jb6gmOIq9Wm+var33qlUJbgxDI9EX74xd/UhLTdv7lSYHjWBmR5FfCFreLuijLyCugg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225875;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OjnGr+FPjOegGS0Of241AUcrCbJOGaMjtGNrXKsk+Vk=;
	b=QI5bkOkeNU6ZzgsqdAlMAlsGB1uFpYax0gUgQrGSAHudyP55NuTIbDAsm6fHsiqujB+c
	 tVxPua2Y8/yP7ZIyTxpZAtv1+Zy2B2nsIlM0SPtY8P8+JcIsdKfwizExPouV+iPcd9oON
	 4amDunad6amLr76Fhfi8iLUJfYzRruEBKsbTpYgjWbfnZ/OdE99+rEAFy+do+qpLdwbWn
	 e9ZdvuYmhyaqfY7Rc6MPHXIg/lg5xfgRn/jPR/05QBkIiS4dso+/POd0zd3uJOqoAitvR
	 NnhVObWEZw5PlG2QX/dT/O5KahxlHcE3aGDlHnrFYxiwr8EDnsxWicRnFJXb5swuErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T/4JFh13";
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E331D606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E331D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T/4JFh13
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gZHzEJ0IQMThqW6Bx0DwhrUj62LwY8Frmm1+/SGEKmo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796225872; v=1; x=1796830672;
 b=T/4JFh13K9zUrryy/lp6xzis3JmdWilw2LplMomAlynlAC76rwTn+mchGofd9J8HySy4/B7S
 VKS7/EDxZZI3+WYRsaYxnfKQDVnHwu9VEJvRvrdY6mhy1jgDBXJRsKGuHIY6nNQykreqXTpWpFq
 d10XZXYz0jXWruAcgXyN8I9M=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 598d2ad82329b1fe;
	Wed, 02 Dec 2026 15:37:52 +0000
X-Mizu-Trace-ID: 598d2ad82329b1fe
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/4] bpf: Add log support for perf link_create
Date: Wed,  2 Dec 2026 23:37:35 +0800
Message-ID: <20261202153739.57959-1-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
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

I'm planning to add syscall common attrs support for LINK_CREATE cmd.

This is the third series for the plan, that adds syscall common attrs
support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.

Leon Hwang (4):
  bpf: Add log support for perf link_create
  bpf: Add log support for kprobe_multi link_create
  bpf: Add log support for uprobe_multi link_create
  selftests/bpf: Test perf event and multi-probe link creation logs

 include/linux/bpf_verifier.h                  |   7 +
 include/linux/trace_events.h                  |  21 ++-
 kernel/bpf/syscall.c                          |  24 ++-
 kernel/events/core.c                          |  79 ++++++---
 kernel/trace/bpf_trace.c                      | 158 ++++++++++++++----
 .../selftests/bpf/prog_tests/link_log.c       |  46 ++++-
 6 files changed, 249 insertions(+), 86 deletions(-)

--
2.55.0
