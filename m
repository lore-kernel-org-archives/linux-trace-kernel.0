Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617205;
	b=RIbPCboGUQhdXkKsXwJ6OLjj5TIQ2vTcVW0DyETjXOzwRMj3SHnteUN3sXdA/Mg8LLjI
	 x5WImiT/pwWFaNJUvVoZEbQIAxic9WY6xpb2/esKHLVGjydWtacpuZddtElFASUX4aZ6R
	 CHmNVMxqHCKZPlwTB48ke3V7EKBRif0g6xgd67TTXoVyzGPzK/ut1qJHjqrpA/VQf0lwt
	 QtXASl7R8d2n2cGiICC/l7rN7zoxM2wBF1f3drYwpEhQK0LiTsFlJKp+uDVuUA+epkoLm
	 1CN8+B/HXs4XCxt//hKfmf+KGt8ekXM0EWQBEQY2TCuYHFeg/Et/TtLK+IYJG1BuiBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617205;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TN/tRJgFlmMcS9zD3T1OsnX5QYEcy0/hGUn6ss1QfZQ=;
	b=iWGifTLwp1ZfB68W3hLcwXNBpvmPtiXDBK0xcyPbPqeISga4K0no0e/vHFCBezzttvhO
	 UCcs60W0ipo/tOtMAWqRv+4ty/MM976H5kkdfoJ3OIrsNxBZlY8S3wszxKRnxN5dNXDYC
	 l94JcOXFWAsyO01dFJhJAOGtv/sSHGSXLidlAEshSwnr1AM8nmCc4XIqpI3R6MJuqXfgb
	 vWakG95TPzC1Enof9RHs0UjEAtnbeKgqQWX59aDlzmZD89Zm8/ZPzPpQlSsdhDibi9v5A
	 ecTtFKO/OvspZfQOayk4SLwrrsXt/aIOMt/MnMTGm/JRHiFtiMaCjq+DiK7SwvE/FWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkWh4jg1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346C2606A336;
	Mon,  7 Dec 2026 04:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkWh4jg1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796617205;
	b=FQTWHGxtVsFRnEryWHRoq3beMxlVHaLged5ESbDVwjhhGfa3nb9o+T7ZyuGzb8x1reeX
	 SRzPmRi3nTGIWddgkvoWvfuSJI5/8NIoUj/og9E5pDsuuYixZe2uQzc67xYVlCYdIUn9o
	 mKY0vZNrZpXs6zfMS5lkSR4l1K1dGBl/BWtyoRIOx+cTsJh81ht4alNyJ3WKMlnroKN5E
	 A+r7Ihc8DNtSzuwvPsxOcV5wvK6Zf/8v86rgzAOzRFkrDtQNVjrr/+EMLLmI+8ZlP+Eom
	 aNWa9f7NQQXwr9Edw/EXRNYpA+CXCEzZUkBKNHdBcZAOyQ2grZlIPW1kEyD2h0rP2Vw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796617205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TN/tRJgFlmMcS9zD3T1OsnX5QYEcy0/hGUn6ss1QfZQ=;
	b=wAhpTYKeYANi2/hFxttxs4yDotRWbtUmNkowsI5MwdurupkpOI+Rvxt6siuqRJy7dGLk
	 +Uinmpn2MPpR8vF2oEKCXdG/lk/0GozkW7CSJkzfnVAwWeKwH9CwfaOkcZeKE2ED9DcZO
	 OFkYlYpzYio/ogAf471ppqLeR+9T/WKqe6bH26/voPEq15M4b/lZhPvSYz0gMPnN4FYpW
	 PWA/TCmbK855LRKJzDwq8YnONXCd8DWNSIgnhmxsbT1xGe6vfYlhBSyiMkCcmhK6dIN6u
	 tEwFYl7IcQwfy70gduhWbrz5CrQdTXGRVJhd3TFolok3Z9Bm9l02tfIGpKY5MZqGDCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 704EC1F00A07;
	Mon,  7 Dec 2026 04:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617205;
	bh=TN/tRJgFlmMcS9zD3T1OsnX5QYEcy0/hGUn6ss1QfZQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QkWh4jg1kbhd5am10d20cgVVqVPTISajdD3KqiZE8AIKggkFMhx+kdLH86Npx2FIB
	 kWmFk5J6I8r1xpI0SU8P6ml7foijynk1Q1SNFRaIm2tWJ5/8m7afkTlRHBb6hi68x9
	 QJiS0TjvIseCm0Ul999c4jWCt/Jwg9ZcvlJWYzBHwmgpeBFoK/HJTB/ABlL/rkK1Wq
	 TsxuXRZlBw24o3Z5S9pg9NpG1Tzu73+J6vbqzUSIrpCskbrZLndkZOnGFopPFsMFNr
	 SJwz/61dYf/ANIilVSwOWdEWZS0+yCx8MqIWGdC+1BjX45bTe1gCoxk5+fFOeJiWTA
	 rhol9Ta79I5Vw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F08F850AC8;
	Mon,  7 Dec 2026 04:20:03 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:19:14 -0600
