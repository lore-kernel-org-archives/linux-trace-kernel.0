Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797370424;
	b=5CMLgS0ME+astGQusxWmDl1yi9e23TblWZk3KyiHE5xqJEc4qNPFmhBt1tH04Nc7eqP/
	 oOg0P3Q6nenhUZI9wmCxBZ7ztsRf7Pu46v890uV+BhC2Hu2YkoBzXWUv5twPjr1Q4OE1P
	 ZtgWGhgChn+dJie6g/A4Qe9k139Bzukb5eaUbSGHRnAteqljFQKtb50/CxT/f4NJbZIFr
	 f+hdr4hmFUUsJXhFGvjLNfI3DMzi771gx6p7dWZyAin1FC+uXvBAXkHvoUmj86g6VhNf/
	 nnf4IlHebmDVEeUU1xGDUEnTfrvXWf+leQLoa9Sii2QF1Sv+7Dk6BqO5sKh7ZTve9eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
	b=VOq6PGSFnWmFYl4PCO01qW7CE4p/eu2TkfGVG7QLeJNDRoEHbqec3oFJeu+HcURHPJWU
	 pbciWMP9sAmIrUXjXyf7NweEmnIg54dQmnRjEnXrexXstkQse30pY2ZH77OF4SFmH1lRe
	 8HcDBsO4eVSiHLN7u5ZtMlYQNxMeG+weIRjiH3PzxOrLsuaGz878vpdJjKlkUo4lB5rzK
	 mYeW/v7u5vQvU7MkqNl1GP91QV6vPo+/M7zixDgeBs7nMRAnIrmTA1c7VJ34osmkXWN//
	 Z/+v0yKArEs5i6eUyXwcS6DTw7zy5Gm+IPGbDNQK3JdNGJIXaJ4lyiuWdZy54vdETgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766EF606A32E
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHsWDGtG
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68093fbb824so1182486d50.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797370423; cv=none;
        d=google.com; s=arc-20260327;
        b=YHZvgW7mARLZi/4XGdjWkVBlRkGQbdobc7QrrHn7WKOZ6yuFqkJVVWRXg89zL3f21U
         KK1zkOPNTvTYeE0W1cNczremCTuimoLp+UihWdOjbWqvjuzR3Or4zXlxiKgOjLNLpIqO
         fIpgl7kNYenLoc/4YXP6DgRvFDJTLD4f+/oIywO5CuI/f6hcCtWSG9pelYR3EzB0i2Vr
         Vf6KSlkX36hfQ0oe8g3McI4Td+10KdxZ7EWm4updT/KbkaGiyQ5rF/XvSe8/BC1XJjZ2
         9TPanlU1KNCcEPgylgjP93p8dvBEVDwaVKgRBNu0o7ppJ8k5H3ruak6w3UupklfAPXtp
         GDfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        fh=L7qqqv0IDZbtTsfpVvnYJCamOuV/m3bU+jUmdiE4hXs=;
        b=Bhy5u5izXQS+MAFjnj27gjm+9wDa96IoOc9M/IyKYf5CMwWeQXp8DoO1Hm7wJTE1Tu
         PafF/hTEgriQNt0BB1ZSl8u2bZQ+A6pwR05ZyWCToN9f/UjGcUorDwam7ObhYtbh9nMd
         LgrEs6nm+Vjc1E/69HEAg7JBiSQ8SWPyqovcCFT/IrbvKlsTEUrXFBNeu89xdEPhD0w7
         FPQkJ/Nb+pR8Cn4J8Ft4f7Ra/maT3rBtd9Nc3PtqjINyGtyeoyR+zWc8y4zBiPY8R2r+
         2ZiBsU2dnvDCVgdtnZ1oIchCQxBfaCL8A1l4s9AddOLTU4mSjsiRsm40FPAO+uco0bE5
         pSmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797370423; x=1797975223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=tHsWDGtGaYoarE3pV+lPIc8HRc7krSeEyjwrDxxS09dKQjYrAQcDnEwJSWSJgNv6NP
         0qClRfHNCYqpPrk+wZX+PiSoSlsOMfao2mteQh5aFxAYDI+17E1cZ0k9Mi22uz3OGhot
         FrMtVK8RBl7d71dCO4/8pRDtsDNcbDxOL3AWD71Ba1825slr6KfrQgKXJow5OBnlQP2+
         wR5iqiYHKfkQeMVR+uDqwRrylTRbF6Wp+5uSL/BK+9CFO/2yh0LTJXhd2gTpgs8ObBO6
         nnjzDmJhY77eVeDLrS0x5N3Ialy8Xy4JQu6Q8jtMSAegvjmEoGbGGlwDAu/CrnTHh73a
         xUDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797370423; x=1797975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9jMDX83306j42SfVootr20RMYOBeYj6TbOWtAlKuus=;
        b=D7cXWU71ICwIbtLbH1unIPqW+TU9yPqK6xJPvl71Q9FmrrVRO3SanR0eUr9r8TIpVP
         GT9V8zZOHTboPJ4kqi9cIW2S6/sWeoiC/xCkFyDS74/Zx2kXmbBweVM6qpgG0jQ6UvcQ
         qprxeYjm39Qq56Yr3yO5Hbb+YY9GCvcKx2YDNfrjkKQ9UhAzRT7M88FFEsUqMP1Q030z
         n/BOQzjBPDjpFNcUIdi91ElCqm18WNM7izIoPgZBFD5+r05vJrwWVpoY5MJC4QAPHavL
         fu+a+8Y7VU9TnZCp1MhuPnpDU4m1/106x1kemRBkDCtPJvdpY75yJuEVwDYIX8zX7osC
         Evag==
