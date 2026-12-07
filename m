Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654218;
	b=SQ+AsMNkqg9t4/dkoBoIGy+aqLZNj1Gw4rhtqFlqYef/PRw7SNA3hyC3zQ3RTRGeA5Q/
	 /By6j+c8tqY3pJCz/TU/1JPc1e+0DwBfIFTazKnxlsY9RqvjSsNNwCAw8R3GItzhhGoi1
	 7d2evMOy1L7fvY61+piXUj9HvVLtkbUNz10Xcw3QMSM7Rq7WPggXwyTfWkqHbXgu5l4MR
	 IB5YdJdT5dzzYiofz46XIHnWBfejrIk0ai0aEeVwVy6o+Ii5wy5vgzPCYS+VWCHJ1W91T
	 +q761XyJsxLBxq3FmTNyYGtbDBKfSXHO0PhmMuRdPYiBgU7+KYpfY0gdUgVS8w8Nzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fcL4rdkt0Cbxhuo5iABgcszSHedBwl7F2jlNJcWvlIA=;
	b=ofxexiEwlhW9YnBuaOhY9IlRI18hfV9WjAywEEKYmLfRLM90ySJfY9FHum51SOfBk+7C
	 ylyldUGbKukuUEByxBpETSXcK2U7CnXnbdquL4i4WAS7dlQYReqGQFs5JAKPHRKgkZr3P
	 XET84SPAQdm5gnAqwL1cd1iaERN9XNz8pnv1gRmR2o1eu6klTizCHbI8dWNuy5iHHqbF1
	 F+YJ8aTzK2G5ePnz9ShqEpLPvLLDlIg3EaMwuaAOzaSLDkZ9+Pvf+KVW7No33sBwIE9Ud
	 RuEuK1G4ZfJMcEpeuPUpkUawWaTmmR4nZLkUNWVBJgM8XBBTYwgiDOR5OHemcAp4AIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tV+WzaDn;
	arc=none smtp.remote-ip=91.218.175.197
Received: from mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32338606A68A
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32338606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tV+WzaDn
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tU/sU0BSiXDoV/4utsrifERUntpSOJUzFmhcZO+ziKY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654215; v=1; x=1797259015;
 b=tV+WzaDnab17ISpNSxchD33JDVPWkspwlWLw1L8zi9Ng9SfuemPKiT+e+WlW/NEH9UfA6fcL
 9axE3Bwj60xbbuJhVwhgbSx365P3aZ2N7w2ucko9Bn2F4kRfrrgDPl3IrF3ZzEfzDhcoIc75eCo
 5e1o0DRBSMUooCELNXBO7IDY=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a5df9f425b3a60e7;
	Mon, 07 Dec 2026 14:36:54 +0000
X-Mizu-Trace-ID: a5df9f425b3a60e7
X-Migadu-Flow: FLOW_OUT
From: Leon Hwang <leon.hwang@linux.dev>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] bpf: Add log support for perf link_create
Date: Mon,  7 Dec 2026 22:36:30 +0800
Message-ID: <20261207143634.40150-1-leon.hwang@linux.dev>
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

I'm planning to add syscall common attrs support for BPF_LINK_CREATE cmd.

This is the third series for the plan, that adds syscall common attrs
support for BPF_LINK_CREATE of perf_event, tracepoint, and kprobe progs.

Changes:
v1 -> v2:
* Update the selftest of perf_event link_create in patch 4.
* Drop the change in kernel/events/core.c in patch 1. (Alexei)
* v1: https://lore.kernel.org/bpf/20261202153739.57959-1-leon.hwang@linux.dev/

Leon Hwang (4):
  bpf: Log invalid flags and target fds for perf link_create
  bpf: Add log support for kprobe_multi link_create
  bpf: Add log support for uprobe_multi link_create
  selftests/bpf: Test perf event and multi-probe link creation logs

 include/linux/trace_events.h                  |  12 +-
 kernel/bpf/syscall.c                          |  22 ++-
 kernel/trace/bpf_trace.c                      | 143 +++++++++++++-----
 .../selftests/bpf/prog_tests/link_log.c       |  33 +++-
 4 files changed, 157 insertions(+), 53 deletions(-)

--
2.55.0
