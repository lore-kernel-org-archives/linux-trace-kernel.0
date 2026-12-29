Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543499;
	b=MUXBh0Dnn12ZO65ik0d2za2CbEnOXwCAGe1NNMeNCoqc5ZymsKJjkiRx5u25zt/j4OFI
	 thKwjPKP1znAWjjn8/55qECpJ+2ewGxlexd5X6rigqDRZ8yuU6WITUh6BqK9qderCqwda
	 aWhbljxBLZEtbe1otcAaWcDsmLhVeOn+uLHEfQSPqz1gAXiOJxE34FXuqmzrmQTKeeNg8
	 +G6Z7f6uLXtOWqjj5cdLs2mNzLXYaY2AYmjQDoXY1NagtLy5s2R+XM9sXWGeATovr0QVU
	 B8xbULQz9NxYnvcz/PVAnBUUrNJPl5GtDgvUt9z1NwhISTkE6/JStq8aPbfqW+pTG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bXFfK7kfcN7ChmqrpVrh0mFSnDoFv36nMAYeTLIbeCs=;
	b=w31b2gVk0atSyZqg1RXlzUIpDafc6bnKuHUM/uMEjKeuYuj+SGvGvevnbHrVmE2IyI3c
	 z/jrjJofBVomLCJodMkCdhixe7D10mr+P4NHnSpeHGpTVcuKYq38Jcv4BQ7dMLdoEbaqc
	 C9OwTnPcU9bsuK919CgZY9UmfC3Vb2QQX2cEG8z5p79JtbKVME0hVtjxNPwH6vBi8RZkQ
	 XVZwnA8W4ZBiknY4usgm7X+bEjPg1rxWLyYjBXj6IVwC3cayfpX/16bnKmK6tXjIk7S9u
	 aNFS7k6Og2/LRvan1OmkcGmTLATQRQqJ0ZY7F+fjD35FBQKD9XI5/JACawGnhxmE82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0Nimojj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED75606A330
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0Nimojj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E977F1F000D9;
	Tue, 29 Dec 2026 11:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798543499;
	bh=bXFfK7kfcN7ChmqrpVrh0mFSnDoFv36nMAYeTLIbeCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K0NimojjOocp55JdpDb9elJfE/QyQMa3bTwotb/ZcjnGmZOXUSVWwdI7IVZ115NMD
	 Old082uVzOlWWCnWFFHIwTYm2d22+B8o5TwA8DxfUMEWRlzjAT0QDiWI3iCok8pQ7K
	 EnV9FxmZoRXhSlKmu9Uj/lJ4yJF50EGTGsBOYAasK5mkRLoseuAzXDebzbWwJSsMvi
	 kz4u9mUK/oo0CuU4btUI/kgBqQlvXZi+4wIXbum9BTuv1BSHEdWdMaYIzcJ4eYBfSj
	 4Q4dSJeEIK/wx9C4hzCzClyV9ifM8Yh13X8RDp2VQLLV2bKz5LjOsN54NyCiI6cDFu
	 0nfzHrk9Do0Vw==
Message-ID: <sashiko-outbox-291409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] riscv: kprobes: call set_memory_rox() for kprobe insn
 page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tianyu Li" <lty2wxm@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261229111441.7479-1-lty2wxm@gmail.com>
References: <20261229111441.7479-1-lty2wxm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:24:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] riscv: kprobes: set_memory_rox() marks linear map X and
  doubles TLB flush
- [Low] riscv: kprobes: alloc_insn_page() splits 64-bit linear-mapping
  hugepages
- [Low] riscv: kprobes: Fixes trailer misattributes bug to 4d7b321a9ce0
--

commit 568b61b0bbe67937fa2618757db912860fd4711b
Author: Tianyu Li <lty2wxm@gmail.com>

