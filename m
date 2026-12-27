Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354072;
	b=Jo3YrqFv1EYHsSn6xZD6H43PuvpBL/XuiHV5hVAmKnK7BnW11pNyZitfiZ19Hm8I/Zko
	 qvCVyK374QepGBJO+O4L2nUaaL0DlTPpnBvJJU1pKdrSlY641cZohZijA6CkdH93RgZpB
	 Ujbm4TvFBseg6+X2JTh/6Z330xTkq7E8G19OEh9BXK2hSWRpdss+J2dPjWy52LRu68iQw
	 ojcIoGzQ0iTzWNIRk8GjvkV5eaZPiwTT/MoIGcXLOJm+jexGh+Al4afSJX1+Ad6QSE2fD
	 2ZPoclLKcMOLwYKoQM1bagHAe8xvbhTtAqRCUs/Bz8V2Jiva7uYk+CS4qyQiF8Qt4Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354072;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byDyzDd5jgtIy2EiynvWcSB+awsAlZSEyxxpkB/L2Nc=;
	b=TQeBiZegVCycHUDnHeQDaidGQwp6GpG8MNn8SOUhnYPrXMdLxqDDS1svt6Ny8XyJi8P+
	 rD0Y/JCqdkNfuJlCpVCeaSoO5V3iR4LCoNDL/0hRKd69Pc9OvHqvdiLw1OFUidXhDg28u
	 KE4gl2AAmCBjPlIafnm80Znsse7MlA1s7XzXgiOMa4rUYHpiY0fYmLzUMB4QTsvH4ZU4f
	 12+quV/F7ism1puotv7bblcRs/p0LO9jBBZw8nzlm1uGM4NE8Kh+QIT5SBsideY1zggxh
	 cnhKQRbq/oltHq8Ptc46o9rSjvRhAxTeEIXFW3U6HTFn/Sy/zHv92M23EwEZJ/kjCBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJactJp4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CCC606A320;
	Sun, 27 Dec 2026 06:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJactJp4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798354072;
	b=y8sQSfrU/P0gxbP570/x4zgdkVxIZ7HRsR6C56xBDcbPiG63DtylCaHmEy9jFu99HsbL
	 9jfad5C7Tgo0prCnfaZ1RRLqywTuWVDzq1ew28YMmlsw9SPuqAPu4z+fAF1+i9tnCXPY0
	 XkVdkrJ98UUEjzdhnWea/D5cXIW4sfKU4IWaKFV79utEvzVvM3WSROwyNcB7Xr0DmruyI
	 Yo5A6m+ElyBql+hHdQT3bKhEpvt+8lhM64/bpdVUf4qmOxNiRVOhCeFIDrE0n+SnAisW+
	 3064LTrPXLNBWo5L8YJWRgXl/bXojw2IxWJ3K5e4m6GJPZBRKOyleE6Jj2BBmTYygZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798354072;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=byDyzDd5jgtIy2EiynvWcSB+awsAlZSEyxxpkB/L2Nc=;
	b=UqSb94PPuS1NcrVu2irYuuuyYeiZxKBhmqdIi0qJn9E5eiIFRYya5HT83Fdpms0V1z6i
	 5ROMnrYxP/IQfXuq7jaMAJ12dmLd7H9N6qCYo8FO+2mRGeHmd1gN/CBoirOwD++H9RjIk
	 mtOEQZZBj+vuDlOnhArUgekD3FWo/vRanyj9uX4d73CewY7SzEk448lp+TlJDi0Lfdb/s
	 kytHZ+Nk7ldnAUMEhRevwt7D69gOn8y6X2wnfsg7iNloXf2nkKcAgxFK5dkKczc6JKMza
	 rvg/aDjuvYnSp8+BSBplMCoZ3W6H0ExZ67OHZ+0kKvh6sJGfV9yOeZGuvk3lFbb6fDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1F7531F000DB;
	Sun, 27 Dec 2026 06:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798354072;
	bh=byDyzDd5jgtIy2EiynvWcSB+awsAlZSEyxxpkB/L2Nc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jJactJp4sfXCEjIBofe8HvVkf9lmR2G3uR04a8wJ49HhKY3oDRTcJ1rI0oW34hwRZ
	 6m8/Putoon4MFyvdHuYN+mChEmQrOtYEscaBi/kJkLIraGx3/YUNtT1MB6My+qcsSW
	 2rOnaqxsx8pFgEEFmbBLVxZJCIGvYNo31BgqCXoxw6Z63drpjbvh9+sOvmu4nZ3EWu
	 wZDKSVJxBnHALuDJotVvN/zBLmUCKiQjxkouR5KXjdEVODwMat0ia6r6b185bVia3I
	 d8F0/s7hbIweKcKcxB7q0uHxXbpalbhsBY93utVd3O5JjhCJNUPoS8NnPswgLH6U+R
	 OKqi1aGVmAiHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A14CE57FE1;
	Sun, 27 Dec 2026 06:47:50 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 00:47:50 -0600
