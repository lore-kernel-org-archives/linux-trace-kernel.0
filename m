Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308939;
	b=E/AiTZrSC0PCfJe8rvcWk+2uxP5mrO75wnUETepkm9/RZYIcikjOjW9ayDKABuYDmEK2
	 Wl5i5L4Wp9TKAsCN08tz/Hvml4evu8WVLUGCNVFB5Ve/5l6ObwWQGNFeAUF7Be/ZeUhaT
	 239mKP1yUoxQQ8WW0Ytb1+4s6tx2LNXrcDokVhTZY8Ht4H5cn9KbNkniZq9APoAHnVjtm
	 ouV/ShIyq9IbGKBwSm2r+f9d80+s1754+X3A2hkdM283OS/pOiBYqqFcKg/bKwZ4JSvDu
	 0Zj3tWa1cNhcSgLo5WbUwBc57gFzYwI2IjIr2R79gzw0ocZUpNRfQ0A1MeO1taVNUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
	b=v/m9fxOIR082ECYhGjSDfNS6yyoSUahGN7QWSEiDZAPr0MhYZAArJxDoNksX9LgJyPSr
	 TurUhigh8nXamUTUGlGlm09RWu47BphK3pw4YQFhhrbs4PEs48nQg//8TdYNJLmlNQaTF
	 T1upxT/x7WANcsy5MQRA2U/+otiDrYb2XisFLagoMBJv9Z6hbt7i4CIc6zriNSoUGDQi8
	 93OCS6nJyVIbXt+LeZuPuHaOYYHQGYdUv4+ZSut6IQRG+zfYRBgv3Lw6m69+QhwZGKQHh
	 i4pvOqHVvyqZqUtlgzpaj8E0D2u550T3S8WhMw15F19VnuqmEKTsG34TWbv5Yqvnn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odQSlOO5;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81A8606A32D
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odQSlOO5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso174074585e9.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308937; x=1796913737; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
        b=odQSlOO5/S+0LGPtJa4JSvlZrG+reGHj3s9QHBCeOIv3j2gm62U3jdZEYeNBHDQDT9
         Gg4mpXpe7+BTn0QAljfBlG3TU7YoTJiKKXHn4hIvIcHdUKB0My0rEuWPR8wl4kLB1SuH
         YJjC062meMKYu/OM3hWJP6bJlMIBU84S8iLBgKkIYCDy7dXkqcfSi8jPH04iwbiUQMfF
         Cl6s8n9Kf0J1mpTFabJU5AD7Fi7paET/z8UXk12B4uaAEieQtg/fed3pu3PpJMhOM0wP
         PbtcGCNqYOrVhTg+M5DnHpzI43W9PHJk/jzLZ3RkRz/1FfZ/3a+97qZe0+nKeTMmCx9H
         hM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308937; x=1796913737;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7daROZFgvZiIrD6grSXP69NCEyTx5NAtFYAiBy51BE=;
        b=a03lsrjwu8WwWBxztaDZgbBKLkm7ufa//vQ03L4AJ8uG+RyWyeSjtbPwVgw2Y63cIp
         F30yQ/WyXmQjxb1Un0E5iZ8MARpUm4vep/WmR1UwY+79eB+H0K8ycwK6Jrs9k6gbH1T5
         W3mPCNiV7cwP6zAe15IuivQJS3lZgmseUs3BzqY/gncYgD7DDjrym65PcoRlAjejoGat
         +AyZ3OS3qaIVgWFysy9AT7IOO5PcDMdk5Lb9wyKj5N6pIIm7C2GuVtuep2wFvM2sTWU9
         4zoOZmajEpmppQJJ+Q2rRkH/cQhkAukWVSBRmnOdEkAQRCsNIwF6fszARuAK590JCl1q
         vGrw==
X-Forwarded-Encrypted: i=1; AL+hErFM+64m+ywTOgLfJ+r0Hnd3Adr7N3HxVcyfjlKlgvcOiuCAOPMo0F6pT/PGhQdmRbcixbrrkAce33qYY7oLZ59crhw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c2N3vny0q37/1F7/o8yaJ+gu4Yywj2Ri83X2ouuAZtDVykdpX
	ODypa2gTJJT4OFo+ZhDcY9u30zby2fpKdHxiIuGuvuY0zXpxKegXk7UP
X-Gm-Gg: AZFdTZefc7e2TEu99GRAJ5bOS0zjkkRYp0S2T2nblX0phmrII0HF2Qi+H8lrEqzknNW
	4ZmIMujSukRDvm57HFmbnKZ1cTEGBVSFMsispDVEmeiGBg9poJg63XzQvT7opObGKXA53p9IUaV
	EQZ7aemSLW335vGdVwr8lnLkb9aeYRsac2gOXVX8AzxVFUrGn4vZkKPJfD6BuNVnUxJfegeMR8M
	NjpU174Gv6a3IEtbY0Ip3wKO3EpTVUmzaMtw7sUiplftVvT2uXig+Tvk6gUm2hM3xissr5CxYJA
	A7CfyNBKLgHjSAuCouspVv5P0yXRxbWepY+/ZsKmxZaE/MeFKwFw0VuZh7jHkTG3df4mSZ2UE5u
	m5PUH+voBqvwZIERUuH0Te9iweAYOkX0VWgYAnBYMyTdDFMV1J8hm3FAwzc1qiEQ+ESLxhutlgG
	Skdk9b4pFhrNQUEZ95XPydYL3Eg2zbvm5cGO5DJXGq+VeWt2QAAE8SdyZmdP70efrbc0arDqjLd
	TckKAhetG4YK1Rswp4v27b9BTTIxJnkFMe1Gu7f1CRCpFgBGneEic0SSyT3JagrZ5G1cNXn2Hg8
X-Received: by 2002:a05:600c:848d:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bb8880c7f1mr905781005e9.19.1796308937157;
        Thu, 03 Dec 2026 06:42:17 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm824549455e9.2.2026.12.03.06.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:42:16 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 3 Dec 2026 15:42:14 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 15/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi functions
Message-ID: <axF_xnfy7sEFkQ5d@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-16-jolsa@kernel.org>
 <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>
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
In-Reply-To: <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>

On Thu, Dec 03, 2026 at 01:53:11AM +0000, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> > +	cnt = kprobe_multi_entry_args_cnt(run_ctx);
> > +	if (cnt < 0)
> > +		return cnt;
> > +	if (n >= cnt)
> > +		return -EINVAL;
> > +	*value = ftrace_regs_get_argument(run_ctx->fregs, n);
> 
> cnt is the number of args, but n selects a register.
> They differ when a struct takes two registers. sockptr_t has 16 bytes:
> 
>   sk_setsockopt(sk,  level, optname, sockptr_t optval, optlen)
>                 rdi  rsi    rdx      rcx:r8            r9
> 
>   n  fentry       entry, this patch  inlined, patch 16
>   -  -----------  -----------------  -----------------
>   3  optval, rcx  optval, rcx        -EOPNOTSUPP
>   4  optval, r8   optval, r8         optlen
>   5  optlen       -EINVAL            -EINVAL
> 
> optlen can't be read at the entry.
> The same prog gets a different arg for n == 4 at an inlined instance.
> Should n mean the same as in fentry?
> 

right, it should.. helpers go away with the addrs[] change, but the
arg specs have the same problem, user space would need its own copy
of bpf_jit_place_args with the arch tables to get the slots right

hum, I need to check more, but I wonder if we should keep the
bpf_get_func_arg helpers in the kernel after all.. it's a lot of
complicated code for user space tracer, while kernel can reuse
what fentry already has

thanks,
jirka
