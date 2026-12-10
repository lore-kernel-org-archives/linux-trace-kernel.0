Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926598;
	b=QEjSdiHJ+fKNUqa+YEwxMxsf34aSShcoaDzXY9wdflCRDxjvJTtPAoANSvXk/wpjw0vm
	 hb8NvtYenFtgIW+en9peWokF/sAd5xmsg7G1kfjpf9+eHvx9lWFZuiFTobxQZPNKm354x
	 d9RYqVY7Gu32Brm+aIHQ3bLAsvm4wUsJ02Hs427lwlVC/T4NBXZioJntZgTG/hpEZOTmW
	 MKcRF4qWJBifxP8UKB5gvx79D8sCxk1l8b16IogcZ1Itc6jaOQv+H5ox3e2TooReLxkFP
	 BQq/RbA4CWndiSnoEPYnVIovMoC8/0ghBHEl9+lv5scqGmintH2bHDFUpPUVIThFX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
	b=CC8maV7uEtrFLNj8xwIuGj+eTCmorXZuWdS0DhRVokR09s+cH3Bjg76troIrzqqCRLNj
	 SXHfjzTuqbjGO/Ht9EHru0kd8Ve5KfOYa7fnBeTm/eW6VFSsLrTE5zP5+3zDikxmLViXw
	 qMNfWbq4H6eGm8SK+w46aqpyCavHte3Q0SirtP34WNPF2sjx21ObgierKWmJgEh0rnB25
	 1N2YBBw0msAnr5eh3RnyJX2jtRwBnegvAxUWBFICi9QG5gpNwSM0hM3fwurtDenAiJ1GU
	 bVfVG74MtSjKimq/w5Zl9XI0b4RrDGm2iOGkWjO/Akg1NmkJh+s57ozCFw8fj1HIiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F02B606A682
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F02B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6Z5roB
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso777021b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926596; x=1797531396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=NN6Z5roB9lYN6IKaLZSdlQ4MHgNK+nyJYWtt/pONNrobrPbVlmDa3uKZ0Jij5J163s
         njzjKkdmAR3LOgtujcz/koApIJ8dSi6japRaPt0E3zf5RCzYQFpBKW8m/YBeTKMysvsk
         26/W7cV/LJAYclzq984h80CuzZNg3eYQqJdUYy8GhRciTf5g8N2Xb6s6htgQQ8U2ad8s
         /fbN406gQl8QFevnPepYYChJxHwlhfAKZxGiNYk4L7D1hCJqCeLchf6kV2X4UIwGzwht
         7dQ5XkYdRevsbvEwFUo9zhpyGAHFrvFqciYq9K3b6FJJUqAjdjAx62TkxTDLYN9g1UFX
         E0ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926596; x=1797531396;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iawI+blgGyCXgah38V5i7pOl2UwwpRlNDBHDhFF7h5Y=;
        b=s295puzFEF79abLMyBYaUQR+Eakqy/Y+mZB5AJRAeB3K0qMErT7Z/wmvVdRthG7TOW
         PLz16MEK01ttaJcGgeNOLeoBM2TBFo05FqMCQYB3JgYCx2aDVEYK5V1FD4LgSHo4Fx6E
         G7BcyoEMcAyByoJHQjM4p+l4O01K3u/QghEyMQ/5Ccoz64sKP4ay4UrO+sVJ7HyK7eM/
         0+gMLeq6tIYPBgZ59Z4Vdi3q1tkUQ8CFxqZLv+ra45XZjPN/qfXDPrNUu+3njv9shhKv
         BnrRht/kLYoMIj4gWg+xGskHO4EgRuZq9SphDGRTF05vv4vCW+LIzaOYRavrbEXxKVWf
         z6JQ==
X-Forwarded-Encrypted: i=1; AL+hErH9+QZUlEDJQSteRVJ7M6Q3zAKhGQ1YkyLTR8d7L8uricOztdHaHNgujC67sTVqBB2NLQUJm2SOawUVN4AGT5o+8P0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q0+qfENIVGfd8zbcvKLu9mEvXD3zEynrpcAkxHkzwLvqp3tDy
	b4ACgGBsxLHLumW7d+VM3c0/ESFlsXIoZKRWAihuzufbYsaLwK+K8YlB
