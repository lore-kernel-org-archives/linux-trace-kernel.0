Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617205;
	b=CU1pBzTtGThlILuo+m8G6+vyQb9yjwF74VA4uY9nfz688qM48lKb7rZY+bZwnJ9NvCtb
	 YeABTA8kExkOZm1h19qCDrwJfzqJMp51XHCzIJSyJpR4zpu+CT/9sAPI3li5aVzMpT0RQ
	 IB2uYq1PWJUVoAAHBq8cB1gspykMcUCV2jQ73/f7Hq23IfXUpA4Ubwt2uLsVxsTmKtL9K
	 MaOUg+r4upEh+D6m1B9u05nMxTrBcEpkUqwT+7re0xzT9CKmsZPaebUYTZv0x7eZzOkBU
	 vtqS1RDBIgVstmpGBPFzpn8qIa1dYyNX7zqdIuvH9ralgJqarPTXtpQbx8w5MLmVSig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617205;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sMOoBruo0O1hEjhA2ZfI5y2oCiVQk4ABzBwUUS8wxRc=;
	b=D2yhlNeTyN6ILbSHxYrVDBuD1ZImEVkyZWqePFOMq6XhsaxgNaOaJp/cMCUrb9TAwmri
	 Y4pSdV7OPyF91uJAgPiQJFM9E6ydaxKoN4hx8wzfKfwpO67FqZv0GhmAAYmBYYsZIoTpy
	 yvSkvO/9J9Ke1MT8kzG7mVr1oq+UEJCOwOZj0PIzfsBcROoELjuYmES4TWTA3fF7xw3OI
	 OGxLraIvQDB9vd59UNo971JF8m2CUbQ7u2p1a7CX+xfNVk1jIeaFhVuogH61Br3Aggp92
	 6eg5JDnwPhuP79alzwnZ7XGFqkEUrDT5rHiWNba8a/fTLz2K+0K9LuanczZorbviC2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv89tKCq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2712606A33F;
	Mon,  7 Dec 2026 04:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pv89tKCq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796617205;
	b=Cxd0QATaOTvNtl9+URrDj6wN4V9KgPddXun4Gwti+B8S/wevBWL7/hQsn9jvUJGo6BdL
	 SZ2sxnYX95ZpGVqzABZt317Utl4rCQh+U6RXR7f5iTFaKTITsdFErNfDJPOwzFL7V5dAA
	 YvS80syloy0q+CXb0bkcD019UZAbkHukzm+zxTvYkwzDBXAfs1wB3vzB0Im9B7bWdEaOu
	 Io/O4BN/cUhrCQP2on1lVrfQZXzz7czmpS6LYtA9LrpbodWxG5d6nPmkqquPYmHk3AtT8
	 ISoAsu8q9WoMJ7gja42PtBe70hQz6zTaO6xRP6O4kM0PS6ZFpO8D4vIOMX5yxF4rrnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796617205;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sMOoBruo0O1hEjhA2ZfI5y2oCiVQk4ABzBwUUS8wxRc=;
	b=r7SDlnmQyYIwqIljzRUmpgV/EEPQDXqMcYY6nVxLdujdBGQE5XCDJNyJw6Ncco8HMh60
	 BEIcQScXkziUBBIhmw7mzzEwt1ZZNK5m+7m1qUNVwAqRIXLACUC+mXkyejoi5PfBXVRVm
	 v+QUFE8qcrU8U1FMuRhSJfCjdODyAoUNaLTtt/PEAKNxCj3DHZsXpmDuGDG0cCgj5DcDB
	 +v9C+CbfQN6tuYhEpBjKnxsB5flWiZJjJGnazoJ1+gzqzY/X516IhHPv71aO1vlLHYz12
	 5rWrB5HeYvORcyVN883A7MhEPBM8uIyaeW3pA61KHojbrG0MEBjAErIbsiTLqJW7U7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 980FF1F00A13;
	Mon,  7 Dec 2026 04:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617205;
	bh=sMOoBruo0O1hEjhA2ZfI5y2oCiVQk4ABzBwUUS8wxRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pv89tKCqPEDlBrpAi32Piarh0Jf0Y8rUb6lwetr9h2uu5yyCZQM3lpfpRJvPUvyvE
	 MN8xa7D0ZvtKln/s9MmC/QkK6Sx/GaewsCJ4kHNDl/bpiQ5xX59AdNa/buPB08XZbD
	 cSr6i1cDK0pd6wjobNzdXD/byk8axV9Kryd0gWR40nsikVZnbpteXBzTzfB+wOCOeh
	 NqI1owCQVZCMMIaRiSheJmoKxk1UxEnZAkYSb1XlXKFSdNjc3EPaysiF7Gdq5q/I4U
	 x8BwJnIfjpL9W3CDSxN5OycdtyJIf+qFAqi28NQmNW1W+g4ja+Ig4y0RxhdLczlhg/
	 0uRsUeb1JHnvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 250F450ADD;
	Mon,  7 Dec 2026 04:20:04 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:19:15 -0600
