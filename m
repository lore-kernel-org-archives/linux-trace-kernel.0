Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636087;
	b=oKNT+fdamVoP7Kb90zIWjYq7FWj1VF4MxZInJZsTeBG+JYAh5/UQjGoZ0EqMClLDBJHw
	 MqALVtB80+AtXXndoXLF6THM2qThJ8O4kqvtFDqRwGhhFwJo9RSYsZeG1p7eT85W1QSJW
	 MdhGXUHPnCCjK7bffNXcIt8Of0UUcbFTVF3CBzeR9tXw/I0+6LncDfs8zz3GvYION4bVg
	 q/tJ8Sc1+rxMjrxZduN1uyZeMkynkRUVR0RKRIXL5oY76ZoyKBLylFK/NeFNZP6U1jit4
	 +47xVJwruIoIyBzebeWl+gk1CcFknt1jlJiPd5dgqQyBZdt0OXEiCm6qawXRvomZUpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BAibSHb9rad901BNEc3Mp5Z46oBNfE8H4Yihhc7aNJc=;
	b=b8ru28kUdPNWZZpJ+bGxP29PtFsJT4/XT6Nra//kkjz8fRZeVQjuYyh9yniYlt8sMivv
	 J35COXY81l0WXJp0BgrE/ZAfLwG+QPrsDrhGEVuKWC1kgB2SY99FAgWXV1hxcUCVMDuMU
	 XYMkJHlkWmN6sxCPUv8tpnAQgvqSWLZf2WsZylDv+RS2ITltnYsnIukRbAeJngGpaMJ+/
	 5FR6gFA7lGv0f81phKQSu99jDd+rxmOGsXBppC0w7wZlGwAMOiu22vcEXxITwRUnM4awr
	 El4QF30JtBTe+Q7uSTA1NGnz/LJKTPzEMrVE9zKbY7HFY6aAwJiQ/R7hiNczN/bLzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgndV8NN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EBA606A31F;
	Wed, 30 Dec 2026 13:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgndV8NN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2CB1F000D9;
	Wed, 30 Dec 2026 13:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636087;
	bh=BAibSHb9rad901BNEc3Mp5Z46oBNfE8H4Yihhc7aNJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SgndV8NNprXZDf34CkV5q0uSWmavE1YUu75GGqfl71futEMgOHssC7Q0HSi0NC/P5
	 sCrtKXJ2d2T+0AI/Qd9K7KgXY7RQHja5aw3Tvi5hq3XT2ntOl+WT4x7dXC9DAjsUKG
	 /yWD5ajaoJ6v/rcm4e/Cc7ZNlvIHAn8k1B2v1vV1m089F4um8xn7pRDVqBlxj7dgWu
	 8v/70BAKGVfY4OAJkK4DEDbtM9OO6ve2v6dWifejBjLcpXLIA8nYmz5t2nCk6HHFkM
	 ZjzpZiujWUf7LpCan8LnV4T7hnC3DPZVIk86JFouEc0E3xb0zCqige6MygFuAz54v/
	 9w30RPtISuCpw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 23/26] fprobe: Document in-place sorting of @syms in register_fprobe_syms()
Date: Wed, 30 Dec 2026 22:08:04 +0900
Message-ID: <undine-1798636084949522771-299b2f8a8af2e728@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291896@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-24-mhiramat@kernel.org> <sashiko-outbox-291896@kernel.org>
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

On Tue, 29 Dec 2026 17:10:22 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] fprobe: kernel-doc Note: in register_fprobe_syms() captures
>   Return line
> --
> 
> commit 50bde00fe139f3ad2447b5f6a3c6e91a9742157c
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Document in-place sorting of @syms in register_fprobe_syms()
> 
> This commit updates the register_fprobe_syms() kernel-doc comment to
> document that @syms is sorted in place and must be a writable array.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 96bfc11c8409a..ee61837350c30 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> > @@ -1117,12 +1117,15 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
> >  /**
> >   * register_fprobe_syms() - Register fprobe to ftrace by symbols.
> >   * @fp: A fprobe data structure to be registered.
> > - * @syms: An array of target symbols.
> > + * @syms: An array of target symbols. Note that this array is sorted in place.
> >   * @num: The number of entries of @syms.
> >   *
> >   * Register @fp to the symbols given by @syms array. This will be useful if
> >   * you are sure the symbols exist in the kernel.
> >   *
> > + * Note: @syms is sorted in place before symbol lookup, so callers must pass
> > + * a writable array and must not rely on its element order being preserved.
> > + *
> >   * Return 0 if @fp is registered successfully, -errno if not.
> 
> [Severity: Low]
> Does the "Note:" prefix cause kernel-doc to pull the "Return 0" line into a
> Note section?
> 
> KernelDoc.is_new_section() in kdoc_parser.py treats "Note:" as a section
> header that persists across blank lines.  Since "Return 0 ..." has no colon
> after "Return", the generated fprobe documentation places the return-value
> description under the Note heading.
> 
> Using "Return:" on the return line, or avoiding the "Note:" prefix (for
> example, "Note that @syms ..."), would keep the return description out of
> the Note section.

Good catch! Let me fix to add Return: line.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
