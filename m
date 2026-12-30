Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644976;
	b=FkPFOCNfUFuNsA77Pselwrlajd9Rd/MKPMN0ODF0RNFJHda6DQ4W46sCERUH66adwu1J
	 GnPCZNzAMNNCwGLB0Dk4S45EbQXM93yg6zrjcY+s2uuJ7DA3FXC69MP1G3dI+sPlLKbDy
	 e2IIUqzu+8nM4NYBHAbdhwVEGkps2ej+AsRtwgAAzphJ1dmRs9VlN8HWrzy07Lemp8tM9
	 bzPJilVrAuHR5xAu5jXoPrzkWsDuhy1gQzftxTKPpiydLakrBk4VVgw6mCeEe/soYZOMq
	 BeA7vMS2nRlxnp8qSpQ0tdm8Fg4omBi/h+gOoYgQEE4S8s0DpHrnCCc/BzZV8l2Rviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=leYqqUrddlEd/TT7UsC1NDNzgKWh3ulhsSClR5KjZZE=;
	b=J1+y1Ajsm/lQdlaoM3Zz/Bk343tWazMpneDIU4AlwLpqIgz87f+Odvqr/iBCVczJHdGc
	 1prqT7JZIspvgOmrcRkGP/9VY8uoZqpiWPn2I9RkJ3nwgU8KmyjRFjW+Y+Z/XpFZ98tPl
	 O7q0YvWsv1aRvReoGtJ6ZFyC2V9q0WVpHUOIEccjTX5knkfIK9WKJ6E7eU41W8BnVL+Ed
	 ghzsKCqseDlStYgi3Qm+7iVyEkC1cfTHiy/5DmoyZDWHpBGoM99Sypf3gIdIZf4I/+8Bw
	 vwPCiTrs/Vf+Tp5VmhzHWDGEvnRPvKx0L+NwXKOXyqNpjJCzZr0CfQFe95pp75NOsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDALGy7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2627606A684;
	Wed, 30 Dec 2026 15:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDALGy7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7826C1F00AC4;
	Wed, 30 Dec 2026 15:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644976;
	bh=leYqqUrddlEd/TT7UsC1NDNzgKWh3ulhsSClR5KjZZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XDALGy7kT8rlrqLn15T8be6/VcuZ3fme0vWJPhM0q0ZSNwxDjQpbqNoHuMzrJT8/M
	 PBrKVRefZLeT+VVUjojZp9hFfMpHQ1NDQsIWS56EeRjlxPnTqAzbQhPIUS9W56hpy9
	 6pKkMrLspTNOq73wtsxTbRTLMbMskt64Swo2K50cgPQQm6q6rNk9ye+7myECntJNri
	 NyniCTFCKaGLkLJYUdsaJ84nxHgcUqrCoUIrQeesxXxovAKR9hKld+hIWzKBAAQf1w
	 8MX5J8LWbIa3NqTh8jaer+F1HPYDnxVg9yBMMz9Q6JEutpzfkh1Yd3mTyIaHbJSqjC
	 On7tGVCtszo+w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 13/26] fprobe: Pin owning modules in register_fprobe_syms()
Date: Thu, 31 Dec 2026 00:36:12 +0900
Message-ID: <20261230150245.82233-14-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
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
(rejecting non-live modules with -ENOENT) around register_fprobe_ips(),
and release the references afterward.

Fixes: cad9931f64dc ("fprobe: Add ftrace based probe APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Check READ_ONCE(mod->state) != MODULE_STATE_LIVE to avoid pinning
   MODULE_STATE_UNFORMED modules, and clarify the commit description.

 kernel/trace/fprobe.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index 29b1780719eb..e32410724a99 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1143,19 +1143,42 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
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
+			if (mod && (READ_ONCE(mod->state) != MODULE_STATE_LIVE ||
+				    !try_module_get(mod))) {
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

