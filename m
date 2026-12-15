Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797369238;
	b=UsRoS29kt4IZuugJzu49BYKIj0xM+UEZMYnFirF0QhR4pZlIcXE4Nm5EVSsc7uHOxez5
	 3ae5+xaCRFnhtFiyLgP4SK+I5T6TFFZ/O84GKtOQ0WRCyxquK8DK+fm7TTCAKl8sADMAy
	 FI4Mxxzo7HfHdFCeKPSMDb+OsPcXGr3JJG+i0rtFXygXmEhPV4oEP3wfMBGAzr3tYFOl7
	 zqW9OyQE+lGer7Bvk27gkphJ4hyIfPGC0kG/27tRg/s7U/D8SWppON++BcrrgLsWOKxJv
	 0ncXpu3LoDNiZPgOsNruLIzZv/D13WHXjG/F7a1TOnW2UV3XrEgJryhxt9F/LGAa8Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369238;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PUaaQhezxOdbHDOSFpOZPPFRMf00iq31whjFt8JEWCM=;
	b=OtIWZvjbyZBqfFExBirrjV/RZnTglez6+PPFG4D4wvowFScOSDgPBrpk/FzlhHPFeY6u
	 PqZxKAjyIC276vOHo3AuP3G9UbQIYWkIs0AOdr83TAO2veopfQarTRruX4O6sqKWdk4Mf
	 osH7FdJy+CXHtUWpystz9upaNbKVYrdrCp/0es5RAeTFPeBc6ZS2HE9DafKLuWgb6yNAo
	 sntG/T5jY/dPbeqGOKR9kbcNUQOiPZWVpVNM1TvKPIq6QcHHyM98deTFEPYlDVZb54xDt
	 DptJ6tG6BrhKYJujuVyePZg/U7ttvzYoYEBP8gPfYNyoMABX+5HT3a5r2w+uXgO+zrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="Xttc/kaX";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC9B606A31D;
	Tue, 15 Dec 2026 21:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Xttc/kaX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=PUaaQhezxOdbHDOSFpOZPPFRMf00iq31whjFt8JEWCM=; b=Xttc/kaXHWbSgCKYa7GwD8JoaC
	CBc/teVYaZtumgEP/2yisum1z99q+cFCLPII6kOAh8Llnxqgd8wv8a7HE31VbuL5/CP9vOPnrwVo6
	AFRdBLuxEcw4lSvKJnwsyuDSJRITcUqgSbIezjI+xhdzyI+2ObVFm6aTTf8WguoiE+ksGDEuYnjVO
	syzwE3/wdwWev/go+3dasmL+0W5b6lDzjnjWpayjgBs0b5QCpgj13n5KcEfZTVlF7cYNqX9YaKJww
	oh8lsRmQwso+ouneJjv1N/8mzowfzxSQoNa36lpsb+bwX/0KWDH/4po3EnyGZ6mGpwrCEn97Vj3YS
	Naj0Y01w==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZq8-00000005wnE-0VMS;
	Tue, 15 Dec 2026 21:13:40 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 6E6BC300324; Tue, 15 Dec 2026 22:13:38 +0100 (CET)
Date: Tue, 15 Dec 2026 22:13:38 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: jim.cromie@gmail.com
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH RFC v2 1/6] x86/static_call: Add
 arch_static_call_transform_queue() and apply()
Message-ID: <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com>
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
In-Reply-To: <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com>

On Tue, Dec 15, 2026 at 11:34:00AM -0700, Jim Cromie via B4 Relay wrote:
> From: Jim Cromie <jim.cromie@gmail.com>
> 
> arch_static_call_transform() on x86 patches each trampoline and inline
> callsite through smp_text_poke_single(), sending a full set of
> cross-CPU text-poke IPIs for every individual site even within a
> single static_call_update().
> 
> Expose queued static_call patching hooks mirroring jump_label, while
> isolating static_call from jump_label's global text_poke_array:
> 
> 1. Define HAVE_STATIC_CALL_BATCH in arch/x86/include/asm/static_call.h
>    and declare arch_static_call_transform_queue() and
>    arch_static_call_transform_apply() in include/linux/static_call.h.
> 
> 2. Factor smp_text_poke_array_try_add() and smp_text_poke_array_finish()
>    out of text_poke_array in arch/x86/kernel/alternative.c so callers
>    can stage entries in a private struct smp_text_poke_array without
>    holding text_mutex between queue and apply, then flush atomically
>    under text_mutex.
> 
> 3. Add a batch flag to __static_call_transform() that skips live-text
>    memcmp() short-circuiting and queues pokes into sc_poke_array via
>    smp_text_poke_array_try_add().
> 
> 4. Implement arch_static_call_transform_queue() (falling back to
>    arch_static_call_transform() while SYSTEM_BOOTING) and
>    arch_static_call_transform_apply() via smp_text_poke_array_finish()
>    under text_mutex.

I'm a little confused -- probably because its late or something. But why
do you need multiple arrays?
