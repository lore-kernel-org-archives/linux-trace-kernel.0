Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326862;
	b=AQveyfpKNyEtu28VeNY3e8FKKqXFrxCbifprW5zbWsrUIvH5FST9wZAaHI76yIKUv7lE
	 ZMd9np5Ba0WNYcFiSqzh+GLz4SLBMb4d2AqCaF3QMq3Hf5hFfwleE/c9Vsw3GzmmlB82v
	 mqxWzVSJm7YjWdVoXa/kNEytYIOlQxx9XhUPR10KZacluB3bqLxhnF7NoO7ybTwzmqijS
	 j8diG39vm74AF1EDtU9DJNvpqx1c4eRn2Ry/MYxjNx/XEYdJvKocTMsoBpxjff/AEbOFd
	 KTIHn6ZSEutOmB4aHLYR+VMuDDa+QCaa3ySFSyuJQJEEND5wNLZpOZgT0pqHf73ch1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
	b=i2Hjf2oEbi/Z0s91I8nhN1e3wERmfXyp5XH0912XVa6PY9fU7Suz53jrYLQQwqSVFya6
	 wtqUaA3OY0cmLFZDsZ34gClxK5dmZ4L4gITdp/Ir1cWNXQLGMeF2Cr0hYE2eH01oa4pOD
	 pEboWo0L4nLJbw/l+SzpYUComCwrVtEJLw1npayjOXiX+PvMz0mVsOLTYzH6ZDyXpP8SK
	 p0gitGbwe7YujoICHlFVtcAKjqo9GAsfb479HsYvbO/oLNCXjDcG74xNyrQ9bxig7K66e
	 CqhaNcA9gTugH9g4A579I173ddufa3NrknS36Blx5mB8iWL2TjqGJE6x5hzY7YlhTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vew/Aifm";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D5D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vew/Aifm
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso316889f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797326861; x=1797931661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
        b=Vew/AifmQvptTZl48HTsaYtwyTWO3jh2gXnzcn86PXQOisN2XBDOGIC82tfSH6Ld46
         G4pJ+8BsCbfUySu1DDwOlG98G2pTQwOI7o+WQtkKUoFQLtC7JqBMKfe56pI+61dq17ro
         cfyDOBCpyhvlPW38UuMsLZPJjI7aMNeQAma5LRkJK9BkCgilKzMSHGVMjOJD4cSqAMkb
         7S8HMxXgbfyVfR7ErBPy2OuE5TMZatO7GA1+wlQ3Z1cug8jfhtNYNKd+LqsJzKzYFR8B
         OWJ70wd4BMNuMqMyV36ylgw3lMsPwrmOFSxbaGlBsUSiJOp/JD4xYggO3Igculm0HtqE
         Q5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326861; x=1797931661;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fdx7qB4CMRg38xr7+n3EUob99pqDmsRIudGAZEQGTNk=;
        b=c5qolOiEMZn8miptxrKy4HbKJbkrfxcB1f4tOTdfbIaWir8V4h6k12H4DY4BWcEy3P
         5ycmSqhko/Ui+ONwDeaKn8zRq57rUFvPu7+Yvfoz7OQbY0WwWwi3hkdvwhYoKGI0SPhT
         KMYyV9SoSHSswLIPxUOA0K6HpmGLmOlcZqaLQtRFNzZIWT904pPPBr5AjY6hW+mkPjG1
         Jkcovum/3ENWFbPFlvcLtbulGiAsIy/7IGWVSDXc8Xc9pVgYZbUdvP2DpIvBwuyL06xw
         v/FG8Bsalhq8pibWJpXF2IOOB2wSy7zhi6UJB5ZF82CLKBb7anZR8nZ8W3Ky7MN5LGHC
         dAmQ==
X-Forwarded-Encrypted: i=1; AL+hErHsDT0NCEQ9rKHf4sGSzb3FXe9ONIlJRJJ2LeXoISVDbTsBHDik+5Cd+Y2zyZTTqjyPCK/xN5G0/gyjKOdbjnFfoQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YXOCMl4QHxQ866z9ghryNwO37e8KZ62RdXGIRKB2JPXEI5OEr
	Y/ST3hSaioQdsEfGGKumy2YnDystEYwYIFcDrI+NdnOYbux3+gtXDcob