Subject: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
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
Message-Id: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796617201; l=9671;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=FyLTVJly6q+4E5IJ0HAZAl8JrI5TMgt0t+2bye9Yq9I=;
 b=O2U/900Sb/F/Pg0sSjATM6aZnCacqxhv4rXWzSuvEgbfobmM9mP9vr/prKNpl1P3ajIB3cnen
 6oXb7F+GGE5B0XbnltzDZLhxFyTwzwqoN80haqdEiZzPhBaocoFk1Py
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com
Content-Transfer-Encoding: 7bit

From: Lawrence Lin <deduce@gmail.com>

Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
adding weak function"), ftrace_module_enable() checked every ftrace record
of a module being loaded with test_for_valid_rec(), scanning the whole
module symbol table per record under ftrace_lock. Commit 976c208caaf2
("ftrace: Speed up module enable by binary searching module symbols") made
that check binary search a sorted copy of the module's symbol addresses
instead.

Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
mcount_loc table") fixed vmlinux at build time, noting that the real
solution is to not add a weak function into the ftrace table in the first
place. Modules are not covered by it, and still keep such records: a weak
function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
its mcount location, has no symbol, and stays in the table disabled as an
__ftrace_invalid_address___ entry. In an x86_64 distribution build of
v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.

Do the same for modules when they are loaded. In ftrace_process_locs(),
after the locations are sorted, find for each symbol of the module, by
binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
and zero the locations no symbol marked. ftrace_process_locs() already
skips zeroed locations, so no record is created for them, and
ftrace_module_enable() no longer has to check records or build a sorted
symbol array; drop ftrace_mod_syms and the enable-time check. This costs
one bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
time once at load.

On a Ryzen 3 3200U (x86_64, v7.2.5, amdgpu loaded from the initramfs,
three boots each), amdgpu finishes initializing 6.19 s into boot on the
unpatched kernel and 2.00 s with this change, and the kernel part of boot
reported by systemd-analyze drops from 6.65 s to 2.46 s. Loading radeon
and nouveau, which have no hardware on that machine, goes from 137 ms to
64 ms and from 457 ms to 118 ms. available_filter_functions loses the 18
__ftrace_invalid_address___ entries of kvm; its module entries are
otherwise unchanged.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lawrence Lin <deduce@gmail.com>
---
 kernel/trace/ftrace.c | 204 +++++++++++++++++---------------------------------
 1 file changed, 70 insertions(+), 134 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 958dd7c9bc8c..bd0a4d582734 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -26,7 +26,6 @@
 #include <linux/uaccess.h>
 #include <linux/bsearch.h>
 #include <linux/module.h>
-#include <linux/module_symbol.h>
 #include <linux/ftrace.h>
 #include <linux/sysctl.h>
 #include <linux/slab.h>
@@ -4451,11 +4450,6 @@ static int print_rec(struct seq_file *m, unsigned long ip)
 	return ret == NULL ? -1 : 0;
 }
 #else
-static inline int test_for_valid_rec(struct dyn_ftrace *rec)
-{
-	return 1;
-}
-
 static inline int print_rec(struct seq_file *m, unsigned long ip)
 {
 	seq_printf(m, "%ps", (void *)ip);
@@ -7618,6 +7612,73 @@ static void test_is_sorted(unsigned long *start, unsigned long count)
 }
 #endif
 
