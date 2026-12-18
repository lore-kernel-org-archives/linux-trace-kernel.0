Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620810;
	b=PWcF3KbFgx/y+D52w0iNsU9gfvja+tA89ycT1OtwBaGpoKV8Il6MUYoSueL1yDUSApJS
	 JZKVAVcMIg5GCN44NHoroXWDOBsy9eYTNzcESlpxj0yvmoXXYe5cCCe8CcFiCJDKk+j82
	 4GEWSQAz8twfip7S/V2rTbTWoh3BAWjTD4oHvzRP3fcNgLbcq+kgH5ZQ08RppSRC/M0Vw
	 oXSwYPCuEl0+DYVgZrQkOCyqXmlGexlSr/0bJRFX+xGq2xvjGVJc5++X9gbb+4zkRsZyc
	 uucEhEzsYv0iC6pIaVPoteLIgaX5MQmKJIvoyM/vSnTE4yM9o6c+AJKIa9xlMpkSZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620810;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TkryQBMP1v8lkCKfx6XocyjXeH58bNiaRmLgeFEqltg=;
	b=PhLhgeyvoR52+suifWEH42F2QzEA+Q0Cy5fLubgU48mj5uqJoKg/EsDDsAsFToCtXnO0
	 E+Cl/MxPHy+7ySuVsPnKWZGtLTtQMho8cy0ya1CV42OVchIXaOCMYntEc/ErSIBpnTq7N
	 qUHaJDWA1P5+zk6H+FS2tRJCYaScC3qDTD1uAtyPgzL8cXL1njFkuYdA8Z9cXIGLHJEvA
	 OhCgg79C5E0Kl0zyXp48retMK+PcnblENsiFJphYHrhVUV7p/Q02t+f3enbomAxZ513nO
	 OVVLdhMEe6OPR+tHSwqsElmdoM8SpR3x6sr4AhYo92SunqUUJRpnSya7evrTL/ZjsUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="iHT/zRv7";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACC6606A681;
	Fri, 18 Dec 2026 19:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACC6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iHT/zRv7
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A480B40E0149;
	Fri, 18 Dec 2026 19:06:46 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id SrWIQOzIV8D9; Fri, 18 Dec 2026 19:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797620802; bh=TkryQBMP1v8lkCKfx6XocyjXeH58bNiaRmLgeFEqltg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iHT/zRv73z+X+8j0fSV6lzDA56H5A8pqB0LhwzrrAQjNskP8LRhBE5POrIDX+YS+N
	 b0t7Sqi07u7trAAu4IcM7dSKz9Mkk4Pwok29bZ36HpfdReLirpgLdZjE8dD/UWPSOd
	 55DAcEsmPIqN6PLQl9mInIOvCWsJv5boyukROtFSRJ+tPTqkGXrXhb9ESJuDNRHi8l
	 L0gWXxeKVEWHNgiVs7blpwke/tUFMQ3M8EJpZb6k0NsHagcfQk/CzioDw8az/CEuLD
	 fjVV4BwNL8+/Ao+ELtcmQKOUEAbQ/NFfes08FhswgPhBnrNraV8mTVxoPZ4bejgHs6
	 PCSSpAHgUNQ9NpvQEMelUBIlaoNwtzrZ8S8vLlqYILy7Z87J2wC/8MQkVemwdEqi2K
	 qIHEbSwKnt3c53bRkKlE6pstiuhHUiii185kPzrPlHFFsV4MuHmRG/Mm9IaodApj0N
	 B/zPvlUtko84am/FfWnGG5wZLIfHURn2m9NAl4qqqr4w5gNzowBqr45RD3pJDOI1XE
	 4b8ZJqO0FKhcYMod1xhY+eF0eBdI53/JUd7+NAttOrPRlZ9WFB706VeK1+Zised84i
	 J7W663jeKhldo7A17fAEVhlhNGTP96PTRICfmA3150/cTtwNNvz4T6cTJ1cqNba2bP
	 3ZMOfWZ6LYhuO5kUP0bgXtwE=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1B63440E00C2;
	Fri, 18 Dec 2026 19:06:18 +0000 (UTC)
Date: Fri, 18 Dec 2026 11:06:16 -0800
From: Borislav Petkov <bp@alien8.de>
To: jim.cromie@gmail.com
Cc: Peter Zijlstra <peterz@infradead.org>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Jason Baron <jbaron@akamai.com>, Alice Ryhl <aliceryhl@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v4 0/7] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Message-ID: <20261218190616.GHayWEKMxYhem9ecDE@fat_crate.local>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
 <20261218183506.GFayV82mJx8YAZyVKJ@fat_crate.local>
 <CAJfuBxwpXGTEF-TzRhyEmu-4dxfbzsqhZ7_O2S1nj3J2Kx+Xsw@mail.gmail.com>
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
Content-Disposition: inline
In-Reply-To: <CAJfuBxwpXGTEF-TzRhyEmu-4dxfbzsqhZ7_O2S1nj3J2Kx+Xsw@mail.gmail.com>

On Fri, Dec 18, 2026 at 11:59:49AM -0700, jim.cromie@gmail.com wrote:
> PeterZ had replied asking for a single text_poke_array instead
> of sc_poke_array, so I reworked and tested that,
> and replied with a new revision.

And? That doesn't mean you should spam within two days again!

> I'll wait for further feedback.

While you're waiting, do me a favor, please, and read that section from
Documentation/process/submitting-patches.rst I keep pasting to you and others
so that you can understand how this whole kernel development flow thing should
work.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
