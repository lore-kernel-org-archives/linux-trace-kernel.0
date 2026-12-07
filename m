Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=UhvQu1cREj1VKs7iev3/oY5W94+FfEbUHTUtpYv55ervG3fkrlJUnaAdjE8vhTJ875DY
	 U+PLKMfRGB8FCXE1dN/AXg71dseJ7QOOXEg1x0Uf/fG/lF1V7qBOqJ3nPUhc8AV2eQoZw
	 U5E1o0AY6Xr97DUaZbBjkuww87zb4/uhNzv7AfPIhvGXGsPXAUE/8y2+s2B+CsirftPrh
	 SZX4abGbyfUdM9ChnBLWjDI3o1LEXJALc7G359LZdikq4ZBnimlPygy4NRxZtpujuqH7O
	 7SaCPdzoHKqidIxq6TLppQKFQ9zCS+mGoeBpLLnajeSoRPkCbayPWGyHjZxEhBU+ufg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=HybvlCdJ6uSi/zinAbrXSh+Ug2yur81xVm563HTvVRC+uOfHaT8R2052BMuy19mc3xoq
	 J21r2r5yu1IBQagR6FWAg+uksm0V71mb0ED3o61KPF7RaeVUgMX3FYQ6dxl5xXpjiprks
	 xs914EgtyqfQqbh/RBaiD6JrUus8mR3eawLCfuraWzkvfvFyQW60mKd+BLl3QiUurGduR
	 PY1toT95qafHKZU+kOwLpJdvMditd4f52s7DxihXwlGIJG2Km95F00p4pBbeHxzdZJ6Ax
	 ytwc3qVZGpTxuWfBCI7VQVp6LO9Y4cjBeRcrbwPLxjzdtJHcTwaskUZCPoYYOd3wCSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD62606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD62606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so41931cf.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=SfAJGK998qocWZUJVOLsGSflY4uEqY69DZ/16w3O75AcWhRKkNUaaYKHwmSaOtIfTV
         VmSvHV8W74F+3D9M2P3kQlHHE4gNdvN3McoGCxyB0Zx51EdNgeoNDdkABm3EWtbyr08G
         nKedF9MljeZrW2178W7GFHcajI4EQ7ub2NeLndOpTyH9lSNwxdOy9tVu2bLXKdqvh3pt
         GyOSycAbQ03ml55rdxqaVheyyUKKbTLQnNrEnyNYU72XedeI+EvIM8s/XHqWK2CbMgiv
         AOHSOrbSxo4+fCEZ7Kuf2Z16NiNWEtfYHoXHx7ZZF/CUcWV6cidsWWredR23wKbe/gB+
         N8hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=8SSp2yVBmJ0LxZ3JpzC1T/ohbS35LyEC/DzJ1+cIOto=;
        b=NKs2KvcCI3DaI3E+ac6iDdVRFRAy7HMTV/iyofHvBx8PvQxnRl1qhsqiX/seB64gnO
         qpTGEYOFDOU6pRQtexIgozYAejw/9Iufi/C1IHkR3lCYHJgxgk6f+RmqfBKt0CZnBkxV
         7p/FXcdDDeIQN/JSveqxyp35PpRQQNFjn3hwpsozSny3Ov6KeURjOPkVEAZHsW/6y1Jr
         CUtTzO3XaeVw63zMmshFHQ6HAsaG1Hf28kgom9NXt+0XE8WUY9gOrHE+M6XFBu3Htmyv
         4Ey7Ukfxt7tyHPpEqEbV3CgZk3MAdQ/CRN04mTVrdsT1M+/fqc6jxyk8FFS2MYSA/jKH
         71Ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ANb2Ag+o1dyFOct4T42JmsqPe8wdPxZA8poG7yOrtLmXohFKW5BVHzH1xY/0kX/X7H
         b7kdrx1Rsmpzqo7hx1yuxBC5a2n07GawU8oDzWvM5o6iw6QDpJfTqyC7gCeVq3JkWwEp
         +JGLv49cxCbjoCVRPSl3vtxbEXKGUIpY6FPCf/8WGUIYnbJtRohvPLt9/xuiuD7KikHS
         BKnhNFvH/AdqvTZjw/n5al6yLx41UItMyFDU5fqxTzjjNdVZdOdD44vzTDWv5GJf9EQW
         Zsxp2R26rHIsnagtNqsIF89+nCdVs641CeW5teJPWcg3NCtRWR4CrPExRofVNW6Et1Vo
         p9qQ==
X-Forwarded-Encrypted: i=1; AL+hErE5+MlKvaRpl8yelX+4EQvF2rmY0kysILz53lLFZoTD8vvevQ/2fbEuJeK6aWN1yhhxTV3NClq0hHSN2Sou5zPJ5A8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VvSNlYlL22H6dbYleSPEawxP40ZBv6y898+0lPNoihYSw5AeD
	IiQUnw2LiOqm4+zvLbAiEMN2g8yBPBCX4sNN0vwWwAxv3vkn6UYqJ23B3KuJQbu5VeHewnL86wD
	2YHYwCd1XWj9d7x4uzhpl3XMDoBkxCGwpRPhf3ZkZ
X-Gm-Gg: AZFdTZc8W1jg24abxdRo723R+fPz5IUxEBGoKBe7blACs2FlVy4tLXkXKSpcN/iIBjZ
	Ivi4evpJOyjAhWcg1qv2LDBKbxlda6CouHkl0Ow0Ab5KDENpVVKEiKEAFsKz1QUteozdU0h+bMB
	5KktgZjYvRw/wqJbeAiIwl3GtDz523xmvF0VM4d+8lrSaDiAVXvY7kzHEU6HwUF/c5LQcItQ8dI
	MUagoUQHdRwiek3MrTwOljEj+DXPScjwPIaU+Ivh1nEtr8P0kfbvL+0pI7wTHv4VvNRxuSfWnck
	dO/ABp2rZ6A9aXq7LamlTOJzLbiRmqL447XFONuM1CGGKIe2b6EjmYyMiKXnk4sS+Ub0ZsVa9it
	9YxFn+Tca5zTB/9NfcpmuR045/HGHV/lMhhjc4BzbxmbrFIRahZnPeaOjmanMZqX4G1Y=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