+#ifdef FTRACE_MCOUNT_MAX_OFFSET
+struct ftrace_mod_locs {
+	unsigned long *start;
+	unsigned long count;
+	unsigned long *valid;
+};
+
+/* Mark the locations that lie at most FTRACE_MCOUNT_MAX_OFFSET after @addr. */
+static void ftrace_mark_valid_locs(void *data, unsigned long addr)
+{
+	struct ftrace_mod_locs *locs = data;
+	unsigned long lo = 0, hi = locs->count, mid, ip;
+
+	/*
+	 * ftrace_call_adjust() moves a location forward by at most
+	 * FTRACE_MCOUNT_MAX_OFFSET, so start looking that far before @addr.
+	 */
+	while (lo < hi) {
+		mid = lo + (hi - lo) / 2;
+		if (locs->start[mid] + FTRACE_MCOUNT_MAX_OFFSET < addr)
+			lo = mid + 1;
+		else
+			hi = mid;
+	}
+
+	for (; lo < locs->count; lo++) {
+		if (locs->start[lo] > addr + FTRACE_MCOUNT_MAX_OFFSET)
+			break;
+		ip = ftrace_call_adjust(locs->start[lo]);
+		if (ip >= addr && ip - addr <= FTRACE_MCOUNT_MAX_OFFSET)
+			__set_bit(lo, locs->valid);
+	}
+}
+
+/*
+ * A weak function overridden within its module keeps its mcount location but
+ * has no symbol. Zero such locations before they become records, as sorttable
+ * does for vmlinux: keep only those with a symbol at most
+ * FTRACE_MCOUNT_MAX_OFFSET before them.
+ */
+static int ftrace_zero_weak_locs(struct module *mod, unsigned long *start,
+				 unsigned long count)
+{
+	struct ftrace_mod_locs locs = { .start = start, .count = count };
+	unsigned long i;
+
+	locs.valid = bitmap_zalloc(count, GFP_KERNEL);
+	if (!locs.valid)
+		return -ENOMEM;
+
+	module_kallsyms_on_each_addr(mod, ftrace_mark_valid_locs, &locs);
+
+	for_each_clear_bit(i, locs.valid, count)
+		start[i] = 0;
+
+	bitmap_free(locs.valid);
+	return 0;
+}
+#else
+static inline int ftrace_zero_weak_locs(struct module *mod,
+					unsigned long *start,
+					unsigned long count)
+{
+	return 0;
+}
+#endif
+
 static int ftrace_process_locs(struct module *mod,
 			       unsigned long *start,
 			       unsigned long *end)
@@ -7651,6 +7712,9 @@ static int ftrace_process_locs(struct module *mod,
 		test_is_sorted(start, count);
 	}
 
+	if (mod && ftrace_zero_weak_locs(mod, start, count))
+		return -ENOMEM;
+
 	start_pg = ftrace_allocate_pages(count, &pages);
 	if (!start_pg)
 		return -ENOMEM;
@@ -8036,129 +8100,8 @@ void ftrace_release_mod(struct module *mod)
 	}
 }
 