Subject: [PATCH v3 1/2] module: Add module_kallsyms_on_each_addr()
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-ftrace-mod-bsearch-v3-1-2c94043621d6@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
In-Reply-To: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>
Cc: Aaron Tomlin <atomlin@atomlin.com>, Stanislaw Gruszka <stf_xl@wp.pl>, 
 David Laight <david.laight.linux@gmail.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, 
 Mitch Hen Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796617201; l=4446;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=d+mIiO8o/zT+F5Euu4bGN4y9nVjYp5An16LDPC/P/O4=;
 b=RYdUps4Ux+RI0ye4RxR68SMufMYJ9roB3AWbO31jB+9NcVS9RLv/1WTll7rbeBcEZ3uni0UHH
 aNDrNw9QeFrAdRC8HlYH/i/gUyPhfOsoWnYuAHjMOqAVG51M8rfQ5kQ
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com
Content-Transfer-Encoding: 7bit

From: Lawrence Lin <deduce@gmail.com>

ftrace needs the addresses of the symbols of a module while the module is
still being loaded: ftrace_module_init() runs before complete_formation(),
while the module is MODULE_STATE_UNFORMED, and
module_kallsyms_on_each_symbol() skips unformed modules. It also needs
exactly the symbols that find_kallsyms_symbol() may resolve an address
to, so that it agrees with kallsyms_lookup().

Factor the symbol filter of find_kallsyms_symbol() into is_lookup_symbol()
and add module_kallsyms_on_each_addr(), which calls a function with the
address of each such symbol of a given module. Like find_kallsyms_symbol(),
it reads mod->kallsyms under RCU, which add_kallsyms() has set up by then.

No functional change to find_kallsyms_symbol().

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
 include/linux/module.h   | 10 ++++++++++
 kernel/module/kallsyms.c | 44 +++++++++++++++++++++++++++++++++++---------
 2 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f3596477..a2a691b9a770 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -984,6 +984,10 @@ unsigned long module_kallsyms_lookup_name(const char *name);
 
 unsigned long find_kallsyms_symbol_value(struct module *mod, const char *name);
 
+void module_kallsyms_on_each_addr(struct module *mod,
+				  void (*fn)(void *, unsigned long),
+				  void *data);
+
 #else	/* CONFIG_MODULES && CONFIG_KALLSYMS */
 
 static inline int module_kallsyms_on_each_symbol(const char *modname,
@@ -1027,6 +1031,12 @@ static inline unsigned long find_kallsyms_symbol_value(struct module *mod,
 	return 0;
 }
 
+static inline void module_kallsyms_on_each_addr(struct module *mod,
+						void (*fn)(void *, unsigned long),
+						void *data)
+{
+}
+
 #endif  /* CONFIG_MODULES && CONFIG_KALLSYMS */
 
 /* Define __free(module_put) macro for struct module *. */
diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
index 1ff8ce857d92..e66bf24f0d84 100644
--- a/kernel/module/kallsyms.c
+++ b/kernel/module/kallsyms.c
@@ -249,6 +249,18 @@ static const char *kallsyms_symbol_name(struct mod_kallsyms *kallsyms, unsigned
 	return kallsyms->strtab + kallsyms->symtab[symnum].st_name;
 }
 
+/*
+ * Whether find_kallsyms_symbol() may resolve an address to symbol @symnum.
+ * Unnamed symbols are ignored: they're uninformative and inserted at a whim.
+ */
+static bool is_lookup_symbol(struct mod_kallsyms *kallsyms, unsigned int symnum)
+{
+	const char *name = kallsyms_symbol_name(kallsyms, symnum);
+
+	return kallsyms->symtab[symnum].st_shndx != SHN_UNDEF &&
+	       *name != '\0' && !is_ignored_kernel_symbol(name);
+}
+
 /*
  * Given a module and address, find the corresponding symbol and return its name
  * while providing its size and offset if needed.
@@ -289,15 +301,7 @@ static const char *find_kallsyms_symbol(struct module *mod,
 		const Elf_Sym *sym = &kallsyms->symtab[i];
 		unsigned long thisval = kallsyms_symbol_value(sym);
 
-		if (sym->st_shndx == SHN_UNDEF)
-			continue;
-
-		/*
-		 * We ignore unnamed symbols: they're uninformative
-		 * and inserted at a whim.
-		 */
-		if (*kallsyms_symbol_name(kallsyms, i) == '\0' ||
-		    is_ignored_kernel_symbol(kallsyms_symbol_name(kallsyms, i)))
+		if (!is_lookup_symbol(kallsyms, i))
 			continue;
 
 		if (thisval <= addr && thisval > bestval) {
@@ -461,6 +465,28 @@ unsigned long find_kallsyms_symbol_value(struct module *mod, const char *name)
 	return __find_kallsyms_symbol_value(mod, name);
 }
 
+/*
+ * Call @fn with the address of each symbol of @mod that find_kallsyms_symbol()
+ * may resolve an address to. Unlike module_kallsyms_on_each_symbol(), this
+ * also works while @mod is still being loaded.
+ */
+void module_kallsyms_on_each_addr(struct module *mod,
+				  void (*fn)(void *, unsigned long),
+				  void *data)
+{
+	struct mod_kallsyms *kallsyms;
+	unsigned int i;
+
+	guard(rcu)();
+	kallsyms = rcu_dereference(mod->kallsyms);
+
+	/* ELF starts real symbols at 1. */
+	for (i = 1; i < kallsyms->num_symtab; i++) {
+		if (is_lookup_symbol(kallsyms, i))
+			fn(data, kallsyms_symbol_value(&kallsyms->symtab[i]));
+	}
+}
+
 int module_kallsyms_on_each_symbol(const char *modname,
 				   int (*fn)(void *, const char *, unsigned long),
 				   void *data)

-- 
2.56.0


