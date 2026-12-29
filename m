Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563399;
	b=QpW13JMtZ4L8jarGU/flCwtcRR1PsOBQ0D5JfxqlGYRhDicAMBoV5NdrqswzfZnZpQir
	 1aRBQHSBQF44I7NgPhBPMGCB76fIONN8YLJQC1Dlt3LIE7p5Ofmnyc0t6CFs0VWF92j2n
	 Guf1joMckycmm3oOeJOQd7vyNpPLF1nkElR1q+8sOkhzMagpDL2sX/8ZHqB6RKvS33+o4
	 PQabyb06aAbQ8yb4q1V9KqgXX68mnxwLnEn06gTih/nrbQgV78gWGrrrTAv16f4YSdYI7
	 1ousE0vpc/YBi0PRkZjGM3cKcbFIQWR6hJiZD5HGNSug1wNCUQ9PoOmUwY3FSvAAcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ABHvwQjMBlhsIsxYcLv7/nmGSif5ahmxV92roP6/h78=;
	b=dzle64glgf92c8nawD86dhD7ZeWFSjWoSXyIBQbjiCCsMFhMH2I5fACNeNcqBtgoxc4m
	 L1oaG/sdbwvC5ml1yy77S+xAhA4B5XDfbrcqQpBT9gKv5ad/fwnJmqX1Gz6yqVPDWJFBj
	 vab5SnSDVWtXygFr8EAStX9r5roffAHSMC1H6QHcjMTnkoKoQ5Ms9PITL57Fq2ZjKbBUS
	 eO2P6h2sBNY/esq2kBb2kmlklesPy0G8z7kuTpNaS5BpkKBNQhAs+XQ82npD3eK0Ko7sZ
	 +FbPjRFTwb6t704pBjq3MbscDD5bQrvy/9Rx0uITCGn/IJkUHZUyGlRb06pGUTjaPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqQNQ7Q+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9A1606A690;
	Tue, 29 Dec 2026 16:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqQNQ7Q+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639551F000DA;
	Tue, 29 Dec 2026 16:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563399;
	bh=ABHvwQjMBlhsIsxYcLv7/nmGSif5ahmxV92roP6/h78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mqQNQ7Q+jUrhS8wwowZxDhSTxI1twcFlJnyshy1bbDnvnDWsfY0VyllS2gLtErtsQ
	 A/CFtN4XmDQGpKPcwDtf3do2ndlO6QefQqel98xd9s142QWclr+mcE4Xhankr4NXn5
	 8bOaW89F5IICV8yKjVx5W9vZaWu+7RIbfU4Xllk8/GAfWkR9zEH8XquSKp9jJKcbfM
	 HnOsh7D9/ClANYhoqzz5lbp7k+/mFSZ9dlpeQJj96aDcs1vrmUDDJjNHbdK4ed4AMO
	 k+bFXHbOcDPpfn1QU/PENAz+4QX0iNWx0wVkLWtOCH2xSElysDEDDZ3Q+26Ya8drZn
	 EZC7b66l59b+Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 13/26] fprobe: Pin owning modules in register_fprobe_syms()
Date: Wed, 30 Dec 2026 01:56:34 +0900
Message-ID: <20261229155540.78182-14-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Unlike register_fprobe(), register_fprobe_syms() passed resolved symbol
addresses to register_fprobe_ips() without taking references on the
owning modules, leaving a race with concurrent module unloading.

Pre-allocate mods[] before lookup, pin owning live modules under RCU
(skipping coming modules) around register_fprobe_ips(), and release the
references afterward.

Fixes: cad9931f64dc ("fprobe: Add ftrace based probe APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/fprobe.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 29b1780719eb..9ff666255f91 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1143,19 +1143,41 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
  */
 int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
 {
-	unsigned long *addrs;
-	int ret;
+	struct module **mods __free(kfree) = NULL;
+	unsigned long *addrs __free(kfree) = NULL;
+	int i, ret;
 
 	if (!fp || !syms || num <= 0)
 		return -EINVAL;
 
+	mods = kzalloc_objs(*mods, num);
+	if (!mods)
+		return -ENOMEM;
+
 	addrs = get_ftrace_locations(syms, num);
 	if (IS_ERR(addrs))
 		return PTR_ERR(addrs);
 
-	ret = register_fprobe_ips(fp, addrs, num);
+	/* Pin owning modules so they cannot unload before registration completes. */
+	ret = 0;
+	scoped_guard(rcu) {
+		for (i = 0; i < num; i++) {
+			struct module *mod = __module_text_address(addrs[i]);
 
-	kfree(addrs);
+			if (mod && (module_is_coming(mod) || !try_module_get(mod))) {
+				ret = -ENOENT;
+				break;
+			}
+			mods[i] = mod;
+		}
+	}
+
+	if (!ret)
+		ret = register_fprobe_ips(fp, addrs, num);
+	for (i = 0; i < num; i++) {
+		if (mods[i])
+			module_put(mods[i]);
+	}
 
 	return ret;
 }
-- 
2.53.0

