Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637641;
	b=qBXOgbwS75D7IInwHg/AM5bxiomE01CpNjSOm5vDVIovNnttOorqDy2vfoXb4FCD/hDz
	 u3nBIMPRTrGHBBOpQhTsn+YY8vwmCz/l/zQspwg5U++QZEN8xFYixLqhlm2aL7B5RJ2bz
	 rJYnR2IIr6jkD4m4TM4wOuW+lj+v0uIXmNtrX8ktKgh6hAGd/8US1r6nAHKTR2LYriMhV
	 Gn9T3MM2Ygo9Fdt4nm9zKOiWdNmuYSvSOvliawfwUrEhnYsHyugD8TAHz9/D/ly7dJtZd
	 gIwMlIJPlfKE/lWvw3OHvhLo8LljzUWxjJ0/jCHaQkS82hR7LSjgx5x2Z/jWgkKiByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QMWeDkSdSxS5f3lm5H6AnsR9sRN5zMqqa4BprjxyH78=;
	b=yczCzU8B7Ff/2bRWVuU36GODl+Tu+DPd9MyPeTcpwH49W7pW2+jOGR7xvTtRGpV7wjGc
	 jr6LH7WIU3KLZId1C747ZwRk9niK3SOMkaaqmoTb2GX3rdZBTo9awEo4XMRkKFgu3q5Q4
	 t1Qgxow64RyngT5BX86sB/k/wdDp8RRt3kmDfAUqylAcl5toIGtr0d7u7oeYuBw4HQn5U
	 ES/ZuBYSLN5N2JhtupI2npj1L29Sv4qJWp59pK0vEv0JvOsfZmcZ1KOgoSxnEIR0KTTM9
	 b8CLYpCmm/8lcrUMSGM7BT6h0VOEEYX2Cr81pVdTqZoK0cHugpNaseP26HDFWlOilzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Agglf/5S";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC08A606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC08A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agglf/5S
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso19262405e9.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637639; x=1797242439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QMWeDkSdSxS5f3lm5H6AnsR9sRN5zMqqa4BprjxyH78=;
        b=Agglf/5Ss3X2Q8uPqwLQ5xI1mkAOBnFbfsxFtinovFaB/S9EEKjrcQIpN9F67PQ4lN
         P5q6cn1kzOWK5114qFz6QH3EQTCDHh/vgRMqI+xa5fPBvp13WnyYTJIi2Yec/3Cj3KHO
         OLYuuCKNDjlCK7jGsXTHcDFjxiDMV93pgFQXJ1t10wlZG7PmC9G4+U82Pozp1h+IZ4Wo
         LhGNtAOPXcDjAQWHIrT8dKt2RFNoRxo0a2l3vJj52ttgzxBC1SAFSl1g9F9cY8grPBnl
         /dOhCUHzTBXfr0OcKzhseHnJAluOHGEjZEOFeyZWlaL1GaC1JIQKKLZXsoxQgF87cc0E
         LjhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637639; x=1797242439;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMWeDkSdSxS5f3lm5H6AnsR9sRN5zMqqa4BprjxyH78=;
        b=DPblJ7Crb9QsGT0cBusjE1OwrxFJLhS3paLg2JK5siTtQ4zeYG/H/X3xEhsm+OcVvg
         emFgI//8MEXq0RKbTYeZ8oyvkUJYqW/yN3PBdNiuugldjXJeraU3hHM3AbxkllMuR8L2
         YxZM+Xm45zH/FBSr46LE/Uz6j2msBEXKaQQPY2XdH3+VmHhsQSjVwg5QNDPhawWyMVc5
         uRzDBHb7equ+M/SkeqcgvLyvxMZytvgP2y4JdCA3RfJUswY/elESLcbe9P8fqZqqsD0s
         q/naK1dFavCH+JoURoalCRgV9pjzipdRJJnhAAYp4dGrfXFuVVG+4m8WXKMh/+xmuKQ7
         6+AA==
X-Forwarded-Encrypted: i=1; AL+hErEV9GV+aSeQVgoietl7YBc2w8ywgKvRelTx5gomS4RocqoRN7YSRzQqiu/FL05mzKofbXO6dRib5hWoNu/fwsiAFNo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H7za375/GYjsgiz2uzHOHSG4SL3cLPnHGxGRWLkh60Sj7M3q5
	JAe35edRWKyJnqe5Rp2MrVSmaTirG0JyGeMeXJBRoR9ikdbOim4nFB6e
