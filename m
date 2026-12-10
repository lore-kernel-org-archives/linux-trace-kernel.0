Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926609;
	b=KsvXOnf/Xl3f/qQZQfrhfOoNLMHS0mQNCCXDWss3HSrYHKDwFe8tSSB67d35Mk8gCN0/
	 Jwi9Jmt0CGv0atBF1JHkuck3ENLrN3QBt3EnMaY92XCgpsmyb7MAhAoG6gV+0RqIHeoHd
	 yE2wAEAjRu8mKx1oj2kHNqkVrFR629DDoMeiVpBtYHnN8GdnOBz2gpq6vWbv6kAINC6RP
	 ty8IKhBM3Fhi13CZ5/kckeImhRkIC7+wGVAbjF5buDKNgKlfgBoztVFXtsT0vTsFMrNWs
	 VWgvZQRlqlmTbJGk4/wGJj44EW+NAE8PnSmhh/ZxzQOitV5S3eb+t8MLE6JgGgwLxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
	b=QoN5gkMp0gspVi4soZ2BEUjKkwkFFY1hXn/FWw1T7rJXAC2ALYcEnhYaes1dLXL4vXfO
	 96M3GrqvmTNREobPRaZAH4aeVXi/heC35UsEdKIivCMjzaA72bzTNorz3gCsviMw1xjTL
	 2I/TbMHm4p3IiOzA+TK/b6yO9c61d72tA3eU26gYODmVLC+0eq2oyVGQNe8SvOQg18I82
	 4AMVDt8sNE6ESgy0qTx6GoM6aW/JgJVp1kd7bJ2JcuCfaM/0rvPc4FfadksMivq01hI+i
	 ia2p+9DEIW4BF1WNo3yqb50V7BfLCdC7wmU+ESz2p7XaW1gXHmx+pDbq0uwTNoatsIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C66C606A687
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C66C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZdE9TMp
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1654749b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926604; x=1797531404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=vZdE9TMpInNg1r0zoq+rwEC90BO7pmeBfTWnPz2wc88paBEFD+DvZtJaz02P1Dame9
         rq18mvqJUcujPY4e3+2cCmg3oO/T1Z8Hz0qrQTFvXaadA/04U9y4bKowrsRJrRXnokGS
         FCT0YLjG4jQ6E0tzxYJAXFteBtcnXBuPdBegsek66zz5Jq4xCajpxY+ZHRHpmekTkiYU
         Y3o5i/FkZX+dQAsGoy1Gq7LDnQtyqQdZgcThE8JP3RTwX8JkVo5qj9LvSA6kBEOAkh2I
         QJ2CGUzDlz435h8/Q9N3PqeqIUfd0pfAqXf3WvagftHln+tnmGTrJK+lyOAD95IKryQB
         OOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926604; x=1797531404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIJjUvpkpw/7uJLMeF3dUZuv+COMKL1e3bhHABuhokw=;
        b=RJTpyqsY9pVZzBODQitzY4e5k5vFYNPRwa0kmNU5Uy8D2zG0vjGeM2KzTuPTLw3ITA
         WQfcr/lmSZRQDZnqntLJYh+GIfXWBilYHlrYyvRMqLihYYwc0zh+Wyiu6BlnhSEVMkK3
         2g6HlpDM0iSUGarYNkHdLVtoFT9DziHMcLSMhKF+rDsQKBEz0lzUOb9XGOPiRKGGGrg0
         kqiDLCDSaPXbBff4N8XxhpRq6uH7SmRB3Otcj96a6iooTXRQ7+xUbwjqg9ms6Gw/1WLE
         uuXe8PSDL27vwCw89RXjqcLtPz8Px5eQA+91rJi+VotyWsD90GiKtN+ONDKBMXkNykhf
         Kz1g==
X-Forwarded-Encrypted: i=1; AL+hErFOptmDvIZOJ2vHcK10oZcZNOCveDd0Bbs/DUYK7+kRrPa6AuRplxGd3joBGyZ4D0xazGAejnTn5eLy4xHq3l+0qkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCCLve5IapJOrThQuVtnBDjMgb/RoAGHXJgrHgpffZvd+QjoxM
	TXvNr6owKi8emfzOBEGVDnJgHcWKEAe3afKsZbTIhQlfsFPJRyqWElH8
