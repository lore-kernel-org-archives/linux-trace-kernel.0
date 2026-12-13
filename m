Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198815;
	b=sO413a9tVkjmRjCB1vDqps0HU94RsqocK+HmHwS+uZKvCmEl2H8z16UG+kMs22gZuss2
	 D+rqBE0L9BXytsw6w6Qdss733ma3jRTN0OrrKEO0h7Jr3YJSxI80bp2avKHbGUa2pP8Bj
	 K5aQv8iFb7WByM6J2wMwhsx9Jal5V3nBiYLInUsmMcnqjCTawO2czltnxeQ5hmuze6hze
	 Z6EVzQsQCTsftoU6gb+zhsJVrgd7OLGN7215UCisWCVdJR43h0Vp3gDdoelBRXgvD+MPJ
	 eAK+6Clk5bmKcvlf/uGDWxcG/cd2aztmsFnijWhl2VaOCxsnFp8YhBghER3woJ5AjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
	b=aLku4Hhj79kyXMDeV/I7GEiIsPXe+gG4a5qoUv8FwdpkzjIHZkSiQJXYsMkIcoTIRzHB
	 QGCD5gUOcOCyM6QyDfcxYzWW5h8DdAxT3Kj5hqEI+/q4TS8UpJlf95tKSaT0o/RYRGVDe
	 tKN2rAx2jZZ0gxQn+cgXng8ZQM7Mo2VdRmSXBRA0+VH0paP78O0GHMfXfqCacWITOonhU
	 h3zyn17LsaeyEOEIsSF9RLpERR4Z3jhn8xBxbNmyyZd29iIJltHZPPdLz2Y1VkOZm4+JQ
	 Z/ephE6uuJGhxFR3UnNIhjk9XpMuDckIe22lh5oOc5eKBjwE3dQBaZjLordz9C23ILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTDMaY2v;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DC5606A329
	for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DC5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTDMaY2v
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2045847f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198813; x=1797803613; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
        b=eTDMaY2vZJuWjNcvwyQTkz++a73Pd/meSlI+wXVFo1UzzJBOguoqqzotGUGqFuCw9k
         OIVqK8iR8LaGsOl9Vm7nlwHCBVx+xRS8hZI3T5SGxBOwV6c7B4WgM08ouKS0Rcl1BmfP
         5d1OMwq7KHgu+VMlBdbFI5N9xb+Bf6fNq04136aX5FlBvN318e/9Gab6XmUmdjeT9HB6
         eRjUJINu7eRN6VdAu2J2SXOwDoltUT8Jk7Fn6JBo9EtEignwLQrdAHSHe4Buec8zHd9c
         YGAjqQYZhBdbPa2Ve5YvzsQtP/Z7IGpktrGCftRA16IGfdP75UrBatdfxmQYoJOBARk4
         g0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198813; x=1797803613;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gji/Gbd9y+RKiUcNl4woM31r9fRcQ8as2/p+LWSygAo=;
        b=BctvGwyczh1IaxMmQZOUVeXt6oYf5XudPOmnVxkDXLMZ1HTVxn6M46+EjDsrX+lR5y
         H8x9fZMAdQ5gywoaHzrpLiHsnunL4tSky8GcuZSyZEOsuYsyuf93ce9R0AxZgXSREViN
         F5yNOhRTIRWwHrzXAKqyYtsnJVbi7/v79GSg7TGjaA4cUHfnbmYXSmLMLU2EyQnbZqnF
         6wgW1I8gZ+tr/V0RRX6j67PIoH56CahxBKuhNu/ISe/xYlj2YrCZHEKL9YF+QtYynXfF
         p5yMkgU/B4y5bpkVQl8b7n2Mw64XQH8zoHzeCXu07V+FDT5jX542uW0fX1OZlPbX1YST
         WVWw==
X-Forwarded-Encrypted: i=1; AL+hErGvcm9Odk+OMc83jpQZjrY4wYn63U8AnGYHNx4Wp6wftCqJdVjWBVQKVzZkjewA1DL0Dc7/+Ef+s8O5gS0ltzBsyr0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrlS6vOUIISkNS+u3NiIevFlt7mQH3UAN42dIqHKkd8I+yvOAc
	wDIS9wwkH2pkJ79+B35L1D2l1gVtzCf7EbUWlPc/RY9kbaOh/fcx0SCw