Subject: [PATCH RFC v2 2/2] ftrace: Validate module records using checked
 build-time symbol hints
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
Message-Id: <20261227-ftrace-mod-weak-rfc2-v2-2-07fc86074f69@gmail.com>
References: <20261227-ftrace-mod-weak-rfc2-v2-0-07fc86074f69@gmail.com>
In-Reply-To: <20261227-ftrace-mod-weak-rfc2-v2-0-07fc86074f69@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Luis Chamberlain <mcgrof@kernel.org>, 
 Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org, 
 Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798354069; l=11782;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=QUN+BtCGbQXlwfofRjMdpjEQQY+0ZUtamHWGceseUoY=;
 b=BCRMNLFNkFw6lo8RJOlEhlZUTiT8ncLyiRpAh0dEWt+a21bbWw1sK5YIWEah2wn2rLDWq/YLm
 LdG4CizPrnnBH+heZyE2dPZyFI5H+LVs90c+c9SCIDPZavCBwdNITFH
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com
Content-Transfer-Encoding: 7bit

From: Lawrence Lin <deduce@gmail.com>

A build-time list of weak overrides cannot identify local function
symbols removed later by INSTALL_MOD_STRIP=--strip-unneeded. Skipping
validation for those call sites would enable records without usable
names.

Check each nonzero build-time hint against the loaded symbol table
before sorting the call sites. The hinted symbol must be named, eligible
for kallsyms lookup, in the same module text region, and no further than
FTRACE_MCOUNT_MAX_OFFSET below the call site. If such a symbol exists,
the nearest eligible symbol satisfies the same offset bound.

Preserve the existing records and call-site NOP conversion. Retain a
sorted list of zero-hint call sites for normal kallsyms validation during
module enable. Fall back to the existing sorted symbol table if any hint
cannot be verified, metadata is absent or malformed, allocation fails,
or more than 32 call sites require a full lookup.

Use the current symbol table to resolve function ordinals. This keeps
strip --strip-debug usable and makes strip --strip-unneeded fall back
when its removal of local function symbols invalidates a hint.

Pass the temporary state through module loading and free it on every
exit path. The section remains in the temporary module image and is not
retained as allocated module memory.

Tested on the Linux 7.5 development mainline with GCC on x86-64
in virtme-ng.
All 185 ftrace selftest outcomes match the baseline, with 90 passes,
zero failures, 9 unresolved and 86 unsupported tests. Both kernels
produce zero warnings. Normal, debug-stripped and unneeded-stripped KVM
record lists match, as do stripped amdgpu record lists. Absent, truncated,
invalid, zero and reordered hint tables use the fallback.

