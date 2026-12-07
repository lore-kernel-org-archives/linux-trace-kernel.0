Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=hb1IeT6ADmWdvlEef566na5qtImhdaiAjUOc/Ykhm5WIOf9Am7Xm7QJ0RAkcPQJL5bGg
	 eqqWkCPNXQijgPNb6lWqBFXNHV5YH2vd/eoGc4s36DUunSNB8kkgCLXVeeNEocg9RttU+
	 yEgmpyxNFeZ6aYR4xrL1F3tn27q2n5X/35l+RMkAkfRCmdeECOUsQ2xDwTqCb/3VCvKbB
	 8bz6bJhWON0qFDGbUHEBhf6YbTgLqhOKzVbxqGxx6zJvAP/9c50hxhoD6MCtdYujuykbF
	 bBXxWzygYcIUxmC6bSxGlc/vlC8FuFGLUhU9HaZHSPKz8Vr0HYhCTbt4wn+ew+ziUTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=MBCe3dHf3gBfJKj07kBl53S4KH9J9sxYrv+6adyOW7adkGWGsoiBx0gY11rIKxObgRoZ
	 X5vgRrj6XhgarOoKB2HkcqstaGp4JsYs5HdcfyfS80nsQNEkG6LKyane7nW8P7e8AjATR
	 SbYCibT3dUAkwxjNkzJnlofvPiJTeU2T/oC+GegZ/Ja1MyyysSTKxjD2dmIJd76hmgoA5
	 StMzk3QUQ1zXGgKjh51DEzyVTD7nNMzDTrUmPkv6IK/deLxKPk36YnE8HCm21IA7ILZ4H
	 M1ZGcny+jsWi/SUJhtVrc9dfnVjksE25fUKxwoNGSH2wSq3pepK+2HxMWROIEpH7fDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBE0606A338
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBE0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55be673e029so39821cf.1
        for <linux-trace-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=fmUMG5I555hZU+WbHMneNKDHuCjeO+x7Bm6V1BL1d1BUG1Mi/sSqAC4n4VzIVlr498
         Xwy5BuFnMLHE14le12YI0LpVVBTYgN0tKvme/EC2INqzMTukeDDjDWZYTTCHDXa06zJr
         5x31hUSELKBiretHlY8fekN7WnM7/zymup6EeE9LNGftNWanFftBPohl4YsFuZSpY2QJ
         tVzMAnYaC0uU6LO6Q8FkwGMzjacI30g3nJGpzTPRIprVltAR6y75lUCsOTC8jSKU1IOE
         JqOB1e10m8GshQnooHZW2RcaI/DeC1DKcz75fcdPoLrNzHDRnTCeOoABSHAUHaKuY8Z0
         ijug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=hAOtzGD701VLSQFUtI4RXWLqXj9qMb1rmJ+ysUWS/KI=;
        b=dpV5jomsDqfC6+w7+7EMQVHzeTlOlJrWjXK2w3kXbQ0tdDoD8hsvWCCeSFclYMuGUV
         TgCOM6LP27lRe9+cyB9Pg1H4Zpbou1vV21QDfGi/sV7TQ7g7pzCpGc/XXJAK4zFSSs2K
         RR/NcIbZ8eJCCfCPtMpmgcUxCqJNIozZh0nQKY4NYwgg2EGPh1hKw56Dp/UoM/zsrN0L
         lGRBTbJ+k3pPd5/kh7wDaVcH7YGNITOfzg508LRW2J+yuEps8OhMQyGJ57znUZsmUzf2
         QN+cke0T/xSjZPXsMs+0VhWzhujRMfHTApM6CwGRNUEMEi+/oA6n47nQfB/FFL09FlvC
         Rvkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gREaHCjQP3UlQqim5mqDN6n3MS52Olx+FWF5cZa3VLaQsrW2SL+xxXos7EFVCwQOpA
         MmDzeBw+QlG7xnPRTZi6xHhBw9p9mMuNvbAAP/bdUjIS2//i0lvZyWmEiu/pueEtFrtq
         0t6c6nb/l0WZN/LAdh7NZ5MCDVuXyRqV6tC2vO18xni5IrGM89x1bDBmyR6I+RTJtm/c
         xkdSxPNYnq/Z7gy4x/xOhWw3nkRYAADFYdrIh/pIgP7MWibmaPE9R1LLC8htyqCO9thR
         XhqNROXPTYNCLeVZMfpA3WVpSidABth3nM+IkQ+0b+O6vgJvD9HJJCRZtt8qQ/wBCAf9
         XWsA==
X-Forwarded-Encrypted: i=1; AL+hErHXNgUYQh9bmG6vpzd6A/IHzMqABPQCFfORK+gby6nOGmAufRK4eLoAipsNZPCdAcJK4w2SYuolrG1Ut0JgqfzUg0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dHpHbJarwRsJt6zaml/2XD+MWVjxgFVh+FzBBSvaOJQym/L1s
	34AWivzG9pAy8fbyeZhTKkwxMBaca3EkJy+AmH3lGdywG9+2JPjAUWfN/1/hFXFs4lkuO4OY6sw
	TdVHgaHjBr+Ef8C7u9CNQ2lt12e6+50q8g+Fnn5cY
X-Gm-Gg: AZFdTZeYvXK78pJ8EqGKX9Rs+9uRWqFT9ryuJEqh0s8uBkf33xz+KBTjj3VIolw+iWf
	2JNLdwfKFhibQAVJ7i1cX0XmVZRRfl2LkMDhhkOifRNd39w+aKszqhF9TqvzRXnEhycqWxGfh93
	oxNbIDLPvALawqdjI7cLcVrFIiCMX4HGF8rm+eluFKkbf206FRis5iYJDI7l726BVpIK2CgGaWx
	SmYCVrQSDX+4G3j8I/Rwyt0gUWsTWRznX1zU95NfAWop/QWX5hb8ugLW+ri/KRKN3kUTXb+LZ68
	s75cmlkZGsgiLnJXsNzN9ORpgOrEpCFhWAS4KgezOmHTSD+Qlz8cxGWjBWHAJNTSBey78tdNJTU
	R5EF7wfUVX7/2hdcl+S13PvM1cPXNcsjvH0nHBK0pCBXSTjVfG3zfl06jP7UBN1ucezs=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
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

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