> riscv: kprobes: call set_memory_rox() for kprobe insn page
>
> On RISC-V, commit 4d7b321a9ce0 ("riscv: extend execmem_params for
> generated code allocations") dropped the arch-specific alloc_insn_page()
> and relies on the generic execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE).
>
> When CONFIG_STRICT_MODULE_RWX is enabled, EXECMEM_KPROBES allocates a
> vmalloc page with PAGE_KERNEL_READ_EXEC, but __vmalloc_node_range() only
> sets permissions on the vmalloc mapping and does not update the linear
> mapping alias of the underlying physical page. On riscv64 (7.4-rc6),
> registering a kprobe using an XOL slot (e.g. vfs_read+0x10) adds a 4K
> RX vmalloc PTE in /sys/kernel/debug/kernel_page_tables while leaving the
> corresponding linear mapping entry untouched and writable (RW).
>
> This leaves a writable direct-map alias to an executable kprobe
> instruction page, breaking W^X enforcement. arm64 fixed the same issue
> in commit 195a1b7d8388 ("arm64: kprobes: call set_memory_rox() for
> kprobe page") and commit 0ec364c0c95f ("arm64: kprobes: check the return
> value of set_memory_rox()").
>
> Override alloc_insn_page() on CONFIG_MMU to call set_memory_rox() when
> CONFIG_STRICT_MODULE_RWX is enabled, preserving the behavior of
> commit bdc46e507b59 ("riscv: mm: make EXECMEM_KPROBES writable without
> CONFIG_STRICT_MODULE_RWX") when CONFIG_STRICT_MODULE_RWX is disabled, so
> that __set_memory() splits and updates the linear mapping alias
> accordingly. Check the return value of set_memory_rox() and free the
> page on failure.
>
> Fixes: 4d7b321a9ce0 ("riscv: extend execmem_params for generated code all=
ocations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tianyu Li <lty2wxm@gmail.com>

[Severity: Low]
Should the Fixes tag point to cdd1b2bd358f ("riscv: kprobes: Implement
alloc_insn_page()") instead?

Commit 4d7b321a9ce0 ("riscv: extend execmem_params for generated code
allocations") only moved the existing PAGE_KERNEL_READ_EXEC
__vmalloc_node_range() allocation into execmem_params without changing its
linear-mapping permissions.  Citing the later refactoring can prevent
stable backporting to older LTS branches such as 6.6.y.

> diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probe=
s/kprobes.c
> index 5efa64e19c3db..76dff89d38cf6 100644
> --- a/arch/riscv/kernel/probes/kprobes.c
> +++ b/arch/riscv/kernel/probes/kprobes.c

[ ... ]

> @@ -19,6 +21,23 @@
>  DEFINE_PER_CPU(struct kprobe *, current_kprobe) =3D NULL;
>  DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
> =20
> +#ifdef CONFIG_MMU
> +void *alloc_insn_page(void)
> +{
> +	void *addr;
> +
> +	addr =3D execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
> +	if (!addr)
> +		return NULL;
> +	if (IS_ENABLED(CONFIG_STRICT_MODULE_RWX) &&
> +	    set_memory_rox((unsigned long)addr, 1)) {
> +		execmem_free(addr);
> +		return NULL;
> +	}
> +	return addr;
> +}
> +#endif

[Severity: Medium]
Does calling set_memory_rox() here mark the 64-bit linear mapping alias
executable and double the TLB shootdown cost?

Under CONFIG_STRICT_MODULE_RWX, execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE)
already maps the vmalloc page with PAGE_KERNEL_READ_EXEC.  RISC-V uses the
generic set_memory_rox() helper, which runs set_memory_ro() followed by
set_memory_x().

Because __set_memory() applies both masks verbatim to the 64-bit linear
mapping alias, the redundant set_memory_x() sets _PAGE_EXEC on the direct
map, breaking the PAGE_KERNEL_READ invariant for text aliases.  It also
triggers a second global flush_tlb_all() broadcast on RV64 SMP.

Calling set_memory_ro((unsigned long)addr, 1) instead clears _PAGE_WRITE
on the linear mapping alias without making it executable and avoids the
extra pass.

[Severity: Low]
Will calling __set_memory() on unpooled 4KB EXECMEM_KPROBES allocations
permanently shatter 64-bit linear-mapping hugepages?

Each alloc_insn_page() call takes an arbitrary order-0 physical page and
runs split_linear_mapping(), permanently breaking the containing P4D, PUD,
and PMD direct-map entries down to 4KB PTEs without re-coalescing on free,
reducing direct-map dTLB reach for unrelated kernel memory.

Because arch_remove_kprobe() is currently empty on RISC-V, repeated kprobe
attach/detach cycles keep allocating new pages and scattering these splits
across physical RAM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229111441.7479=
-1-lty2wxm@gmail.com?part=3D1
