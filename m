Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654228;
	b=iVHLrcLuL/H32AKZ001Yf8s+zcqsTcm6JatyPqGh4I+RNm0H1A2NAah+DpmeqUWqgWJy
	 qn7Fgi4SeVl5iIfaLsix1UOsG1CyTgdneCIWnKGrnk/fitQ2d5dnjgaHYnD/pxSK6vM2n
	 lSa8KHed8MDnSqs+STFEymnD97EEXCfq+9gPT3kQ3CGgSzegGf4vSpcnu2tHK2Y4abiSB
	 h5ZjjmIGLYM3rnKj6MAVrbiLp0DXfos4pUEOXWOj8P3AYIMcPOFBbGHpq6b5wyagdGGar
	 JiBMe2dZl3lr/a5EEPiCDp2c7NTYSoFBEkOrLXJqPx0nlepytOAqdc1IVpiqO7vXfXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654228;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dl86M5HiDKSYkGWh/7L7WWpg2q+ymecHCYZqBmvPcPs=;
	b=a8iBY5zMm/pgDhwcEM/8fKIOtggkCGE9ocOFo3pd4JImWR4hYbSj/3zZ1Id06XkM2FLG
	 uPFrqiHiAMQcUysbTggJQ6sHSUMqQwDhggxgglZxTTb8wBYgxFjtpYjmNaPrDZoILSLpW
	 oN78yUewibgO9TfZDt4WQXnWBzzTmpWNRjouw/fDOZLHeXyhNwnhezLjwB1y4PgtCoM6T
	 6GLigIyW3pLcMchf/AyK9fOb4+8YvoZCjCQqhKTlQ+teAqpLKWP42aZZSJ1frZCYZnpOI
	 Yc5my0fT36xOYDP771SJ7aXPWQDAVpugqW9wcjntpaNp6u7fL6uU1PPwQTfbIAMYFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PTcUjVFu;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D147D606A322
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D147D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PTcUjVFu
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L3/9Guy1q9d4Cics3hsHp288gooqeoWt0n2hg/NTWMg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796654225; v=1; x=1797259025;
 b=PTcUjVFuRMkgPUwvfLxmeeX2HJuJctWTl1m9QgCuLCETuth4p/IJKgI+Bm95ZCNVDBtmxK5Z
 hw3usZHLUGKkb7I13TS96lNi+Hf5eUnDqmiQy9ccDc3rYQ9E4huee/oXKhQWPnCj6f8D1FWlmAb
 N6gAnAIivfPBChtZYd0K36ZI=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id acf5f40cbe0b7927;
	Mon, 07 Dec 2026 14:37:04 +0000
X-Mizu-Trace-ID: acf5f40cbe0b7927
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
Subject: [PATCH bpf-next v2 1/4] bpf: Log invalid flags and target fds for perf link_create
Date: Mon,  7 Dec 2026 22:36:31 +0800
Message-ID: <20261207143634.40150-2-leon.hwang@linux.dev>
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

BPF_LINK_CREATE rejects nonzero flags and invalid perf event fds
with -EINVAL and -EBADF, respectively.

Pass the link creation log to bpf_perf_link_attach() and report
which argument failed the check.

Don't pass the log to perf_event_set_bpf_prog() to avoid adding bpf_log()
callsites in kernel/events/core.c.

Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
---
 kernel/bpf/syscall.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index b9cd3d50dee5..f06260cf26ad 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -4548,7 +4548,8 @@ static const struct bpf_link_ops bpf_perf_link_lops = {
 	.show_fdinfo = bpf_perf_link_show_fdinfo,
 };
 
-static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
+static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+				struct bpf_verifier_log *log)
 {
 	struct bpf_link_primer link_primer;
 	struct bpf_perf_link *link;
@@ -4556,12 +4557,16 @@ static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *pro
 	struct file *perf_file;
 	int err;
 
-	if (attr->link_create.flags)
+	if (attr->link_create.flags) {
+		bpf_log(log, "flags must be zero.\n");
 		return -EINVAL;
+	}
 
 	perf_file = perf_event_get(attr->link_create.target_fd);
-	if (IS_ERR(perf_file))
+	if (IS_ERR(perf_file)) {
+		bpf_log(log, "Invalid target_fd.\n");
 		return PTR_ERR(perf_file);
+	}
 
 	link = kzalloc_obj(*link, GFP_USER);
 	if (!link) {
@@ -4594,7 +4599,8 @@ static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *pro
 	return err;
 }
 #else
-static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *prog)
+static int bpf_perf_link_attach(const union bpf_attr *attr, struct bpf_prog *prog,
+				struct bpf_verifier_log *log)
 {
 	return -EOPNOTSUPP;
 }
@@ -6224,11 +6230,11 @@ static int link_create(union bpf_attr *attr, bpfptr_t uattr, struct bpf_common_a
 #endif
 	case BPF_PROG_TYPE_PERF_EVENT:
 	case BPF_PROG_TYPE_TRACEPOINT:
-		ret = bpf_perf_link_attach(attr, prog);
+		ret = bpf_perf_link_attach(attr, prog, log);
 		break;
 	case BPF_PROG_TYPE_KPROBE:
 		if (attr->link_create.attach_type == BPF_PERF_EVENT)
-			ret = bpf_perf_link_attach(attr, prog);
+			ret = bpf_perf_link_attach(attr, prog, log);
 		else if (attr->link_create.attach_type == BPF_TRACE_KPROBE_MULTI ||
 			 attr->link_create.attach_type == BPF_TRACE_KPROBE_SESSION)
 			ret = bpf_kprobe_multi_link_attach(attr, prog);
-- 
2.55.0