-#ifdef FTRACE_MCOUNT_MAX_OFFSET
-/*
- * ftrace_module_enable() validates every record with test_for_valid_rec(),
- * which walks the whole symbol table of a module for each address in it, so a
- * large module loads in quadratic time.  Search a sorted copy of the symbol
- * addresses instead, the way get_symbol_pos() searches the kallsyms table.
- * The array is an accelerator only; records it cannot resolve are tested the
- * old way, so the verdict does not change.
- */
-struct ftrace_mod_syms {
-	unsigned int	nr;
-	unsigned long	addr[];	/* sorted, @nr entries */
-};
-
-static int ftrace_mod_syms_cmp(const void *a, const void *b)
-{
-	unsigned long va = *(const unsigned long *)a;
-	unsigned long vb = *(const unsigned long *)b;
-
-	return (va > vb) - (va < vb);
-}
-
-static struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
-{
-	struct mod_kallsyms *kallsyms;
-	struct ftrace_mod_syms *syms;
-	unsigned int i, nr = 0;
-
-	/*
-	 * mod->kallsyms stays valid until do_init_module() replaces it later
-	 * in this thread, so no RCU read-side section is needed.
-	 */
-	kallsyms = rcu_dereference_raw(mod->kallsyms);
-
-	if (!kallsyms || kallsyms->num_symtab < 2)
-		return NULL;
-
-	syms = kvmalloc(struct_size(syms, addr, kallsyms->num_symtab),
-			GFP_KERNEL);
-	if (!syms)
-		return NULL;
-
-	/* The symbols find_kallsyms_symbol() would consider. */
-	for (i = 1; i < kallsyms->num_symtab; i++) {
-		const Elf_Sym *sym = &kallsyms->symtab[i];
-		const char *name = kallsyms->strtab + sym->st_name;
-
-		if (sym->st_shndx == SHN_UNDEF || !*name ||
-		    is_ignored_kernel_symbol(name))
-			continue;
-
-		syms->addr[nr++] = kallsyms_symbol_value(sym);
-	}
-	syms->nr = nr;
-
-	if (nr > 1)
-		sort(syms->addr, nr, sizeof(syms->addr[0]), ftrace_mod_syms_cmp,
-		     NULL);
-
-	return syms;
-}
-
-/* The verdict test_for_valid_rec() would give, without walking the table. */
-static bool ftrace_mod_rec_is_valid(struct module *mod,
-				    const struct ftrace_mod_syms *syms,
-				    struct dyn_ftrace *rec)
-{
-	unsigned long base, best;
-	unsigned int lo, hi;
-
-	if (!syms)
-		return test_for_valid_rec(rec) != 0;
-
-	/* A record is in executable memory; anything else kallsyms answers. */
-	if (within_module_mem_type(rec->ip, mod, MOD_TEXT))
-		base = (unsigned long)mod->mem[MOD_TEXT].base;
-	else if (within_module_mem_type(rec->ip, mod, MOD_INIT_TEXT))
-		base = (unsigned long)mod->mem[MOD_INIT_TEXT].base;
-	else
-		return test_for_valid_rec(rec) != 0;
-
-	/* The closest address at or below @rec->ip, if there is one. */
-	best = 0;
-	for (lo = 0, hi = syms->nr; lo < hi; ) {
-		unsigned int mid = lo + (hi - lo) / 2;
-
-		if (syms->addr[mid] <= rec->ip)
-			lo = mid + 1;
-		else
-			hi = mid;
-	}
-	if (lo)
-		best = syms->addr[lo - 1];
-
-	/*
-	 * No symbol, or only ones below @base: let kallsyms_lookup() answer,
-	 * as it also looks in the BPF and ftrace trampoline tables.
-	 */
-	if (best < base)
-		return test_for_valid_rec(rec) != 0;
-
-	return rec->ip - best <= FTRACE_MCOUNT_MAX_OFFSET;
-}
-#else
-struct ftrace_mod_syms;
-
-static inline struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
-{
-	return NULL;
-}
-
-static inline bool ftrace_mod_rec_is_valid(struct module *mod,
-					   const struct ftrace_mod_syms *syms,
-					   struct dyn_ftrace *rec)
-{
-	return test_for_valid_rec(rec) != 0;
-}
-#endif /* FTRACE_MCOUNT_MAX_OFFSET */
-
 void ftrace_module_enable(struct module *mod)
 {
-	struct ftrace_mod_syms *syms __free(kvfree) =
-		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
 	struct dyn_ftrace *rec;
 	struct ftrace_page *pg;
 
@@ -8196,13 +8139,6 @@ void ftrace_module_enable(struct module *mod)
 
 		cond_resched();
 
-		/* Weak functions should still be ignored */
-		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
-			/* Clear all other flags. Should not be enabled anyway */
-			rec->flags = FTRACE_FL_DISABLED;
-			continue;
-		}
-
 		cnt = 0;
 
 		/*

-- 
2.56.0