Across 10 warm-cache loads, median amdgpu init plus enable time changes
from 16.638 ms to 6.219 ms. Median enable time changes from 10.791 ms
to 0.061 ms. Median insmod wall time changes from 152.128 ms to 142.839 ms.
These are instrumented test kernels using the same configuration except
for CONFIG_FTRACE_MODULE_HINTS.

This RFC prototype was developed with OpenAI Codex assistance. The
assistant generated the implementation and local verification scripts.

Link: https://lore.kernel.org/all/20261216103549.2be70931@gandalf.local.home/
Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
 include/linux/ftrace.h |  15 +++++--
 kernel/module/main.c   |  20 +++++++--
 kernel/trace/ftrace.c  | 117 ++++++++++++++++++++++++++++++++++++++++++++-----
 3 files changed, 132 insertions(+), 20 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index 84769f00db35..8aa267d8e72f 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -83,6 +83,7 @@ static inline void early_trace_init(void) { }
 #endif
 
 struct module;
+struct ftrace_mod_syms;
 struct ftrace_hash;
 struct ftrace_func_entry;
 
@@ -1061,13 +1062,19 @@ static inline int ftrace_modify_call(struct dyn_ftrace *rec, unsigned long old_a
 #endif
 
 extern int skip_trace(unsigned long ip);
-extern void ftrace_module_init(struct module *mod);
-extern void ftrace_module_enable(struct module *mod);
+struct ftrace_mod_syms *
+ftrace_module_init(struct module *mod, const void *hints, size_t size);
+void ftrace_module_enable(struct module *mod, const struct ftrace_mod_syms *suspects);
 extern void ftrace_release_mod(struct module *mod);
 #else /* CONFIG_DYNAMIC_FTRACE */
 static inline int skip_trace(unsigned long ip) { return 0; }
-static inline void ftrace_module_init(struct module *mod) { }
-static inline void ftrace_module_enable(struct module *mod) { }
+static inline struct ftrace_mod_syms *
+ftrace_module_init(struct module *mod, const void *hints, size_t size)
+{
+	return NULL;
+}
+static inline void ftrace_module_enable(struct module *mod,
+					const struct ftrace_mod_syms *suspects) { }
 static inline void ftrace_release_mod(struct module *mod) { }
 static inline int ftrace_text_reserved(const void *start, const void *end)
 {
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 3fda27a55ab3..ac84f0206a07 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -3418,11 +3418,12 @@ static int complete_formation(struct module *mod, struct load_info *info)
 	return err;
 }
 
-static int prepare_coming_module(struct module *mod)
+static int prepare_coming_module(struct module *mod,
+				 const struct ftrace_mod_syms *suspects)
 {
 	int err;
 
-	ftrace_module_enable(mod);
+	ftrace_module_enable(mod, suspects);
 	err = klp_module_coming(mod);
 	if (err)
 		return err;
@@ -3496,6 +3497,9 @@ static int load_module(struct load_info *info, const char __user *uargs,
 		       int flags)
 {
 	struct module *mod;
+	struct ftrace_mod_syms *suspects __free(kfree) = NULL;
+	const void *hints = NULL;
+	size_t hints_size = 0;
 	bool module_allocated = false;
 	long err = 0;
 	char *args = NULL, *after_dashes;
@@ -3605,14 +3609,22 @@ static int load_module(struct load_info *info, const char __user *uargs,
 	init_build_id(mod, info);
 
 	/* Ftrace init must be called in the MODULE_STATE_UNFORMED state */
-	ftrace_module_init(mod);
+	if (IS_ENABLED(CONFIG_FTRACE_MODULE_HINTS)) {
+		Elf_Shdr *sh = &info->sechdrs[find_any_sec(info, ".ftrace_sites")];
+
+		if (sh->sh_type == SHT_PROGBITS && !(sh->sh_flags & SHF_ALLOC)) {
+			hints = (const void *)sh->sh_addr;
+			hints_size = sh->sh_size;
+		}
+	}
+	suspects = ftrace_module_init(mod, hints, hints_size);
 
 	/* Finally it's fully formed, ready to start executing. */
 	err = complete_formation(mod, info);
 	if (err)
 		goto ddebug_cleanup;
 
-	err = prepare_coming_module(mod);
+	err = prepare_coming_module(mod, suspects);
 	if (err)
 		goto bug_cleanup;
 
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index f0682d21c81a..1a45bf41eb75 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -25,6 +25,7 @@
 #include <linux/kthread.h>
 #include <linux/uaccess.h>
 #include <linux/bsearch.h>
+#include <linux/unaligned.h>
 #include <linux/module.h>
 #include <linux/module_symbol.h>
 #include <linux/ftrace.h>
@@ -8043,6 +8044,11 @@ void ftrace_release_mod(struct module *mod)
 	}
 }
 
+struct ftrace_mod_syms {
+	unsigned int	nr;
+	unsigned long	addr[];
+};
+
 #ifdef FTRACE_MCOUNT_MAX_OFFSET
 /*
  * ftrace_module_enable() validates every record with test_for_valid_rec(),
@@ -8052,11 +8058,6 @@ void ftrace_release_mod(struct module *mod)
  * The array is an accelerator only; records it cannot resolve are tested the
  * old way, so the verdict does not change.
  */
-struct ftrace_mod_syms {
-	unsigned int	nr;
-	unsigned long	addr[];	/* sorted, @nr entries */
-};
-
 static int ftrace_mod_syms_cmp(const void *a, const void *b)
 {
 	unsigned long va = *(const unsigned long *)a;
@@ -8147,8 +8148,6 @@ static bool ftrace_mod_rec_is_valid(struct module *mod,
 	return rec->ip - best <= FTRACE_MCOUNT_MAX_OFFSET;
 }
 #else
-struct ftrace_mod_syms;
-
 static inline struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
 {
 	return NULL;
@@ -8162,10 +8161,96 @@ static inline bool ftrace_mod_rec_is_valid(struct module *mod,
 }
 #endif /* FTRACE_MCOUNT_MAX_OFFSET */
 
-void ftrace_module_enable(struct module *mod)
+#ifdef CONFIG_FTRACE_MODULE_HINTS
+static bool ftrace_mod_same_text(struct module *mod, unsigned long ip, unsigned long addr)
+{
+	return (within_module_mem_type(ip, mod, MOD_TEXT) &&
+		within_module_mem_type(addr, mod, MOD_TEXT)) ||
+	       (within_module_mem_type(ip, mod, MOD_INIT_TEXT) &&
+		within_module_mem_type(addr, mod, MOD_INIT_TEXT));
+}
+
+/*
+ * Validate the hints before ftrace_process_locs() sorts the call sites.
+ * Check each hint against the loaded symbols. The symbol must be
+ * one kallsyms would use, in range of this very call site. If there is
+ * such a symbol, the nearest eligible symbol can only be closer.
+ *
+ * Zero hints are possible weak overrides. Keep their relocated addresses
+ * for the normal lookup at enable time. Bound the number of linear scans
+ * under ftrace_lock and use the existing sorted table on any mismatch.
+ */
+#define FTRACE_MOD_MAX_SUSPECTS 32
+
+static struct ftrace_mod_syms *
+ftrace_mod_check_hints(struct module *mod, const void *data, size_t size)
+{
+	const struct mod_kallsyms *ks = rcu_dereference_raw(mod->kallsyms);
+	struct ftrace_mod_syms *suspects __free(kfree) = NULL;
+	unsigned int *funcs __free(kvfree) = NULL;
+	unsigned int i, nr = 0;
+
+	if (!data || !ks || size != mod->num_ftrace_callsites * sizeof(u32))
+		return NULL;
+
+	funcs = kvmalloc_array(ks->num_symtab, sizeof(*funcs), GFP_KERNEL);
+	if (!funcs)
+		return NULL;
+
+	for (i = 1; i < ks->num_symtab; i++)
+		if (ELF_ST_TYPE(ks->symtab[i].st_info) == STT_FUNC)
+			funcs[nr++] = i;
+
+	suspects = kmalloc(struct_size(suspects, addr, FTRACE_MOD_MAX_SUSPECTS),
+			   GFP_KERNEL);
+	if (!suspects)
+		return NULL;
+
+	suspects->nr = 0;
+	for (i = 0; i < mod->num_ftrace_callsites; i++) {
+		unsigned long ip = mod->ftrace_callsites[i];
+		u32 hint = get_unaligned((const u32 *)data + i);
+		const Elf_Sym *sym;
+		const char *name;
+
+		if (!ip)
+			continue;
+		if (!hint) {
+			if (suspects->nr == FTRACE_MOD_MAX_SUSPECTS)
+				return NULL;
+			suspects->addr[suspects->nr++] = ip;
+			continue;
+		}
+		if (hint > nr)
+			return NULL;
+
+		sym = &ks->symtab[funcs[hint - 1]];
+		name = ks->strtab + sym->st_name;
+		if (sym->st_shndx == SHN_UNDEF || !*name ||
+		    is_ignored_kernel_symbol(name) ||
+		    ip - kallsyms_symbol_value(sym) > FTRACE_MCOUNT_MAX_OFFSET ||
+		    !ftrace_mod_same_text(mod, ip, kallsyms_symbol_value(sym)))
+			return NULL;
+	}
+
+	sort(suspects->addr, suspects->nr, sizeof(unsigned long), ftrace_cmp_ips, NULL);
+	return no_free_ptr(suspects);
+}
+#endif
+
+static bool ftrace_mod_needs_lookup(const struct ftrace_mod_syms *suspects, unsigned long ip)
+{
+	if (!suspects)
+		return true;
+
+	return suspects->nr && bsearch(&ip, suspects->addr, suspects->nr,
+				       sizeof(ip), ftrace_cmp_ips);
+}
+
+void ftrace_module_enable(struct module *mod, const struct ftrace_mod_syms *suspects)
 {
 	struct ftrace_mod_syms *syms __free(kvfree) =
-		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
+		ftrace_disabled || suspects ? NULL : ftrace_mod_syms_alloc(mod);
 	struct dyn_ftrace *rec;
 	struct ftrace_page *pg;
 
@@ -8204,7 +8289,8 @@ void ftrace_module_enable(struct module *mod)
 		cond_resched();
 
 		/* Weak functions should still be ignored */
-		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
+		if (ftrace_mod_needs_lookup(suspects, rec->ip) &&
+		    !ftrace_mod_rec_is_valid(mod, syms, rec)) {
 			/* Clear all other flags. Should not be enabled anyway */
 			rec->flags = FTRACE_FL_DISABLED;
 			continue;
@@ -8244,18 +8330,25 @@ void ftrace_module_enable(struct module *mod)
 	process_cached_mods(mod->name);
 }
 
-void ftrace_module_init(struct module *mod)
+struct ftrace_mod_syms *
+ftrace_module_init(struct module *mod, const void *hints, size_t size)
 {
+	struct ftrace_mod_syms *suspects = NULL;
 	int ret;
 
 	if (ftrace_disabled || !mod->num_ftrace_callsites)
-		return;
+		return NULL;
+
+#ifdef CONFIG_FTRACE_MODULE_HINTS
+	suspects = ftrace_mod_check_hints(mod, hints, size);
+#endif
 
 	ret = ftrace_process_locs(mod, mod->ftrace_callsites,
 				  mod->ftrace_callsites + mod->num_ftrace_callsites);
 	if (ret)
 		pr_warn("ftrace: failed to allocate entries for module '%s' functions\n",
 			mod->name);
+	return suspects;
 }
 
 static void save_ftrace_mod_rec(struct ftrace_mod_map *mod_map,

-- 
2.56.0