X-Gm-Gg: AZFdTZe/lU8V2z+21yYmVHG5XAT+c9YUktKpcClGsvMZ1dq9LZ8yzE/fd9dclYzsp8P
	+nRTWIIxVDThd9Uu0iyRHX+y4neI8RpfHbkKY/05kE0l83hVGumghAjouTIT3fknrE/ybJXdipz
	jVb5hyax4tQn7VIUDaCRUKHbyjuP5NSFmtIBtRPfAgfG9dz3KfdgMc7LR9aJiwJglyvmfCndNF1
	clgvgJlJbfe9jEj6UJhLswCUDW99/it3+Hqm9UzyHj68/f1KKFB5naxINIivzhEjVTVw4bC/OuH
	iLzya5vx4+hlMPgF2928Oe7dYXPp5uRIOQjUsJ/RM4PaC2RcsaYhdVHtbQ+XTLV8cYiMtleT2Hu
	ouGTDSRkMEwQjFZBmJRCITpPKaU6Gv5VH+nH/oDnQ19J0WPk0xgBKgI8ClFU25O86Vi66ckIH0h
	i/7oSTZyaFGDayq0jHP0jNZ/OPwAXeM1yp3q/gCi1nWlWLQ0vY1Ls0Idr0rM4MSfUqGtqDKeU6m
	FPslwoUr7L82RZ297BVrpiSTuRs+qf3UY2OSFFxb9cCysc0DDP1dtP7IbMDf58jQX5Ahho/fxsA
	xOEqfiYBnqoEt8Vy9sLM40CpXXE3ty6bPpM4FJtmuGHEy+R0bQZCm0IpwCQqOLNftr+BR9F7BZt
	GgBt2nQRq+4HgXTyv0ZEXa6JmyFDJjF5IxBt/CgPPQSVLNMk/cTUHRRrMlMovabqFBJ147DNz8g
	==
X-Received: by 2002:a05:6a00:349a:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e66894c7camr2420567b3a.9.1796926596441;
        Thu, 10 Dec 2026 10:16:36 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:35 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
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
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH v2 0/3] tracing: Skip caller address lookups for untraced irq/preempt toggles
Date: Fri, 11 Dec 2026 02:16:22 +0800
Message-Id: <20261210181625.434538-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The irq and preempt toggle hooks compute CALLER_ADDR1 / get_lock_parent_ip()
before the tracepoint or the irqsoff/preemptoff tracer can check whether it
is enabled. Where ftrace_return_address(n) is return_address(n) (arm64, arm,
riscv, s390, ...) that is a stack walk on every toggle, even with
current_tracer = nop.

On arm64 with FRAME_POINTER=y, IRQSOFF_TRACER=y and PREEMPT_TRACER=y
(tracer = nop), perf showed arch_stack_walk at 9-11% of cycles under
network and storage load, almost all from trace_hardirqs_on/off.

Patch 1 moves samples/bpf/lathist from kprobes on trace_preempt_on/off()
to the preemptirq tracepoints, since patches 2-3 skip those calls when
nothing consumes them.

Changes in v2:
- Fix issues from the Sashiko review: keep closing an open irqsoff/
  preemptoff section after the tracer stops, check the tracer type and
  each tracepoint direction, keep the lockdep rcu_is_watching() check.
- New patch 1 for samples/bpf/lathist.
- Link to v1: https://lore.kernel.org/lkml/20261210154505.50598-1-s921975628@gmail.com/

Yiwei Lin (3):
  samples/bpf: Attach lathist to the preemptirq tracepoints
  tracing: Skip CALLER_ADDR1 for untraced irq toggles
  tracing: Skip get_lock_parent_ip() for untraced preempt toggles

 include/linux/ftrace.h          |  8 +++--
 kernel/sched/core.c             |  8 +++--
 kernel/softirq.c                | 11 +++++--
 kernel/trace/trace.h            |  8 +++++
 kernel/trace/trace_irqsoff.c    | 36 ++++++++++++++++++-----
 kernel/trace/trace_preemptirq.c | 52 ++++++++++++++++++++++++++++-----
 samples/bpf/lathist_kern.c      |  8 ++---
 7 files changed, 105 insertions(+), 26 deletions(-)

-- 
2.34.1

