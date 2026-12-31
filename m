Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720813;
	b=FEo2KZuhan7Mg83SCSAPBErQDAUkxjkchVfg8MVotZwEw/s5syziOqwbXN2pPfIYoBS6
	 HstUkhvwfsz5RZXaqD8Bl2QOKitw1w/IgLSZ+bANLGQ4l0uOTp2f4snKHfA2NDkuA7zOY
	 xnW7i3WCZk1CXCJ6zEwwxrTzO1dhxmJAmTafAu1TVUg0OlByGz/y9SM2rG+YjR4t/S/Tl
	 JrsKeMNwlkMt/K+yiquW/3Q6gdMeoSh2pBaIprN/v7TYZ0d+EiFq3XIhY7rCUTdq2wyRp
	 upJek1+xJlfrzpkVvRSS7A5erQoVfTgY/fEBmvAk9dVI56RmP2yfUQcsz8PrWoB1uqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C/KZdqdMjrxCnBMXasgNd+XcQnZ0/+6WcarRlQzi+qw=;
	b=XGtyRor6pa8Hu1zvziKQXx6qehsB9YA+aMe2oDtA6+J1YlTnseyoXG0+RhUuKcKbGD2r
	 jTz6nWrlYFQrC3nmfVMEkfrLLLRTqbCAWsKk/cA/PQpyMoG3SK4EOUET8DQFmFAElNyGF
	 QeyvOEzI11bUnNUi9j1/Hg228TrXJsoBVMZfmh/ymnE2Hze0h+SD1Tit5A4hAmNzNVwtj
	 LJshL46T0PR+w3Lt3LGnjP/bi84yaqKNoRQV/6FGX5nElZO7zbVwyhKlWS4vga0sBmM79
	 KUcdE1L8+XMb1aKpXkIOKxe9lwI+RLbcsQJ7N9RuqZjKn9ikVGJHb06LBw8ympIxRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX69I98E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF64606A31F;
	Thu, 31 Dec 2026 12:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RX69I98E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82641F000DB;
	Thu, 31 Dec 2026 12:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720813;
	bh=C/KZdqdMjrxCnBMXasgNd+XcQnZ0/+6WcarRlQzi+qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RX69I98EdR+ST8vKrBpsq8Dtg2e0oFbtfbgUpSBoIhHTBlrcgYQ5grKG4BtIt3fjU
	 WCiDKkycwFAqUPIJsB+X1wn7Hngg+ST4NS+1GDa8ogU29WrBLAp3vQnC0x4vomXy+A
	 1cpISfNxSJtKDB1Qw59lQKWZYkbEqlAm5Sak+fTigqb916jTRTLfPgDg0/0pcEifd/
	 L3o0sS35zc16lZhcvMdb+kx5eMqnDlhHrzMXAtLJuPLEN65GucUPRThetzshd+7n06
	 s99q23aasSQkhui2sJ3lVay+W55ZMu5uIwza10JOPAKXj+/O4RLqhVHY1UcY3rwOnE
	 t2+slv4MIrYjw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 13/26] fprobe: Pin owning modules in register_fprobe_syms()
Date: Thu, 31 Dec 2026 21:40:06 +0900
Message-ID: <20261231121228.93954-14-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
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

Pre-allocate mods[] before lookup, pin owning live non-init modules
under RCU (rejecting non-live, init-text, or vanished module addresses
with -ENOENT), re-verify resolved addresses when any module was pinned
to close the lookup-to-pin address-reuse window, and release module
references after register_fprobe_ips().

Fixes: cad9931f64dc ("fprobe: Add ftrace based probe APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Require within_module_core() (rejecting init text) and
   core_kernel_text() for unowned addresses under RCU, and re-verify
   resolved addresses via ftrace_lookup_symbols() after pinning modules.

Changes in v2:
 - Check READ_ONCE(mod->state) != MODULE_STATE_LIVE to avoid pinning
   MODULE_STATE_UNFORMED modules, and clarify the commit description.

 kernel/trace/fprobe.c | 57 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
index f0db25f70565..4b57fd7f6dbe 100644
--- a/kernel/trace/fprobe.c
+++ b/kernel/trace/fprobe.c
@@ -1144,19 +1144,68 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
  */
 int register_fprobe_syms(struct fprobe *fp, const char **syms, int num)
 {
-	unsigned long *addrs;
-	int ret;
+	struct module **mods __free(kfree) = NULL;
+	unsigned long *addrs __free(kfree) = NULL;
+	unsigned long *verify_addrs __free(kfree) = NULL;
+	bool has_mod = false;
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
+	/*
+	 * Pin owning live modules so they cannot unload before registration
+	 * completes, and reject init text or vanished module addresses.
+	 */
+	ret = 0;
+	scoped_guard(rcu) {
+		for (i = 0; i < num; i++) {
+			struct module *mod = __module_text_address(addrs[i]);
+
+			if (mod) {
+				if (READ_ONCE(mod->state) != MODULE_STATE_LIVE ||
+				    !within_module_core(addrs[i], mod) ||
+				    !try_module_get(mod)) {
+					ret = -ENOENT;
+					break;
+				}
+				mods[i] = mod;
+				has_mod = true;
+			} else if (!core_kernel_text(addrs[i])) {
+				ret = -ENOENT;
+				break;
+			}
+		}
+	}
 
-	kfree(addrs);
+	/*
+	 * Re-verify resolved addresses after pinning modules to close any
+	 * module-unload/reload address-reuse window after lookup.
+	 */
+	if (!ret && has_mod) {
+		verify_addrs = kzalloc_objs(*verify_addrs, num);
+		if (!verify_addrs) {
+			ret = -ENOMEM;
+		} else if (ftrace_lookup_symbols(syms, num, verify_addrs) ||
+			   memcmp(addrs, verify_addrs, num * sizeof(*addrs))) {
+			ret = -ENOENT;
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

