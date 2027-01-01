Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810270;
	b=1XhMM7KNfENXyL9TxJLPmvOUzlcacSdziFmkNCXmwWJ5/XsXEo1Fh3w4pPf6zrzhHS8W
	 m4MwB4u5gIvqxQJ6swXPaZMtET0hBZR1ZR7cDC9rVx6ImIbOrAWGd7pFBvoCrM7VkiZZf
	 hSkHeoS0EfPbQ5uNEQy/qmWsu5sRyKAgLMcz4OwzE72P9MRxa+UrScT8MArD6CSw9vlP6
	 uAKBiRdMqhXsh0Fks1NePi6ZLHqpNwcr3oQdZGVJ6gj+f12fXzrHYUOUD2PE/7wY7MG1Z
	 JB9DIAPLWU/5Aba7SUgKji8nFMrXw6yHuQFSK1GpqAnEtoHRKDeHOLKNs3qj0yUKhqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
	b=GlMn3Sq2EVDqiTQeSWiEgYyiIgjxkiw3c+T2PFex+8SaMFxG8MPVhoXiZ8hZZ7XjhijU
	 oNywA7iHY3u1kImi2Naq7qQjS1pz8uct7XtU+kIwkQWgVehZuwsnEvz1O31nUFNW6m4S/
	 p5Sv2g+9T6UsT27YMOMf8zdUU6y4FhKy370NVWznVB1AbiW37gCwzJc3NcD+G0QQY5yUJ
	 aHW32VxkiLpIsShkNhfyyQqFBLpbardIgws8zglMYh1/6beR1LQ2Z93wPeX6iad3NcoLx
	 xkd98Y9WVxkkPgvSi84hmhwbdp+JZEiEfs+Dyq4RVDgaey25MqDAkegXlbrdggjolww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPsqSU2C;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF7F606A683
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF7F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPsqSU2C
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bed610fb3bso93250a91.2
        for <linux-trace-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810269; x=1799415069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
        b=FPsqSU2CFG2mJYaH4MCeRxbVMk5Niey8xNYcKbytoPWW+WVz/NnTfy80ApfvG8j9ih
         dohqy93Og2XSZ3Pxyyn4manoUhfrS0whKgSUsGyh48VVeNnKpxokBVcIzEMzCWZ/v2Fo
         M1GF7g0Uh5X1TzdEdwNFK2VCPkVKJaf+LsdBVTE6SdSR9k+vkJ9/B0GwackEo67mB/b9
         KCxXnN+D9g0jqvfP568HNvNccFMgvcFGRb3tp54dS9PDdgLG/nRNzZoX2+E1zOe/ovGr
         iXHDpQgiXcY3Jr8pEt8UIn2I4GZbnOA2gDw0VDmGR55z8H8dP4Fdq64/Dd4aC+juE/nl
         WTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810269; x=1799415069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDccTI8xYKP0ihfPQY3/veFvE99PUV25ZY/GtwnmxWg=;
        b=Hzy8BD7Kn4nmlRgyqOHQ6C5wVLIVqqip8yrIIboXAfHfZQvU+tsK+qKERC+2Ax98C/
         E4d6ZC+XjlLVwkB8dqhCoxBT70rzKUx5sTYqKQnAgPnp5H+2qi7mfFpWe0Ja4iUsTnv4
         kFPRG6FB2a4vDwoM6guTbXlEPSxT4Jl0hl+LBwboO4LXm2gbY4QxF+1Vmv++G0gcsnKQ
         /mYTKdz/YumuGkGPoNnpnuqU7gLC3EFWCO67Xc63GR8jAjIe9xP9jhDcRhM7Z1i+x6Nb
         d1Pgp9J15Tao+FtUG7vRZj2WFI1U/sb7yVmXeiZGNHltrnQ2kwYWqskdCo236R3ocoFG
         9E7Q==
X-Forwarded-Encrypted: i=1; AL+hErEjjVeby3KlBaWm5RitJPuMrRN9N2o4bxy7kqDdJNuqHGEFI5uyB3um//EuUD4/3BkpcrInRZ/iTrDiqQtvv7VNo+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFE58JNEZo83XDoxWXG56nvX2LwRULtiviO+PaR5wQuxm3XoCe
	0smUL3D5C19ov7sDgkEDUx/p5EQe0ntrpWO6X8deE391lvlpwQmwu448
X-Gm-Gg: AZFdTZeLuJm6CkU1BuiMluqivvTiMC1d/4sW62wrNzb9+B4BU6FT2jUtqDkMyF13LR0
	7Kb5FtD4P91BcOpwmoTgV5K0Jti6k8PS/1FH2X5vStIlgqxoxWLPJwiDB1xAFWroGsryRO87PmP
	ltPQ+N5QRY5EunlQZz4pEXbCi1z9PIs6zzi4jhdtRd7ymZGHPCVscsf/r1zUG8ErXYRT6A79G5G
	Nk9Pu7ffGNdtDMi5ta/i+6RMFGz7uYPlDALUCcUmqq48NLc70tPv6B2mTIjWpHgXM91rmIdzOKm
	YKX4hk7oD0Ev6H1+m6jL2luFIsiiLrrU1y0j8KbDPS7C4zr1Nj8cLo4O5tiPYVnpafP+V3rl4ti
	SY8UY7mfxba47gW0sqV3ifGoLDNnu8MfhFtvZV/MtmaCZz5rj7osj4dqr5W3F9LrjJ0UnJbC4NS
	W1pk9h2UAAt7WDxUCYCXJhdSUxvjGrL1JWS0L/Gzw/hHLDXBplLrww080STL2gC/GS/6QC08QRl
	V1gTCmPpAFx0zUC9oMa1XYL1r6uSrXGCdW3SsBEfc2zW9GX9dHRC8i6KjaPwVTVgOO2SGbcpWov
	UvCwsmCcJ+bRXrwOVkJniHcKKFEm0r3JbuaF85Or34d+QcFH9pM62rl5RLj1
X-Received: by 2002:a17:90b:4c52:b0:3b9:a815:81dc with SMTP id 98e67ed59e1d1-3bbbaeb8447mr25541263a91.6.1798810269243;
        Fri, 01 Jan 2027 05:31:09 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55922717a91.8.2027.01.01.05.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:08 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jay Wang <wanjay@amazon.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] ftrace: Show all saved module init functions in /proc/kallsyms
Date: Fri,  1 Jan 2027 13:31:03 +0000
Message-ID: <20270101133103.748700-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230225926.32422-1-wanjay@amazon.com>
References: <20261230225926.32422-1-wanjay@amazon.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 30, 2026 at 10:59:26PM +0000, Jay Wang wrote:
> Index 0 and index 1 both return the first
> entry, and every later index returns the entry before the one asked for.

Reproduced and fixed, on a79543c10b20 under arm64 QEMU with KASAN.

Note that this cannot show up on a stock arm64 kernel:
module_init_section() there keeps .init.text in the core region, so
ftrace_free_mem() has no records to save. For the test only, I removed
that exception from arch/arm64/kernel/module.c, in both the before and
after kernels.

A module with four __init functions plus module_init(), loaded with the
function tracer on:

            before                        after
  listed    init twice, two() missing     all five, once each

The same with a second such module loaded. 60 load/unload rounds while
reading /proc/kallsyms gave no WARNING or KASAN report, and the saved
entries were gone after rmmod.

The release/acquire pair on num_funcs looks right to me.

Not covered: x86 or another architecture that frees module init text
without the test change, and I did not hit the WARN_ON() window by
itself.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
