Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917522;
	b=28qtSdqxpctwb6+rL4frn8gTUiWVpIAvKlNe0jdx5dhJDyiTlZ50yKcZeIf6VDgtudW0
	 0N4Ddlyyl1IJFgEwJzwjgjZjr9/5h2pgkdTvUEkfD2yw119Yj1J8Smmp1vLy9mje5G8Q/
	 nnm26+xC5TAyrNjLKHdcSkco1rgkVPYqcFCUXDOnmaR12YYyYtrSvAYypFfcf9SxpecC0
	 GBxqSuM9gzcvTem8E1KEhgUpRB3a4DHmThezMtEcJ1s7Sk+fI6jrojBSqanngue5SmRDT
	 HZoJ2nR/AWBHIMf+c0pY34Y1pKCSr/y5qyV6TdN+PXP3Ay3HZJ8FHyGuuxURwIBynOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
	b=hlZ9SuknIwlqxUjLQUWv6ohWug+UW+xzj3cBiPlqupw3M5gOc92D6moXFtxs8pQ9mY/t
	 qBXVvAQkhpxrg8AGbF/TITGRAIQv0f3zufAyKMSdLa1ujH3hCt3++7adPblj5Bz0Q1KPX
	 e24LfW/jtyAaPz4+mOD7b4hNc7lk9AE2y3YBEsMkFdlguq0SBtz8lIkPz+bsKFNJJyfyO
	 Qw/VFRCRaPSA+HqI5IIA4Jhcbb2D6e1h+zLq4GRBUCiFc7oKxL9HutJcRFfvTF7og2D1C
	 Q/0AoOqxTyLgHLqydCHGFKvSkCzYIIncYYIWrVgN1CYSJrYAtGf20nDpfI3s8Upz/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUpYqB9R;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FC5606A329
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94FC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LUpYqB9R
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so16046445ad.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917521; x=1797522321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
        b=LUpYqB9RERL3dX/tw50Kn9gnquPLIWEdLYXqI5m/feOLtjuHADEyTO6urIYY9BdEtj
         gl5WhkfIrP1CFAezPo7kQ7+CMCu0w6J/AgTy6FLBRk2Rq9eLSbPsEFFniu3K4VajHJxs
         /hOJs5mX5Jy+mGK7QtP2sf6zGRTzXz7hykL3C2sRLi1Tk2A/GdSZZmAD3h4YYkvT3u5c
         jwqfXR5sK3nLVDhfBQvHPDk+jNfQdoTliN+H/Q+TlrU0TlQ3JlcMW/L8mF0igaRWW2qK
         U1wF0c7IMD5UR27f7VDLcckq0Y5NXcGx1p5x80CJIVW9/7dvL0EAevi/PYsjTghH1n0l
         jlQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917521; x=1797522321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWAf9y8ag0qj/+197wZD2+2RuiXn0J6bs5lgvA+I2f0=;
        b=rP0M0J7vhkVZRSLt7c1dsfaQHLdASznIHqekyax87OzGjbAY2CXkqPgIjlP84ePYmz
         H7YXqyNcHuFCdMaLJN8H+HdVJ0gN4jkb7wyGbkwbouqJjsFfsEdKB5Yp7eB8KefNI/sj
         gbKkQ/2ALMH8txWUOcUAx7MgCJy9C0qHFDLkYjYoLitd0ku3ZIpg3a7CLjo6KLO6vr/f
         0slEd0Xqxeux9wRNweTOrH/pV471t+0QAJXUWnsBs7bqvGUZtyl1kZQOQ/alBnsF+wKG
         oTnqbQDoYi/cPBxqXCORs+RKieYRLABi/aw4/fyiuIF3ApsE7lkFBxduBDahR3Gxr6d6
         tzBA==
X-Forwarded-Encrypted: i=1; AL+hErFqgbtxd9zrvIshngXS4jibh5vzsSWWY6azWFzzxQxfih3zzDjUF0AvtHf2sUtAly8SAKvBNxOhUEV6kw8lQrwpppc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2XWzn2anIbMsCUNC6dWPJppNLyjTk5CmxmRXBqis9g+vuqCYA
	htkMmp3aO9ky+HaagHiPHIibLwAIhXeyeKhN7x9ACSlx+22YpIhA/CBP