X-Gm-Gg: AZFdTZePoRe3iiXBSDTQgj2SNUFkSLFaMpfr3NzEwSkQAXNIAZtjP19qMCQhNLR6Aq3
	660YPaPpGKObndGvq9w1+70FRB2nDHzLQKkBRBLTxs+i+HvLVxDUl/TSPYnoMYh6A1ilr1KZAWX
	irtFKxMXOTvcvL4TtYOxPY29oVz+r7EgS8VIWb3psp0X0A5JasQF/qMGkp2LP95ysT11cIbco6C
	puMDl232SZgl5vHuwVgEVfEiyJCajulMM1h3f5KWvE1/ZT+vOwrk8cfCcRKBnMRagUc9IpBe7Sb
	LxFX62yJR8CiVkRj14RwTy3JtT4pKOZJcr5EQwq//soS0BLm3wuEXkxvanPJzpsmqSCQIhkF+h9
	DKBq09yR5mfvpCJfUlPiAQhkKHmp9xg0xRs+rhtfw9IvOmY+WPLqYyhwnjA9Z6Byap+R0ncU9b2
	jOU8aKuflabU2wLIcuxHa+FWk2Jz1APuH7SWf07qrgjFFI1fWrmYCMmwWkkefGuFx8nHavOXazm
	b3VCrpZOi1S8FuWNWj+sOYc8C2nySkY1BqZwaZXTahRrNDe3gJvF3Kc5VWBJVgYTD48Dd4q5foQ
	8syjnIK9Q/PbsR78DqnUp0vsMr7I1PkpULS+SkZlpwxsDrV+24USdMaQuFLmH7lNNjQ3J8ucc59
	SWfi0pTG4XpYPNGJASHB2CVHf9Jlfltetc6MPaPMsx96SO/Fvpc1W
X-Received: by 2002:a05:6a00:e8e:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8e7c6112dd5mr380811b3a.46.1796926603636;
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-b2f0-1113-6111-8582-7f9b.dynamic-ip6.hinet.net. [2001:b011:2019:b2f0:1113:6111:8582:7f9b])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc95fe64sm4357915b3a.51.2026.12.10.10.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:16:43 -0800 (PST)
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
Subject: [PATCH v2 1/3] samples/bpf: Attach lathist to the preemptirq tracepoints
Date: Fri, 11 Dec 2026 02:16:23 +0800
Message-Id: <20261210181625.434538-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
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

lathist uses kprobes on trace_preempt_off() and trace_preempt_on(). A
following change skips those calls when no tracepoint or tracer needs
them, so the kprobes would stop firing.

Use the preempt_disable and preempt_enable tracepoints instead. They fire
from the same functions, and attaching to them keeps those calls enabled.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 samples/bpf/lathist_kern.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/samples/bpf/lathist_kern.c b/samples/bpf/lathist_kern.c
index 4adfcbbe6ef4c..4c5f25e5a5bf3 100644
--- a/samples/bpf/lathist_kern.c
+++ b/samples/bpf/lathist_kern.c
@@ -25,8 +25,8 @@ struct {
 	__uint(max_entries, MAX_CPU);
 } my_map SEC(".maps");
 
-SEC("kprobe/trace_preempt_off")
-int bpf_prog1(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_disable")
+int bpf_prog1(void *ctx)
 {
 	int cpu = bpf_get_smp_processor_id();
 	u64 *ts = bpf_map_lookup_elem(&my_map, &cpu);
@@ -68,8 +68,8 @@ struct {
 	__uint(max_entries, MAX_CPU * MAX_ENTRIES);
 } my_lat SEC(".maps");
 
-SEC("kprobe/trace_preempt_on")
-int bpf_prog2(struct pt_regs *ctx)
+SEC("tracepoint/preemptirq/preempt_enable")
+int bpf_prog2(void *ctx)
 {
 	u64 *ts, cur_ts, delta;
 	int key, cpu;
-- 
2.34.1

