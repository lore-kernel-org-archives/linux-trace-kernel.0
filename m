Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654236;
	b=fdLSv6oi2wKGGqlvZsHUhW7OBR7beT1L+yixuGvJXj2o5jihCgprujZHBDh/A6n+UnSW
	 etBHxfxGZbxSGGBTZEgk4cqc/msRbXsNbzuhOCZHLrPiw/4PAY1ys3ANaVHZG9tmkk0qH
	 Rwni928WFgkavtrvTQRvCYiR6hubNo4T3OZEq0GC4TwdzWRMsZ8/y3qlKkjXF2/a4EZfs
	 Esvq341QZcE11OKGRzJyB5qU3Q5KwS03AtC9tqdVmFKzxwL3Tuwwj7m4rVIMwfPFzaSo1
	 Yqsa3r6cs/TjL0Pu+pF8afDi6f7mENMVqT1Lvs/JGPGfhfgp9sagJiy+Eop5HXA2hjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654236;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tVHhKDcUxM0iZyj0wHrjjJzDReXXjx2kRfyKCknZmZg=;
	b=q57YA83+TeeM1oQnRqHt5CzJkjjVG4QobuOAudUXmap0ZnKl1HMQJ8yyUXJmFai8jHXC
	 /OOPUbrs/SbYkU6Atui2krutuscb1oW+gGIq1gGhZepLHyvzVtB5yZaobWs71AHPjqBXX
	 I3fbArOgyUmVa0IJgbvP1DQve9wtDVOtnkNP9gytSWQvRjfPZq6dTvQe7cE8wQtzgBdZV
	 PWsaodswSLkhByPX5/xa55iqDrFVY7mBDFlVCIcFxTYo29AarwRu1h28FW1qaG9Mwjf+8
	 TIA4IbOJ5xu6ETGqC5+epSgHC9E53LD3mU2r5ZLS/gh3r3mjCG5STM53O+Y4c600GBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VbeuGYRw;
	arc=none smtp.remote-ip=95.215.58.89
Received: from mta1.migadu.com (out-89.mta1.migadu.com [95.215.58.89])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C394606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C394606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VbeuGYRw
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ae1i2b/FjMcxgt8lrr4pIBdHO+NssyaCXJauibxIcLo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654233; v=1; x=1797259033;
 b=VbeuGYRw/k0QTBSlllVAzYQ7vHI1UgQeWfxLFOfINnxiYzg4l3oDyOBc/+U6AwfKdLRFek+b
 AI5nchUTC2KByLTwhLU/gBky9V6gQazDb32teeDy3Lx6M9ARWyABixnkVbY5Yc6rG6vu2mkYhS4
 nvgE1bRUpIbCj5szVlJ1oTyE=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f1a35179fb792f66;
	Mon, 07 Dec 2026 14:37:12 +0000
X-Mizu-Trace-ID: f1a35179fb792f66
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
Subject: [PATCH bpf-next v2 2/4] bpf: Add log support for kprobe_multi link_create
Date: Mon,  7 Dec 2026 22:36:32 +0800
Message-ID: <20261207143634.40150-3-leon.hwang@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207143634.40150-1-leon.hwang@linux.dev>
References: <20261207143634.40150-1-leon.hwang@linux.dev>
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

BPF_LINK_CREATE returns -EFAULT for unreadable kprobe_multi target
or cookie arrays. It also returns -E2BIG for both too many probes
and an overlong symbol name.

Pass the link log through kprobe multi and session attachment.
Identify the failed check or unreadable array, and include the index
when reading a symbol pointer or name fails or the name is too long.

Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
---
 include/linux/trace_events.h |  6 ++--
 kernel/bpf/syscall.c         |  2 +-
 kernel/trace/bpf_trace.c     | 66 ++++++++++++++++++++++++++----------
 3 files changed, 53 insertions(+), 21 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index dff8a209875c..f435bb3cd866 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -795,7 +795,8 @@ int bpf_get_perf_event_info(const struct perf_event *event, u32 *prog_id,
 			    u32 *fd_type, const char **buf,
 			    u64 *probe_offset, u64 *probe_addr,
 			    unsigned long *missed);
