Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506244;
	b=TsYlCtqwJFQss7CpTZldLa/CDqoKS00yq5ndVSa0sl4QC9HbN9Gp6arqiefq2r+ST0cJ
	 XPafJAOS6r61hqgAW2zaV8SedunIcN3AfUaF5P+MRym37Q94g/kq1W9m+ZAL3xK1PKUsx
	 CiYsHQR6LnLOqQ9bNDwuoa/CWsnZKDTHOPSXNRpNR1C/4YiCiLkgpm75Ntf+2ydgjcX17
	 GT263hueDE+RP5n9c32+Getiteeg4mU6I8LdZ3febgANpbF2F5H4qvq4AWehi/YgzpHoA
	 SqC7OqDV2ovNltWErkzr0UASMwBNu3mv3FlPpsFoIJWrJ0lmF3OWBkvNYkoxnqa2xxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506244;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=nGMCVv1RJGI5h8kdLQYt0VtMgyBoTqr5HhgEhVHXmTc=;
	b=to/ViibAzc8IjQ0Z8nvxe2PUBVd9eYpxW5u8xC5Nae0kWNk4P8XNae57K4BilYPnh2YS
	 KCqZ4GwVBWfRGb+6mKsXDpmW/6j9BT5XcqAX8f9JafprZ2RInE+6JJcmkBv1FHJQB/VVC
	 WAOTEUs0xYABTRmzxPeX/Gx/qG+u9+vlfhAwgmQNXTt17M3wDDFB5lmcQgFhZnIj6nVaY
	 UmO+K+oCgAhbxktBoZP89/z64DbUpiwAIKIwi7bgZ1JcoRvJDR9No2kcgJcqsJ5R0KgNt
	 Pn96lYBfKAbccNFGVMRjRSeN1dhIfZrbZSXPd2BPhkwgt+aVPJqUo7DergaY6J7ClYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="Q6PschD/";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B133606A31D;
	Thu, 17 Dec 2026 11:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B133606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Q6PschD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=nGMCVv1RJGI5h8kdLQYt0VtMgyBoTqr5HhgEhVHXmTc=; b=Q6PschD/C4z81y2T0ZBO9eG+iV
	grMMG34Iw96GdRk3l1yvHttl9NMg8MKqnvTQxvfW+Vapw+JPrf4whPSRRpM/+RK+0L/A0gNJkxCuQ
	DDzTkF5hZ0CVUTS/e+Hq6mc9mOQ7JSYXud1dLebbQ7J4cCKEibNupCzVPvqJ/TdU9N9fZWmhC0cyN
	7JrqFMWMVVS+62HDNzm1rd5DgQXmGzq9yU9fiQ5KHTK+E1shv3khUdemDaAzVwApeLjO36PWoniCt
	9SlHROTJoT3THkhOXnVqEnnisuVrjwmnh2lOx2u+ejiF/C6G4pg/1zvGIvhpoKoNfXaTH/tstL+Oj
	REX8DYZA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9U2-00000007XaT-1pQ7;
	Thu, 17 Dec 2026 11:17:14 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D44FD300454; Thu, 17 Dec 2026 12:17:12 +0100 (CET)
Date: Thu, 17 Dec 2026 12:17:12 +0100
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
Message-ID: <20261217111712.GJ2160990@noisy.programming.kicks-ass.net>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
 <20261215-tracepoint-batch-v2-1-16398b5669ca@gmail.com>
 <20261215211338.GB2982931@noisy.programming.kicks-ass.net>
 <CAJfuBxzOEL2pfnj4MsgD4FibxSzwq7tPGfqwNkogjvS=FqVWQA@mail.gmail.com>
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
In-Reply-To: <CAJfuBxzOEL2pfnj4MsgD4FibxSzwq7tPGfqwNkogjvS=FqVWQA@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:33:17PM -0700, jim.cromie@gmail.com wrote:

> > I'm a little confused -- probably because its late or something. But why
> > do you need multiple arrays?
> 
> 
>   In v1 both arch_jump_label_transform_queue() (under jump_label_mutex)
>   and arch_static_call_transform_queue() (under static_call_mutex) dropped
>   text_mutex between queue() and apply() while sharing the single global
>   text_poke_array.
> 
>   Because cpus_read_lock() is shared, concurrent jump_label and
>   static_call updates can interleave on text_poke_array (e.g. CPU0 flushes
>   on full and drops text_mutex, CPU1 refills all 256 slots before CPU0's
>   BUG_ON(!arch_jump_label_transform_queue(...)) retry), and
>   smp_text_poke_single() can flush an in-progress batch early.
> 
>   Keeping sc_poke_array separate avoids holding text_mutex across
>   static_call_batch / static_key_batch (which wrap GFP_KERNEL allocations
>   in static_call_add_module() and dyndbg queries) and avoids changing
>   jump_label's existing queue()/apply() locking.
> 
> If you'd prefer a single text_poke_array serialized by holding text_mutex
> (or a batch lock) across the batch instead, I can look at that.

Yes, all this text patching business is wild enough, lets keep it simple
where we can.


