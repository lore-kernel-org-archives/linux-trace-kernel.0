Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467827;
	b=BiaEWxuwEe4SyiHyrt/qeCk3V6A1Z9sXSdcF0J0zXa/bkW9yDqGdktNIgslnRBpa0DNG
	 YV0v+Go2Eu7GI2eSXPIjVYOU3dvh9RAz0L4wtNpSxE3SebGAE5q+L0uVQfylfiAL84OOz
	 Bb0uae1VbX1Bo/WDkiYKjX9wuvmFE2ijmCYBvnfpQ1h0fqpPJVup3m6BpgTyWKblngftN
	 sWkyrMoVcDQ0RlzECdZz5WxxiyuKmOiXV+F+THQ8iMzZ+8+Sb2ks9NlDb+GFNEwKDY9Ef
	 ljPvc8Fi/H4WJdCasu5y1TAA7EezHW16TeBu6NVeO0q0Bqea+GN5FKDY12mjx3p1n/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467827;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0oKhqGnaCu36V6iuEy1oOXDeXVsiSPvLtpKS9x+H+r8=;
	b=gvObXzG2cv7HYorENfKaFtOXVur8u5e0gEYUC6z5quU+kM/8BQC3sjg7+Fi/wdamY896
	 WnCVCpQyhmjBW9nh2tATyHcNi5WhQsHuVvs6xg1Ty8sSq7o61yraFGzzJ4HorB0SFWQ8N
	 uDrdNIKkH7dhRtRClm1lSNdn8cEMsKgt56EE+VbydihIAqM7vx058MaLf8bKdcsXeKGp6
	 V7X78E5g+uLOtLeZbRIHptOftwsZbuigsMZ332wUjJf712z+YRDIY/I0EJ79v+NSSFw+c
	 K16FpESl8qZ9W/7+KT1zXdiv2LGC7kgi4jpQ3cTVfG5K1fODHdAYHSoC0RgVw5AcqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=haV44nc+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0016606A31D;
	Thu, 17 Dec 2026 00:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=haV44nc+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3D4B340E00C2;
	Thu, 17 Dec 2026 00:37:04 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id lB3V5WPHIWOq; Thu, 17 Dec 2026 00:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797467820; bh=0oKhqGnaCu36V6iuEy1oOXDeXVsiSPvLtpKS9x+H+r8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=haV44nc+i3dpXOn2wSZNEv6wcQp0Ks1wRw9gQnzENaW+gv4JD8eqEDtG1WM1GC53M
	 L+8NlJO6A9XkzGigl/+Zxcq8NR7E3qXI0yXYrKyMSDez9kVxstQGN8r5DO51OtW0P4
	 CHCBq5/4lRjNbKlyl6Y5Ke5fGzzSoDDi3iv62Wa14xqzIeGb2NIZymMhfqV8vO9iUr
	 NftMDhjU/qJQhziOZoXzclhSM+95UZFlEX3ggJPxPUBeWD4MSjkdHi3DkvjvnNnhoI
	 nZyNjVhgHOK5ydmR6IqwVANKCih9f39PhGcX2X9KJin2V0HQxs29Hd2aATk7lm4MOC
	 8/fWJQwIff7IYHjnGT2G+tJ4eLat6dYOQkJfgPMgds04gSLhjst6R0dfGYfFwv7rnp
	 2k3nIW8AgJqnm3N4Q6C+j7lTEl43ld7H975MWwMrblnUMhVE6guiXbRpHhIU1fAdDR
	 tYIZcBkJ2bUOXANhT8dUnHxSmi2XEEV3ErOtWGLdycJR6uidt3JL5BKvdh3mWZA2y9
	 qpWz47+Rb09vU6KAgxiyEPHB+fbiqArj5z+RPzd2MGlV89KxmUdYcRiDX0lqNA0nhR
	 x95iFb3SfvRyAtRb0fJZSvp2Kx4UQDtrq2Au2dfJoDvhWnWqMh4mjIScti6HHx/YAH
	 K6yMHDEG2LVbVtZJzOfw6xA8=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2B44340E021D;
	Thu, 17 Dec 2026 00:36:41 +0000 (UTC)
Date: Wed, 16 Dec 2026 16:36:38 -0800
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
	Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH RFC v3 0/6] static_call, tracepoint, tracing: Batch
 multi-event tracepoint updates
Message-ID: <20261217003638.GBayMuloYqasoRSz19@fat_crate.local>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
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
In-Reply-To: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>

On Wed, Dec 16, 2026 at 01:19:50PM -0700, Jim Cromie via B4 Relay wrote:
> Enabling or disabling many tracepoints at once -- via events/enable,
> set_event, or tracefs instance teardown -- currently sends separate
> static_call and static_key text-poke IPIs for every tracepoint.

Stop spamming!

Dec 15   Jim Cromie via B4 Relay [PATCH RFC 0/5] static_call, tracepoint, tracing: Batch multi-event tracepoint updates
Dec 15   Jim Cromie via B4 Relay [PATCH RFC v2 0/6] static_call, tracepoint, tracing: Batch multi-event tracepoint updates
Dec 16   Jim Cromie via B4 Relay [PATCH RFC v3 0/6] static_call, tracepoint, tracing: Batch multi-event tracepoint updates

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