-int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog);
+int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+				 struct bpf_verifier_log *log);
 int bpf_uprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog);
 int bpf_tracing_multi_attach(struct bpf_prog *prog, const union bpf_attr *attr,
 			     struct bpf_verifier_log *log);
@@ -847,7 +848,8 @@ static inline int bpf_get_perf_event_info(const struct perf_event *event,
 	return -EOPNOTSUPP;
 }
 static inline int
-bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
+bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+			     struct bpf_verifier_log *log)
 {
 	return -EOPNOTSUPP;
 }
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index f06260cf26ad..6102936a19d5 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -6237,7 +6237,7 @@ static int link_create(union bpf_attr *attr, bpfptr_t uattr, struct bpf_common_a
 			ret = bpf_perf_link_attach(attr, prog, log);
 		else if (attr->link_create.attach_type == BPF_TRACE_KPROBE_MULTI ||
 			 attr->link_create.attach_type == BPF_TRACE_KPROBE_SESSION)
-			ret = bpf_kprobe_multi_link_attach(attr, prog);
+			ret = bpf_kprobe_multi_link_attach(attr, prog, log);
 		else if (attr->link_create.attach_type == BPF_TRACE_UPROBE_MULTI ||
 			 attr->link_create.attach_type == BPF_TRACE_UPROBE_SESSION)
 			ret = bpf_uprobe_multi_link_attach(attr, prog);
diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..f57e0bece782 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -2395,7 +2395,8 @@ static unsigned long ftrace_get_entry_ip(unsigned long fentry_ip)
 	return ip ? : fentry_ip;
 }
 