X-Gm-Gg: AZFdTZfICdkIiKIzvKOcjXX5FQ9FOO5ec/QzCr8NNtMelNI2JAsgvjjZpxNoA33OZSi
	rTuAw+HkUlLZ58P63wD4Of1aVpP02E/jwb04L7N5uSg1MaNTzGfm4ZJY4Z5AcL/BvjbAJo+tQCp
	mV8MIU6ELlWE1EdYqUNUmAUVWXpjlaQu4pmLR1usgW+9tHP0FagAbnjZxWM6NuaMHQSXJGthkW9
	IFjVEjgdPxgYOknLZnlwPMP55Q4XfWVjBGeKVo2LSB9i5E4tormZWHiUclEZ49NhXGDauUClzac
	AlhAL/BpRpQaDYwFn/4MVS5KPYQbeX99DvhjKRzCrhfm0gAU56QDGnKThmGXTiZjBspB6TqIkJw
	D2KcRqlM/vmgL4AJ8ISjA4YmIxOsX3O7EBo1o7noueDuVcBnGgfrlV5zTfwMaohyjNAiWREcbzp
	DmGzNIKjblKe97jo3JtsKLuksSAcxMuj2mqxu2PFktH9uWZKFrZ3EA8444rB+FrAbVO+Fxy64+8
	XFJ9IK9nOzC6aFdeWCsXEWR51CJ3anukWA7OmhoUqAV5ey2PmiiYPVdR4WLDMc6I5Ev3738T9ez
	i27lBaDzwac2Q17M
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr8090129f8f.51.1797198812978;
        Sun, 13 Dec 2026 13:53:32 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm5613347f8f.34.2026.12.13.13.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:53:32 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sun, 13 Dec 2026 22:53:31 +0100
To: Alan Maguire <almagui@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>
Subject: Re: [PATCH RFC bpf-next 16/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi inlined functions
Message-ID: <ax8T2-YP9EBihjLL@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-17-jolsa@kernel.org>
 <13a41d3d-7f5d-4779-9093-3c5294acd5ca@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <13a41d3d-7f5d-4779-9093-3c5294acd5ca@kernel.org>

On Wed, Dec 09, 2026 at 08:58:14AM +0000, Alan Maguire wrote:

SNIP

> > +	/*
> > +	 * The location is BTF_KIND_LOC_PARAM type, its size is the size
> > +	 * of the argument and its flags say how to get the argument value
> > +	 * from the vlen number of 32-bit values that follow.
> > +	 */
> > +	t = btf_type_by_id(site->btf, id);
> > +	p = btf_loc_param(t);
> > +	vlen = btf_type_vlen(t);
> > +	flags = p->flags;
> > +
> > +	/* The value needs to fit in u64. */
> > +	if (t->size > sizeof(u64))
> > +		return -EOPNOTSUPP;
> > +
> > +	/*
> > +	 * The argument is constant, stored in the first value, 64-bit
> > +	 * constant is stored in two values in {lo, hi} order.
> > +	 */
> > +	if (flags & BTF_LOC_PARAM_CONST) {
> > +		val = p->values[0];
> > +		if (vlen > 1)
> > +			val |= (u64)p->values[1] << 32;
> > +		if (flags & BTF_LOC_PARAM_ADDR) {
> > +			/* The address is relative to the kernel image start. */
> > +			if (!site->is_vmlinux)
> > +				return -EOPNOTSUPP;
> 
> should we handle the module case here (relative to module base addr)?

as discussed offline I'll send separate fix for that

> 
> > +			val += (unsigned long)_text;
> > +		} else if (flags & BTF_LOC_PARAM_SIGNED) {
> > +			/* Sign extend the constant from the argument size. */
> > +			val = sign_extend64(val, t->size * 8 - 1);
> > +		}
> > +		*value = val;
> > +		return 0;
> > +	}
> > +
> > +	/*
> > +	 * The rest of the locations is based on register, the first value
> > +	 * is its DWARF number.
> > +	 */
> > +
> > +	/* Value stored in two registers. */
> > +	if (flags == BTF_LOC_PARAM_REG && vlen > 1)
> > +		return -EOPNOTSUPP;
> > +
> > +	/*
> > +	 * Fails for registers we don't have value for, which includes
> > +	 * frame base register (BTF_LOC_PARAM_FBREG).
> > +	 */
> > +	err = regs_get_dwarf_register(regs, p->values[0], &regval);
> > +	if (err)
> > +		return err;
> 
> I wonder if we can do better at location encoding time to remove ambiguities around
> fbreg values by removing them from LOC_PARAM representations, replacing them with
> concrete reg+deref+offset. Something like this might work (doesn't require any changes to BTF):
> 
> for each inline site with fbreg usage in parameters:
> 
> 1. Find the frame base of the enclosing out-of-line function, i.e. the concrete 
>    DW_TAG_subprogram containing the inlined subroutine, not the abstract origin.
>    - If it's a register (Clang: DW_OP_reg6/reg7/reg29), substitute that register directly. No CFI is needed.
>    - If it's DW_OP_call_frame_cfa (GCC), look up the CFI row for pc (libdw already does this: dwarf_getcfi()
>      for .debug_frame or dwarf_getcfi_elf() for .eh_frame), then dwarf_cfi_addrframe(cfi, pc, &frame) and 
>      dwarf_frame_cfa(frame, &ops, &nops). For a normal rule you get back a single DW_OP_bregN off, i.e. CFA = reg N + C.
>      If CFA is a complex expression, fall back to no location (0).
> 2. Fold it in. DW_OP_fbreg X becomes reg N with offset C + X:
>    - A param stored as FBREG | DEREF | OFFSET [FBREG, X] becomes REG | DEREF | OFFSET [N, C+X].
>    - An address-of form, REG | OFFSET without DEREF, is handled the same way.
> 
> Would need to be done at encoding time since that's where we have DWARF+CFI.

seems good, the new version will not read arguments in kernel anymore,
but it will probably be useful for user space, which can't resolve
fbreg on its own

thanks,
jirka