X-Gm-Gg: AZFdTZfX7vyrKHSZOtFR+U05UmfO2Bw513IC8+foldub4s1QOl+PAl7X/qpJgqsGyED
	IqdyDCXj3CCWmziUZk7+US4ctY9hVZcW/flCE6Evfn81d7bdjYaQ3QyiVBPUevQKVK4FyUHLWGD
	nIwo06g5fypRWg7DUTG0KXmw1p9SIunpR1nBMEjTGV5FtJ9DQ+SoNtf8VW1gjNnrb6l8iYtwEW8
	YPCpZs6VN/bcnqheNoFuvMvvtF6HaALFSt2w8egfxfk8UL1guZoT/ztVsvsMD6EugOZ3TjZyLPD
	izVQ10Pk9OZYonQDhrOlL3b0qy9PUxeM05alDqYBsdXTvW1WvN75D4GSL13ouFpYiig/67uLpaH
	QKT2DFmAdliXCOPznHwlxlA1RsUU92cgZaETDlddKP6ZlrjrRKLaTXzPMvi+tesxrdDOAgz5IhW
	iPUS/v/Cx/CZu071nAW7yx6jzq55jpI7zXagGh87nog36Lp5Alic4kXcjIrs5uk+zEKCOxs+2QK
	ZZUKET2truQUmEgs2U3BNDy750YCI2417U10IVUDvwX91xVPBsZzDEarY27tHLshIQj5rHsFYf8
	PegyoXAqx6CiptAfa5XhdaIq3OspRS99VpiKwZnpwOoXbRaQohnjp4NvdiiDr01Q
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr158280795e9.30.1796637639004;
        Mon, 07 Dec 2026 02:00:39 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm309532595e9.14.2026.12.07.02.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:00:38 -0800 (PST)
Date: Mon, 7 Dec 2026 10:00:36 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Cc: deduce@gmail.com, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Luis Chamberlain
 <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez
 <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, Aaron
 Tomlin <atomlin@atomlin.com>, Stanislaw Gruszka <stf_xl@wp.pl>, Krzysztof
 =?UTF-8?B?V2lsY3p5xYRza2k=?= <kwilczynski@kernel.org>, Yaxiong Tian
 <tianyaxiong@kylinos.cn>, Tiezhu Yang <yangtiezhu@loongson.cn>, Mitch Hen
 Chez <mitch9654@gmail.com>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules
 when loading them
Message-ID: <20261207100036.09023806@pumpkin>
In-Reply-To: <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com>
	<20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 06 Dec 2026 22:19:15 -0600
Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org> wrote:

> From: Lawrence Lin <deduce@gmail.com>

This commit message is hard to read...

> Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> adding weak function"), ftrace_module_enable() checked every ftrace record
> of a module being loaded with test_for_valid_rec(), scanning the whole
> module symbol table per record under ftrace_lock. Commit 976c208caaf2
> ("ftrace: Speed up module enable by binary searching module symbols") made
> that check binary search a sorted copy of the module's symbol addresses
> instead.
> 
> Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> mcount_loc table") fixed vmlinux at build time, noting that the real
> solution is to not add a weak function into the ftrace table in the first
> place. Modules are not covered by it, and still keep such records: a weak
> function in virt/kvm that arch/x86 overrides inside the same kvm.ko keeps
> its mcount location, has no symbol, and stays in the table disabled as an
> __ftrace_invalid_address___ entry. In an x86_64 distribution build of
> v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has any.
> 
> Do the same for modules when they are loaded. In ftrace_process_locs(),
> after the locations are sorted, find for each symbol of the module, by
> binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> and zero the locations no symbol marked. ftrace_process_locs() already
> skips zeroed locations, so no record is created for them, and
> ftrace_module_enable() no longer has to check records or build a sorted
> symbol array; drop ftrace_mod_syms and the enable-time check. This costs
> one bit per location, about 2 KB for amdgpu,

Where is the 'one bit per location' allocation'?
I can only see a temporary bitmap.