X-Gm-Gg: AZFdTZdh139WmxDi+VOs7hQSI/Fs9wk8gMX6LGCDW4zxaeo7yNBL50/eaiZvD7sJx5O
	/camMU9HxdkSZ44j8OvR+WJDV1hymdEIRLT9os/85s4McZkc1+wd0NGvuV/SwaaTHS7ng9yHuUw
	DTtcxnXjqORYna6Eqo3aU84zLh1+A5WT18o2T4Q49bT6HnHPIU7H04k7YjIpbbCDAn1pg2OhYyS
	R3NztoSyWY8v5Se8focfqIIMlu8TwVcY1DIou4DT7VtRMFvnTizta+3GyZXsBdUK+4RWSmI6HPH
	P/Mhs2Mj08Q+YaYns3A+Qc3uqImxKVgFHHrIF1/apAMKlSMtbMKhL52jvO57Y09PHVPviywVQTZ
	nnRh9czhYNjon/hytEjzP1wAmCvuQ5jUj1efoarmEOvpcysLGyQd31Tkt23DN0KYW4hEdDWS4zh
	3vi8aeQq7QFc5sWb5tjfah+QhEFUbdXXHJs29W25AsRyfYOy4x3a92BAIpyvXZKiIUy0dJMx+ke
	jK/Mgx9YynJSnJ0HVGc12sgvvbYAv60ZVQDjt4lWi9tSy9WmJbP8qL5C3fxfDIsh+RNsln5aH6e
	shPf/b9dIjUSWZUUTntQhfdYT2fkjTZIpmF74mn0we9W18McDCPnFCyzVx1mZRv2xQ==
X-Received: by 2002:a05:600c:3511:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc368c4387mr169839215e9.20.1797326860540;
        Tue, 15 Dec 2026 01:27:40 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm62035305e9.3.2026.12.15.01.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:27:40 -0800 (PST)
Date: Tue, 15 Dec 2026 09:27:39 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Dave Hansen <dave.hansen@intel.com>, Steven Rostedt
 <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu
 Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas
 <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on
 panic
Message-ID: <20261215092739.04d4f9e1@pumpkin>
In-Reply-To: <undine-1797299964249855577-42b163742d6c16fb@undined.local>
References: <20261211085052.19721-1-mhiramat@kernel.org>
	<c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
	<undine-1797289769047759810-fbb99a4910802191@undined.local>
	<056be5fc-30de-485f-8393-7d6ac08afba8@intel.com>
	<undine-1797299964249855577-42b163742d6c16fb@undined.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 10:59:24 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> On Mon, 14 Dec 2026 16:27:21 -0800, Dave Hansen <dave.hansen@intel.com> wrote:
> > On 12/14/26 15:09, Masami Hiramatsu (Google) wrote:
> > ...  
> > >> This is missing something. Do you _need_ to flush all the CPUs caches,
> > >> or just the one this handler runs on? Your LLM waxes on about how
> > >> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.  
> > > 
> > > Yes, as Steve explained, the persistent ring buffer has per-CPU buffers
> > > written by every CPU, so we need dirty lines from all CPUs written back
> > > to DRAM before reboot.
> > > If the wbinvd() is misleading, I can drop that because it is just a
> > > best-effort fallback (and that is not recommend to use this.)  
> > Yeah, it's super misleading. It just plain doesn't accomplish your
> > stated goal on an SMP system.
> > 
> > In other words, you _either_ need a WBINVD on ~every CPU or you can
> > CLFLUSH the range. A single WBINVD on a single CPU doesn't make much sense.
> > 
> > Please do fix the changelog to make it clear what the data structure
> > being flushed is and what the goals of this patch are.  
> 
> OK.
> 
> > 
> > BTW, the other way to accomplish this would be to actually _do_ a WBINVD
> > on every CPU while you're shutting it down and completely skip the CLFLUSH.  
> 
> At this panic handler, IIUC, we can not use IPI. So we just warn it and
> skip if CLFLUSH is not supported. (And need to document it)

CLFLUSH was added with SSE2 (P4, P-Mobile, K-8 era).
Older cpu are still supported but are really unlikely to be used.
They are also almost all 32bit cpu.

David