X-Forwarded-Encrypted: i=1; AL+hErGChRB2jPjPck3zuzLu0b9DzHDRA10bPZM63yRYzfePlVavz+D51dIHJW9cd0UxmEfxXH2OHVS6ByxKrV5VVmR4NVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGElRUMfzSFobY3Zdq7jnltzYVz0uyKYhoLOMfNDHTOPaW+7xIi
	r/j0LnXw9q2k9GUP/C4eURPgF9JqyJmEiAZfq6WmR24y4IPHarzPlaOg/KY8M9bPSluAhFdu2Fp
	K314L9DgKxg67hBvNaXvL+qTkjLkCSOU=
X-Gm-Gg: AZFdTZfR2z5uEytsPlM0U8P4qE8gxouHcyReJvfCgTrxHWOkx2GpQ4ZOITz+OteyNUV
	Dk94yz524qarzAU17KLX9QHTCxy+HlIRO6JC5OokqGmKmnY5g3AZq87v61lCRyxtzNDq1ppuaLE
	mqkAcOy5VwDJGcH2+awef7Q7IEv5uZhFEQJBCfKdwGEWa2LqWEbMBs8gUMp+A+UnQQYMVmfTdi9
	AIYWd97DS1uFL5VB0p4M6R/VseDozuH8OGRf29/q+wr0LIXUlvUinvB+qep+wT1UKGZnaFoaDzu
	NdLUKMehGTFDsVMTW2LJDXs+m4UDZ1+iAS8Vg0frCaHK3gMSe7Rq8srWm4H1fHmcXOZWI9Uks7B
	XU+BrCQ/DO69m0XomUB0B438YkPJluhF8UfAAawOIep1NyIhMqzl+5t0UZQ2J6PdDGC/B8cFfpc
	1Mmq5uwSYFDEd9jq+Jftgxc2uDSpnr43Wm/Lvj/VLB/LsmGpgqovNcxBjFfA==
X-Received: by 2002:a05:690e:47a1:10b0:680:47e1:3267 with SMTP id
 956f58d0204a3-680a5c06f5cmr28982d50.107.1797370423257; Tue, 15 Dec 2026
 13:33:43 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com> <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
From: jim.cromie@gmail.com
Date: Tue, 15 Dec 2026 14:33:17 -0700
X-Gm-Features: Aa3M54rSJBGD4ua4MHJIWrxD3DhiU9kxB1D-Q8yrAdDzQRrosi3jcltEy2rS0bU
Message-ID: <CAJfuBxzOEL2pfnj4MsgD4FibxSzwq7tPGfqwNkogjvS=FqVWQA@mail.gmail.com>
Subject: Re: [PATCH RFC v2 1/6] x86/static_call: Add arch_static_call_transform_queue()
 and apply()
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
	Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:13=E2=80=AFPM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Tue, Dec 15, 2026 at 11:34:00AM -0700, Jim Cromie via B4 Relay wrote:
> > From: Jim Cromie <jim.cromie@gmail.com>
> >
> > arch_static_call_transform() on x86 patches each trampoline and inline
> > callsite through smp_text_poke_single(), sending a full set of
> > cross-CPU text-poke IPIs for every individual site even within a
> > single static_call_update().
> >
> > Expose queued static_call patching hooks mirroring jump_label, while
> > isolating static_call from jump_label's global text_poke_array:
> >
> > 1. Define HAVE_STATIC_CALL_BATCH in arch/x86/include/asm/static_call.h
> >    and declare arch_static_call_transform_queue() and
> >    arch_static_call_transform_apply() in include/linux/static_call.h.
> >
> > 2. Factor smp_text_poke_array_try_add() and smp_text_poke_array_finish(=
)
> >    out of text_poke_array in arch/x86/kernel/alternative.c so callers
> >    can stage entries in a private struct smp_text_poke_array without
> >    holding text_mutex between queue and apply, then flush atomically
> >    under text_mutex.
> >
> > 3. Add a batch flag to __static_call_transform() that skips live-text
> >    memcmp() short-circuiting and queues pokes into sc_poke_array via
> >    smp_text_poke_array_try_add().
> >
> > 4. Implement arch_static_call_transform_queue() (falling back to
> >    arch_static_call_transform() while SYSTEM_BOOTING) and
> >    arch_static_call_transform_apply() via smp_text_poke_array_finish()
> >    under text_mutex.
>
> I'm a little confused -- probably because its late or something. But why
> do you need multiple arrays?


  In v1 both arch_jump_label_transform_queue() (under jump_label_mutex)
  and arch_static_call_transform_queue() (under static_call_mutex) dropped
  text_mutex between queue() and apply() while sharing the single global
  text_poke_array.

  Because cpus_read_lock() is shared, concurrent jump_label and
  static_call updates can interleave on text_poke_array (e.g. CPU0 flushes
  on full and drops text_mutex, CPU1 refills all 256 slots before CPU0's
  BUG_ON(!arch_jump_label_transform_queue(...)) retry), and
  smp_text_poke_single() can flush an in-progress batch early.

  Keeping sc_poke_array separate avoids holding text_mutex across
  static_call_batch / static_key_batch (which wrap GFP_KERNEL allocations
  in static_call_add_module() and dyndbg queries) and avoids changing
  jump_label's existing queue()/apply() locking.

If you'd prefer a single text_poke_array serialized by holding text_mutex
(or a batch lock) across the batch instead, I can look at that.

I have a v3 now, fixing sashiko's v2 findings.