> and O(symbols * log(records)) time once at load.
> 
> On a Ryzen 3 3200U (x86_64, v7.2.5, amdgpu loaded from the initramfs,
> three boots each), amdgpu finishes initializing 6.19 s into boot on the
> unpatched kernel and 2.00 s with this change, and the kernel part of boot
> reported by systemd-analyze drops from 6.65 s to 2.46 s. Loading radeon
> and nouveau, which have no hardware on that machine, goes from 137 ms to
> 64 ms and from 457 ms to 118 ms. available_filter_functions loses the 18
> __ftrace_invalid_address___ entries of kvm; its module entries are
> otherwise unchanged.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lawrence Lin <deduce@gmail.com>
> ---
>  kernel/trace/ftrace.c | 204 +++++++++++++++++---------------------------------
>  1 file changed, 70 insertions(+), 134 deletions(-)
> 
> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 958dd7c9bc8c..bd0a4d582734 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -26,7 +26,6 @@
>  #include <linux/uaccess.h>
>  #include <linux/bsearch.h>
>  #include <linux/module.h>
> -#include <linux/module_symbol.h>
>  #include <linux/ftrace.h>
>  #include <linux/sysctl.h>
>  #include <linux/slab.h>
> @@ -4451,11 +4450,6 @@ static int print_rec(struct seq_file *m, unsigned long ip)
>  	return ret == NULL ? -1 : 0;
>  }
>  #else
> -static inline int test_for_valid_rec(struct dyn_ftrace *rec)
> -{
> -	return 1;
> -}
> -
>  static inline int print_rec(struct seq_file *m, unsigned long ip)
>  {
>  	seq_printf(m, "%ps", (void *)ip);
> @@ -7618,6 +7612,73 @@ static void test_is_sorted(unsigned long *start, unsigned long count)
>  }
>  #endif
>  
> +#ifdef FTRACE_MCOUNT_MAX_OFFSET
> +struct ftrace_mod_locs {
> +	unsigned long *start;

That could probably have a better name (mcount_addr?) and be const.

> +	unsigned long count;
> +	unsigned long *valid;
> +};
> +
> +/* Mark the locations that lie at most FTRACE_MCOUNT_MAX_OFFSET after @addr. */
> +static void ftrace_mark_valid_locs(void *data, unsigned long addr)
> +{
> +	struct ftrace_mod_locs *locs = data;
> +	unsigned long lo = 0, hi = locs->count, mid, ip;
> +
> +	/*
> +	 * ftrace_call_adjust() moves a location forward by at most
> +	 * FTRACE_MCOUNT_MAX_OFFSET, so start looking that far before @addr.
> +	 */
> +	while (lo < hi) {
> +		mid = lo + (hi - lo) / 2;
> +		if (locs->start[mid] + FTRACE_MCOUNT_MAX_OFFSET < addr)
> +			lo = mid + 1;
> +		else
> +			hi = mid;
> +	}
> +
> +	for (; lo < locs->count; lo++) {
> +		if (locs->start[lo] > addr + FTRACE_MCOUNT_MAX_OFFSET)
> +			break;
> +		ip = ftrace_call_adjust(locs->start[lo]);
> +		if (ip >= addr && ip - addr <= FTRACE_MCOUNT_MAX_OFFSET)
> +			__set_bit(lo, locs->valid);
> +	}
> +}
> +
> +/*
> + * A weak function overridden within its module keeps its mcount location but
> + * has no symbol. Zero such locations before they become records, as sorttable
> + * does for vmlinux: keep only those with a symbol at most
> + * FTRACE_MCOUNT_MAX_OFFSET before them.

That is hard to read as well. Maybe:
	Discard 'mcount locations' that are more than FTRACE_MCOUNT_OFFSET from
	a symbol. They are usually caused by weak symbols. 

David

> + */
> +static int ftrace_zero_weak_locs(struct module *mod, unsigned long *start,
> +				 unsigned long count)
> +{
> +	struct ftrace_mod_locs locs = { .start = start, .count = count };
> +	unsigned long i;
> +
> +	locs.valid = bitmap_zalloc(count, GFP_KERNEL);
> +	if (!locs.valid)
> +		return -ENOMEM;
> +
> +	module_kallsyms_on_each_addr(mod, ftrace_mark_valid_locs, &locs);
> +
> +	for_each_clear_bit(i, locs.valid, count)
> +		start[i] = 0;
> +
> +	bitmap_free(locs.valid);
> +	return 0;
> +}
> +#else
> +static inline int ftrace_zero_weak_locs(struct module *mod,
> +					unsigned long *start,
> +					unsigned long count)
> +{
> +	return 0;
> +}
> +#endif
> +
>  static int ftrace_process_locs(struct module *mod,
>  			       unsigned long *start,
>  			       unsigned long *end)
> @@ -7651,6 +7712,9 @@ static int ftrace_process_locs(struct module *mod,
>  		test_is_sorted(start, count);
>  	}
>  
> +	if (mod && ftrace_zero_weak_locs(mod, start, count))
> +		return -ENOMEM;
> +
>  	start_pg = ftrace_allocate_pages(count, &pages);
>  	if (!start_pg)
>  		return -ENOMEM;
> @@ -8036,129 +8100,8 @@ void ftrace_release_mod(struct module *mod)
>  	}
>  }
>  
> -#ifdef FTRACE_MCOUNT_MAX_OFFSET
> -/*
> - * ftrace_module_enable() validates every record with test_for_valid_rec(),
> - * which walks the whole symbol table of a module for each address in it, so a
> - * large module loads in quadratic time.  Search a sorted copy of the symbol
> - * addresses instead, the way get_symbol_pos() searches the kallsyms table.
> - * The array is an accelerator only; records it cannot resolve are tested the
> - * old way, so the verdict does not change.
> - */
> -struct ftrace_mod_syms {
> -	unsigned int	nr;
> -	unsigned long	addr[];	/* sorted, @nr entries */
> -};
> -
> -static int ftrace_mod_syms_cmp(const void *a, const void *b)
> -{
> -	unsigned long va = *(const unsigned long *)a;
> -	unsigned long vb = *(const unsigned long *)b;
> -
> -	return (va > vb) - (va < vb);
> -}
> -
> -static struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
> -{
> -	struct mod_kallsyms *kallsyms;
> -	struct ftrace_mod_syms *syms;
> -	unsigned int i, nr = 0;
> -
> -	/*
> -	 * mod->kallsyms stays valid until do_init_module() replaces it later
> -	 * in this thread, so no RCU read-side section is needed.
> -	 */
> -	kallsyms = rcu_dereference_raw(mod->kallsyms);
> -
> -	if (!kallsyms || kallsyms->num_symtab < 2)
> -		return NULL;
> -
> -	syms = kvmalloc(struct_size(syms, addr, kallsyms->num_symtab),
> -			GFP_KERNEL);
> -	if (!syms)
> -		return NULL;
> -
> -	/* The symbols find_kallsyms_symbol() would consider. */
> -	for (i = 1; i < kallsyms->num_symtab; i++) {
> -		const Elf_Sym *sym = &kallsyms->symtab[i];
> -		const char *name = kallsyms->strtab + sym->st_name;
> -
> -		if (sym->st_shndx == SHN_UNDEF || !*name ||
> -		    is_ignored_kernel_symbol(name))
> -			continue;
> -
> -		syms->addr[nr++] = kallsyms_symbol_value(sym);
> -	}
> -	syms->nr = nr;
> -
> -	if (nr > 1)
> -		sort(syms->addr, nr, sizeof(syms->addr[0]), ftrace_mod_syms_cmp,
> -		     NULL);
> -
> -	return syms;
> -}
> -
> -/* The verdict test_for_valid_rec() would give, without walking the table. */
> -static bool ftrace_mod_rec_is_valid(struct module *mod,
> -				    const struct ftrace_mod_syms *syms,
> -				    struct dyn_ftrace *rec)
> -{
> -	unsigned long base, best;
> -	unsigned int lo, hi;
> -
> -	if (!syms)
> -		return test_for_valid_rec(rec) != 0;
> -
> -	/* A record is in executable memory; anything else kallsyms answers. */
> -	if (within_module_mem_type(rec->ip, mod, MOD_TEXT))
> -		base = (unsigned long)mod->mem[MOD_TEXT].base;
> -	else if (within_module_mem_type(rec->ip, mod, MOD_INIT_TEXT))
> -		base = (unsigned long)mod->mem[MOD_INIT_TEXT].base;
> -	else
> -		return test_for_valid_rec(rec) != 0;
> -
> -	/* The closest address at or below @rec->ip, if there is one. */
> -	best = 0;
> -	for (lo = 0, hi = syms->nr; lo < hi; ) {
> -		unsigned int mid = lo + (hi - lo) / 2;
> -
> -		if (syms->addr[mid] <= rec->ip)
> -			lo = mid + 1;
> -		else
> -			hi = mid;
> -	}
> -	if (lo)
> -		best = syms->addr[lo - 1];
> -
> -	/*
> -	 * No symbol, or only ones below @base: let kallsyms_lookup() answer,
> -	 * as it also looks in the BPF and ftrace trampoline tables.
> -	 */
> -	if (best < base)
> -		return test_for_valid_rec(rec) != 0;
> -
> -	return rec->ip - best <= FTRACE_MCOUNT_MAX_OFFSET;
> -}
> -#else
> -struct ftrace_mod_syms;
> -
> -static inline struct ftrace_mod_syms *ftrace_mod_syms_alloc(struct module *mod)
> -{
> -	return NULL;
> -}
> -
> -static inline bool ftrace_mod_rec_is_valid(struct module *mod,
> -					   const struct ftrace_mod_syms *syms,
> -					   struct dyn_ftrace *rec)
> -{
> -	return test_for_valid_rec(rec) != 0;
> -}
> -#endif /* FTRACE_MCOUNT_MAX_OFFSET */
> -
>  void ftrace_module_enable(struct module *mod)
>  {
> -	struct ftrace_mod_syms *syms __free(kvfree) =
> -		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
>  	struct dyn_ftrace *rec;
>  	struct ftrace_page *pg;
>  
> @@ -8196,13 +8139,6 @@ void ftrace_module_enable(struct module *mod)
>  
>  		cond_resched();
>  
> -		/* Weak functions should still be ignored */
> -		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
> -			/* Clear all other flags. Should not be enabled anyway */
> -			rec->flags = FTRACE_FL_DISABLED;
> -			continue;
> -		}
> -
>  		cnt = 0;
>  
>  		/*
> 

