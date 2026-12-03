Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262415;
	b=g0Nf3/Vzjg0GEzF+bNn6PWLFnS+2DPs8ZSGc4oQq28KbXJcc97XeZVF6Ndk4PdO4u1M0
	 VcLNF7+PdPaRlemXmTQFuP4x7ZrP0mVfm8QAcUoomwT/ojbe+raxE7DZHBOA8u4XGr+Vy
	 XipV9wYRzmL7rWNtelhdD0LL92800hNRxvODVGzpCnbKyG1ZVLEzOZucWE5ES9mxA0K1u
	 aFhjZM0V1K8DT1Lwd0Va/uPt1fDEcEqyYnPuQxZRqMPGBEHqNxM5jMa6t+8BFhRIO35go
	 wCao3IikCmM9GXeMD1JPf50OL9/cSn09+zSflWJreI+PqcOlwBEsatpn8iZ2XpaWk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
	b=gRohbqxogvfN3761gyGb8xor7zKfEiuhntcNTHUrhNnnar56Y5H6g+iF5PGaKMZFBlOx
	 l+4vJOPtpiSCsRXLTDXZ2JN0AEk20c8k2gG6egc6KCyrG+Yd8NmjiK7fnx41bQ18ca92P
	 QHLPx5fJSVvmdZH3ViXONjYdzXdmhuLo6L93T+gDbzHQ/5WKkKS7xw1XqQyjGn/qgasbw
	 JgodZOVw6lKHk6BZD4XzCplN6q17rQq1UFSjj68eimzrrxVnqhSU4qwF3q4xjuOuHJfMM
	 WRvOHUmLF4LKJNLXv8fsMciHuZUucU1jr4Y0x5Uv4nk/NBuXpRk52VOATNUqKLOZgVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A89606A32F
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A89606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso8214627a12.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262414; x=1796867214; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=AoSG93hX2ZRUvpxAfX1rrK6grq497TknJu0nr7VdnS7baWve5mWNk9uvgZI3l6bk1K
         ZDRPvwAX9RDROYUvrZd3B2QthXUB0+vo2FaSw0mPAaj7WKQQ6YjZZIVQsOCQxB6AELlE
         n2/BGdPDRqL/gfzC2k0ae/tUjMcv7la4lG1h7vIhIDglWbCbmCoHTKxuMY6Enwo8WVKc
         e2Ym1lev13qdsxq25FxuxhCz8N95BzjxOwyKD3EgsAmt0g2MOptg7rg8NtUoz850XjG/
         p+OM2iVmp6oix4TD8Qne9UPtpQ6RaRA3+YX6Dtdi/98Byi40x6LthZOawgL+YKqLfT19
         uwtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262414; x=1796867214;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=Uhi9iRA8B395hz0Fzhk2XywXQQn8ZsFoydtFxiAR3DrMCGlBeqAexCcawlRQq1qJ27
         ToZlsj3fMCjxw4cJksyIZ5xR8sYXwCpRhDBsPnecxfR2Beq58lmHw17NphD1fxg8uGJg
         Z6BOVHWrwKZmFjzttZK0v9VwzwtLZgW4g6NU7GdCPZ/3hT8BzaVtAcWjXcr2092N3Iq3
         QJO1QtQFxJFjfYKsWfZGQivE1pEd7ptBPzBQqMH+ghhlZSBLV8X/aZx9NMQbQmKWKyQs
         sjRV9MeZQXNkbSE6kdUPFi+IczJbWrlVskR2S6nrO3vB11oADg9KJSj4M7GsDFucAIaP
         7o9A==
X-Forwarded-Encrypted: i=1; AL+hErHiNGgjsN2szZc6Uc6D09Uhwg5FDHgowmgG4Zwr2Oyv4oS6xG4oE/ZwnJqoUOoU0df/vULvFr9eXSDk78bYN59VTcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bRr0IpGOgDpP+dVmHNVtVaKUBb7bJc0Az5bYvDttAbl6x6xUJ
	KPrjKSsM7sS0CxXNyJEewF2BMRGeSNPTJu2VwhN2vWTLvxqHCaMKKyok
X-Gm-Gg: AZFdTZeFq7B6CdsVmGz3mT/f/XTdrKd5aX7P3cAesW188ivX43SoPIx5YvL6wefHvC0
	TghwEyKOo87SP8Fswa+gCUaCyY8zvxuZKjnqRIIm31wt8mPz1BAgLx4jVyXjrCJn1WjEe+WEWeH
	np5n0OUwsaa/0/3YdEg+75STc7MbwrmD2Lj0C9gSHVdRqvfP6HyGM966PhIrA0WV8iOOBCCDDn8
	mlGKuyE2xSPbo21+HdaV4wY6Jj3hXsaLxrxflr9F7K050o1TjDGY6tqCsfZfV/hiKZGS4yPUS1m
	dN7q/jx/Xsh1Frp2KhDWZER0m9YokgrxN5P9LHqZeyfg/ADsn8BGo6is6uVpot/nrrOcgROa3xV
	jjN9kLy5RFSgI7o9RN0ayE7ruQ3tURiaTLfJn0a6zyszqj/eKPJ73LzzPY0FGrxzsax/ErFe1Dw
	pHayVgcn/Uo9HE+pZl4O4nuPfY3woYGcN1/2IL/M7reXpQRHVhkdGjhurPCipTx/4kKzJtd25Mc
	956l+O1qCog5+9fuL9lz9ZqLIN6hPekV/Efhg0c+N1m25QY7JlMxKDAbt/tUKL9z2dzVOvqkwp6
	xaDEksHc5R1UQp45fBX3CVHJP+q5RXSmFsKWQ/kVkXOquUpuRWZXIutQWWZpXMuYPz8wa2Yg32v
	DLaxqiMo/GNt7IwqgZp5qVINcNNmxrvOw6A==
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id 98e67ed59e1d1-3b41c9b2d39mr43220047a91.22.1796262413771;
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm1638772a91.15.2026.12.02.17.46.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:46:52 +0000
Message-Id: <DNAPVSIKSAP9.3OL5IE9B4V8MO@gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
In-Reply-To: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com> <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com> <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com> <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com> <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 08:41 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> I tried that but since the exact rodata string isn't known (I do something like
> states[id] with variable id) the verifier didn't quite like it.

Are you on mainline? Then it will say "R3 is not a constant address".
bpf-next accepts states[id] since
commit 5124dee218b2 ("bpf: Allow a range of offsets for a constant string")

Pls try bpf-next and share the verifier log if it still fails.