X-Gm-Gg: AZFdTZf5LYobhu4oet2pKWh+tpPuSv6si3ecAlyVibVDFeQiygQQGHN3wFjlhtcbweo
	nNEVnT8PPTmhn7UwDuGCHf7Rwr4g8fz+Cz3K91adWiUCNe5JGd83anl8T1gQji9QU9GXqcizEnv
	gC71FxE11pAmpg3mJlheGIT5P5eiHiy/+qonALfqp6DIsXJLTumWX7IOf4rAS1Itgm/BRkxuvHy
	2aQdlFUmYlbrXZbhFjW5TwLogKcgmf4rpIomiAHLcgKMvdjALF6Ted/TpSxK+iVejz0zxUdGDvT
	0uLUB/I8cioEHyu5PqX1OKmZLjQBpAYmMBq3Psaf7WWHdIwnClbXN6aA/jDFfKjBjlviEIYupBS
	7LQxLP2EbnORqZZo5PzsQ/FNmcy7NCsXvBH/024xPsm7i7Lq9Cx2lfQ4CIXMaLPbHeKfODe4tVp
	6CUN856/LjMdRhkrH25euBnHHZuGbGHM0lQChWtdBmw9IxxbIKSqFXj5UXUTFyvxfqqAljV8I8s
	723Bt2cT6M+fI86GOJOQ25nXt58ViFGzbXWT9Y6BFZdzr92P+vH8WTUDCNzEjfr5pKgzBZpmpRI
	AlDw641u/O3VYeNurbO1JJortzxrkC1fkbtWRxYK7dGv1wh4gTxM+6ntuIzBCztxMVOfrwTB/Mu
	3OMFjegr/KYQaqWhZ8P4V9xTkl0qdCt5F2khUEcP0f7o=
X-Received: by 2002:a17:903:190d:b0:2e9:3dd0:c7d with SMTP id d9443c01a7336-2f42c427199mr70796425ad.20.1796917520758;
        Thu, 10 Dec 2026 07:45:20 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c4e59sm43375905ad.30.2026.12.10.07.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:45:20 -0800 (PST)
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
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yiwei Lin <s921975628@gmail.com>
Subject: [PATCH 0/2] tracing: skip CALLER_ADDR lookups when no irq/preempt toggle consumer
Date: Thu, 10 Dec 2026 23:45:03 +0800
Message-Id: <20261210154505.50598-1-s921975628@gmail.com>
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
as call arguments before the tracepoint or the irqsoff/preemptoff tracer can
check whether it is enabled. On architectures where ftrace_return_address(n)
is return_address(n) (arm64, arm, riscv, s390, ...) that is a stack walk on
every IRQ or preempt toggle, even with current_tracer = nop.

On arm64 with FRAME_POINTER=y, IRQSOFF_TRACER=y and PREEMPT_TRACER=y
(tracer = nop), perf showed arch_stack_walk at 10.9% of cycles under iperf3
loopback and 8.7% under fio, almost all from trace_hardirqs_on/off via
return_address.

Patch 1 guards the irq_enable/irq_disable tracepoint and the irqsoff tracer
with one check and evaluates CALLER_ADDR1 once inside it. Patch 2 does the
same for the preempt toggle callers in kernel/sched/core.c and
kernel/softirq.c.

Yiwei Lin (2):
  tracing: evaluate CALLER_ADDR1 only when an irq toggle consumer is
    enabled
  tracing: compute get_lock_parent_ip() only when a preempt toggle
    consumer is enabled

 include/linux/ftrace.h          |  6 +++--
 kernel/sched/core.c             |  8 +++++--
 kernel/softirq.c                |  5 ++--
 kernel/trace/trace.h            | 13 ++++++++++
 kernel/trace/trace_irqsoff.c    | 16 ++++++-------
 kernel/trace/trace_preemptirq.c | 42 ++++++++++++++++++++++++++-------
 6 files changed, 68 insertions(+), 22 deletions(-)

-- 
2.34.1