-static int copy_user_syms(struct user_syms *us, unsigned long __user *usyms, u32 cnt)
+static int copy_user_syms(struct user_syms *us, unsigned long __user *usyms, u32 cnt,
+			  struct bpf_verifier_log *log)
 {
 	unsigned long __user usymbol;
 	const char **syms = NULL;
@@ -2403,8 +2404,10 @@ static int copy_user_syms(struct user_syms *us, unsigned long __user *usyms, u32
 	int err = -ENOMEM;
 	unsigned int i;
 
-	if (!access_ok(usyms, cnt * sizeof(*usyms)))
+	if (!access_ok(usyms, cnt * sizeof(*usyms))) {
+		bpf_log(log, "Symbols access check failed.\n");
 		return -EFAULT;
+	}
 
 	syms = kvmalloc_objs(*syms, cnt);
 	if (!syms)
@@ -2416,14 +2419,20 @@ static int copy_user_syms(struct user_syms *us, unsigned long __user *usyms, u32
 
 	for (p = buf, i = 0; i < cnt; i++) {
 		if (get_user(usymbol, usyms + i)) {
+			bpf_log(log, "Read syms[%u] pointer failed.\n", i);
 			err = -EFAULT;
 			goto error;
 		}
 		err = strncpy_from_user(p, (const char __user *) usymbol, KSYM_NAME_LEN);
-		if (err == KSYM_NAME_LEN)
+		if (err == KSYM_NAME_LEN) {
+			bpf_log(log, "Syms[%u] is too long.\n", i);
 			err = -E2BIG;
-		if (err < 0)
 			goto error;
+		}
+		if (err < 0) {
+			bpf_log(log, "Copy syms[%u] name failed.\n", i);
+			goto error;
+		}
 		syms[i] = p;
 		p += err + 1;
 	}
@@ -2804,7 +2813,8 @@ static int addrs_check_error_injection_list(unsigned long *addrs, u32 cnt)
 	return 0;
 }
 
-int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
+int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+				 struct bpf_verifier_log *log)
 {
 	struct bpf_kprobe_multi_link *link = NULL;
 	struct bpf_link_primer link_primer;
@@ -2816,38 +2826,53 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	void __user *usyms;
 	int err;
 
-	/* no support for 32bit archs yet */
-	if (sizeof(u64) != sizeof(void *))
+	if (sizeof(u64) != sizeof(void *)) {
+		bpf_log(log, "No support for 32bit archs yet.\n");
 		return -EOPNOTSUPP;
+	}
 
-	if (attr->link_create.flags)
+	if (attr->link_create.flags) {
+		bpf_log(log, "flags must be zero.\n");
 		return -EINVAL;
+	}
 
-	if (!is_kprobe_multi(prog))
+	if (!is_kprobe_multi(prog)) {
+		bpf_log(log, "expected_attach_type must be kprobe_multi or kprobe_session.\n");
 		return -EINVAL;
+	}
 
-	/* kprobe_multi is not allowed to be sleepable. */
-	if (prog->sleepable)
+	if (prog->sleepable) {
+		bpf_log(log, "Sleepable prog is not allowed.\n");
 		return -EINVAL;
+	}
 
-	/* Writing to context is not allowed for kprobes. */
-	if (prog->aux->kprobe_write_ctx)
+	if (prog->aux->kprobe_write_ctx) {
+		bpf_log(log, "Writing to context is not allowed.\n");
 		return -EINVAL;
+	}
 
 	flags = attr->link_create.kprobe_multi.flags;
-	if (flags & ~BPF_F_KPROBE_MULTI_RETURN)
+	if (flags & ~BPF_F_KPROBE_MULTI_RETURN) {
+		bpf_log(log, "Invalid kprobe_multi.flags.\n");
 		return -EINVAL;
+	}
 
 	uaddrs = u64_to_user_ptr(attr->link_create.kprobe_multi.addrs);
 	usyms = u64_to_user_ptr(attr->link_create.kprobe_multi.syms);
-	if (!!uaddrs == !!usyms)
+	if (!!uaddrs == !!usyms) {
+		bpf_log(log,
+			"Exactly one of kprobe_multi.addrs and kprobe_multi.syms must be set.\n");
 		return -EINVAL;
+	}
 
 	cnt = attr->link_create.kprobe_multi.cnt;
 	if (!cnt)
 		return -EINVAL;
-	if (cnt > MAX_KPROBE_MULTI_CNT)
+	if (cnt > MAX_KPROBE_MULTI_CNT) {
+		bpf_log(log, "kprobe_multi.cnt %u is larger than limit %u.\n",
+			cnt, MAX_KPROBE_MULTI_CNT);
 		return -E2BIG;
+	}
 
 	size = cnt * sizeof(*addrs);
 	addrs = kvmalloc_objs(*addrs, cnt);
@@ -2862,6 +2887,7 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 			goto error;
 		}
 		if (copy_from_user(cookies, ucookies, size)) {
+			bpf_log(log, "Read cookies failed.\n");
 			err = -EFAULT;
 			goto error;
 		}
@@ -2869,6 +2895,7 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 
 	if (uaddrs) {
 		if (copy_from_user(addrs, uaddrs, size)) {
+			bpf_log(log, "Read addrs failed.\n");
 			err = -EFAULT;
 			goto error;
 		}
@@ -2878,7 +2905,7 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 		};
 		struct user_syms us;
 
-		err = copy_user_syms(&us, usyms, cnt);
+		err = copy_user_syms(&us, usyms, cnt, log);
 		if (err)
 			goto error;
 
@@ -2895,6 +2922,7 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	}
 
 	if (prog->kprobe_override && addrs_check_error_injection_list(addrs, cnt)) {
+		bpf_log(log, "All kprobe override targets must be on the error injection list.\n");
 		err = -EINVAL;
 		goto error;
 	}
@@ -2960,8 +2988,10 @@ int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *pr
 	return err;
 }
 #else /* !CONFIG_FPROBE */
-int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
+int bpf_kprobe_multi_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+				 struct bpf_verifier_log *log)
 {
+	bpf_log(log, "This kernel does not support fprobe.\n");
 	return -EOPNOTSUPP;
 }
 static u64 bpf_kprobe_multi_cookie(struct bpf_run_ctx *ctx)
-- 
2.55.0

