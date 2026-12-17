Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499824;
	b=PhDv0eoG8y3UPv2klXrGJu5JEaoOKpABAMdjmdcrZe2+yfy8oyXAULOQ7A7A4+s6jcj3
	 vJ9S7u0lFllGL4rtwZkS2ug28zrMDG2QiKN6FfQMWSJrm/7ERiZZiJa+qoVzqKzNcVKMK
	 Uv20eR0eseyjrCtsqkX/1mu3P7TJNtl5GPMiV9hTB/Z+0B1b24KDAUGP5QkKf+r4faDDD
	 9aA9Xy++MsZovZA8pu8d/ZbwoKsbyHRQ6ZHRtgl3GWXm+glk+qKbPl6V7a/mVRzSdjFGG
	 TY/olQhXic+Kmtc5MHPSlDvoNQtaYx5Vzirg/V7bTfqz6AiV3AeGXsl4Jet8ESL5v3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499824;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uKLD9iUkycY9gIAijR0gUyFlPvsHuu3cBp/80xcJIpU=;
	b=U4oJpyWn0V+oX5fcycUacuzpMqWBQG8/YSUH7A4+UPPllQ08AxXQ3g53TYWnfIqWTV/X
	 kXQxMygXEl84Nf88h1ezyAt/mY5IvwAsSdUau0oaRHd1ab/yX7HKZHWv7k65o5OJWtxFE
	 GTDRMrO2QYtP1pShK1c/UhGTcv3XWLbBcz4sRxmjUmIHCT+0rnsNpnjSfGd9/7LpGrJvg
	 m08X6Bmo25FInP+fKWs/qxoWBhFLBzaqBuD92+gAW2o/K5Ck+ZoxgfgyMUjBSsdcjIqTf
	 Qhm++nynKC2fnbQWaOo5Qmg42SwZICmm7OpS3vrLrgW7Lhiqw6loM6Pe99X2VZMJrgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYTcbSNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640F2606A688
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EYTcbSNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041471F01564
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499824;
	bh=uKLD9iUkycY9gIAijR0gUyFlPvsHuu3cBp/80xcJIpU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EYTcbSNIZdxSg/kqGAJT2vtKVBDpWVaoFVvnU70XjhXrpG+EFkSaU7CFHXJVNylnf
	 ERvnGLskAHXbnQzbmB68Y7mFgUvcxtXcTHp278c89xlU1Ctn7xS9mjxt688gcs22F0
	 DBJaNDAiuy1ffQQsjW1Tubpq5L7eq2JpSiY5PM0Re85iBHZ/eH2psM7QnbKPw46OFe
	 1P7uGpN8cWoI40MQTh2pWDUfKdS7gVxDx2XpHdRBA5pKkXzkt582q6wZpYZSPUgAgH
	 TYV1JQP/KRYujb/jrNTzVTf0P6hkE187vtOpT2P25wV5JBwaiaCADlNMuzcnTy6bOz
	 xsKOZ6yvghZRw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so91174466b.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:30:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHluB7OL6G7cuxowARGTbRJN+Ud21BDH8wW0J06IdUF9GCJ5sJs5Zt0N2gLAmCMbfQ1hpbL1cPMX1G3N34oOhetQz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg5pznRZpoH9ry2ykmDqLbVrzT1FIHOJY9UpP8wB+1YvOvDHbD
	wNmueW4Enqxalae4rPYr4xVwcxMFNlK8OOyL+kSAon0iV1sKHneT3SOpeSe/6/nEQiHArNKQcWu
	rOPxj6cHxW9jjzgZjGqU9fXNklqQdN9E=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id
 a640c23a62f3a-c56a3789da0mr79148466b.49.1797499822705; Thu, 17 Dec 2026
 01:30:22 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206053133.302153-1-cui.tao@linux.dev>
In-Reply-To: <20261206053133.302153-1-cui.tao@linux.dev>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:30:10 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6tfDxLz1As+9VMq+Yg2RhhL8q43vzTSb=C1yBGYMfCjA@mail.gmail.com>
X-Gm-Features: Aa3M54pB6FNCPzJoS4LPMlq-UleRBADUVTBRCNuFw2Ohlbro84O4qBlsTA7H2Lw
Message-ID: <CAAhV-H6tfDxLz1As+9VMq+Yg2RhhL8q43vzTSb=C1yBGYMfCjA@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: ftrace: Fix return address offset in graph tracing
To: Tao Cui <cui.tao@linux.dev>
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	kernel@xen0n.name, hejinyang@loongson.cn, zhangqing@loongson.cn, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, stable@vger.kernel.org, 
	Tao Cui <cuitao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Sun, Dec 6, 2026 at 1:31=E2=80=AFPM Tao Cui <cui.tao@linux.dev> wrote:
>
> From: Tao Cui <cuitao@kylinos.cn>
>
> Enabling the function graph tracer on LoongArch breaks tracing: the
> recorded call tree does not match what the traced function actually
> calls, and set_graph_function cannot scope the trace to the requested
> function.  With set_graph_function set to vfs_write, the tracer
> records a bogus vfs_write frame whose children are unrelated IRQ
> handlers:
>
>   0)               |  vfs_write() {
>   0)               |    irq_enter_rcu() {
>   0) ! 130.380 us  |      irqtime_account_irq();
>   0)               |    handle_cpu_irq() {
>   0)               |          hrtimer_interrupt() { ...
>
> Worse, for shallow frames the tracer writes 8 bytes below the thread
> stack, and LoongArch has no VMAP_STACK, so neighbouring kernel
> allocations get corrupted.
>
> The offset of the saved return address is computed by
> ftrace_get_parent_ra_addr(), which scans the function prologue for the
> "st.d ra, sp, imm" instruction.  is_ra_save_ins() only accepts a
> non-negative imm, so the slot is sp + imm, but the offset is evaluated
> as -((1 << 12) - imm), i.e. imm - 4096: the tracer reads the parent
> address from, and stores its return hook 4096 bytes below, the real
> slot.
>
> Compute the offset directly from the encoded immediate.  The graph
> tracer then records the scoped subtree:
>
>   1)               |  vfs_write() {
>   1)               |    rw_verify_area() {
>   1) ! 125.050 us  |      security_file_permission();
>   1)              |    }
>
> This path is reached only through the function graph tracer; plain
> function tracing passes the parent address in registers.
>
> Fixes: dbe3ba3018ec1fc5 ("LoongArch/ftrace: Add basic support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
>  arch/loongarch/kernel/ftrace.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/arch/loongarch/kernel/ftrace.c b/arch/loongarch/kernel/ftrac=
e.c
> index 8c3ec1bc7aad..acdd5f1f8426 100644
> --- a/arch/loongarch/kernel/ftrace.c
> +++ b/arch/loongarch/kernel/ftrace.c
> @@ -36,7 +36,7 @@ static int ftrace_get_parent_ra_addr(unsigned long insn=
_addr, int *ra_off)
>                 limit--;
>
>                 if (is_ra_save_ins(insn))
> -                       *ra_off =3D -((1 << 12) - insn->reg2i12_format.im=
mediate);
> +                       *ra_off =3D insn->reg2i12_format.immediate;
>
>         } while (!is_stack_alloc_ins(insn) && limit);
>
> --
> 2.43.0
>
