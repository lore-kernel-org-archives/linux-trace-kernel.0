Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003683;
	b=QySLQufMUszs86iFozBnQfUGeWysVex2X3L2MmfzfbeQiNH4HazmBJh1OQW1P2PVUDOz
	 52jr23G4OhI4zpRAU5SbgAKoiTVe//w+WcdG+od97ZzC8lt6Dcz9JtTa+BYscd72r7YJ7
	 W11oPZ83EMCPYHwHDgr4C5AUi+YncRsDLva9F7/OHqVNLE/5DLtZx5cpMLka8sUfCV8ic
	 mgjpxJNYTfbxmxOInAkWtseicXpy7K/RGEJmeTigUmDa1A3u5mZKEhw6v1PpAT6wiQyid
	 eIIVIgr5SKfp7lgkSiMfuVu4Eq87+ZC9ct22XzEbLu+NqqjpJx6NtupLiC6J5/oi3EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c6CwHP5WeVY1AoIa+WAmcjEhOEh5HZYE/ZZ+2vqtoZQ=;
	b=ZiZ8sR8dwE92J3FABXK4TQOfw3UisLM8XYEJJeiL9HGugZD89nL9hAvTxa84F82XoWZX
	 PUKCWqwD/P+yzWFhQSFGAjwewLEcQIsun9sRVofC024xvUEOViQjhaR/0bvtiRLANLNa3
	 DCbbxae7Knnmz1B/BEmI391PMcOLkDO7N27fhq30qdbHPOwN0McTRhHjvWXBJ+Wy0wMqH
	 FV/CsEINoWHoqaQ0p1Zia3NPQkW+bHc/ShxYT3fTKBBKykP35D92SNn5liTvRge3R2Oqi
	 uy6iP3DG9naSQAeJPed6Vw19vlkKbrInesfWrTJmwtEKf+4Wgqn2An/eCfjnuGTc4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jORNdWVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE4B606A31C;
	Mon, 30 Nov 2026 01:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jORNdWVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544A91F00896;
	Mon, 30 Nov 2026 01:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003682;
	bh=c6CwHP5WeVY1AoIa+WAmcjEhOEh5HZYE/ZZ+2vqtoZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jORNdWVwZqgDV6p/sv7yIb4wgkiiT1Kt+f2QNEjPOBMTLWBoHO1VGUta/PxHbV66Q
	 mB/5s2h7L9W+9cxP2HgG0dhUljfJF7Vbugeic4NhLWkI7ehJ81noL/CyxsmraHsF8q
	 P/AYb6g9JzxRgfErEOg6GNSmyNkAibP3jXpxE+qYF8UQDM+9m/WTvoOmwhM3n6GoA+
	 B1STXYn4GTDr1Z28iqitTiKjcgRxE9UInKUp6wTKUxMLYWFOT+Ovp+ikA1v9MIiPk/
	 pkR5zrr+rKewaS1xmgDg9O5GIs4iBSeuLpJcWNAqb6LiiTjt+2nbA2voHEOLp3vQzR
	 p8uNQXGe0Tl+A==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Oleg Nesterov <oleg@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Guo Ren <guoren@kernel.org>, Pekka Enberg <penberg@kernel.org>, =?utf-8?q?Patrick_St=C3=A4hlin?= <me@packi.ch>, linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, Palmer Dabbelt <palmerdabbelt@google.com>, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 1/3] riscv: kprobes: fix out-of-bounds read in riscv_probe_decode_insn
Date: Mon, 30 Nov 2026 10:54:37 +0900
Message-ID: <undine-1796003677244375951-a71b6d049d6715b9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261129-probes-in-lrsc-v6-1-f97e90cf07cf@mobileye.com>
References: <20261129-probes-in-lrsc-v6-0-f97e90cf07cf@mobileye.com> <20261129-probes-in-lrsc-v6-1-f97e90cf07cf@mobileye.com>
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

On Sun, 29 Nov 2026 13:09:15 +0200, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com> wrote:
> riscv_probe_decode_insn() can trigger an out-of-bounds page fault
> when probing a 16-bit compressed instruction at the end of a page.
> 
> arch_prepare_kprobe() safely reads 16-bit parcels into p->opcode, but then
> passes p->addr to riscv_probe_decode_insn(), which unconditionally
> dereferences *addr as a 32-bit probe_opcode_t
> 
> If a 16-bit instruction sits in the last two bytes of a mapped page next
> to an unmapped page, the 32-bit read of *addr crosses the page boundary
> and faults.
> 
> Passing &p->opcode instead of p->addr to riscv_probe_decode_insn()
> (as arch_uprobe_analyze_insn() already does) avoid reading past the
> instruction.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-812af091-20d1-4915-97a6-741f51e07022
> Fixes: c22b0bcb1dd0 ("riscv: Add kprobes supported")
> Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

Looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  arch/riscv/kernel/probes/kprobes.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
> index 9e2afabf94e8..63ee5066def5 100644
> --- a/arch/riscv/kernel/probes/kprobes.c
> +++ b/arch/riscv/kernel/probes/kprobes.c
> @@ -85,7 +85,7 @@ int __kprobes arch_prepare_kprobe(struct kprobe *p)
>  		p->opcode |= (kprobe_opcode_t)(*insn) << 16;
>  
>  	/* decode instruction */
> -	switch (riscv_probe_decode_insn(p->addr, &p->ainsn.api)) {
> +	switch (riscv_probe_decode_insn(&p->opcode, &p->ainsn.api)) {
>  	case INSN_REJECTED:	/* insn not supported */
>  		return -EINVAL;
>  
> 
> -- 
> 2.43.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
