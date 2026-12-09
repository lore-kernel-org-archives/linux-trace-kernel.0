Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781426;
	b=mo8rTFiPZ4Um6pADQveY82Wlt66jJzsbAXw45JqHjlKug9LqpTHK4NY3KFjhe/ZvD/OB
	 BmqWsudhZEPM2UK6GFNQgfOfGrlRx6lNEJ2DE8m83Ww6di8Q84bcirrW3Talt4YsC2CnU
	 pbTxFMhwUBqPscc9d2HNDnhwUV0jag47qi79aZezKJDoXore2s3atvigUOtOCj4/6KtQR
	 SDZVQCxr2A3ujhnxIrPUd7iVCsRcmublgnNWSv6PGZKWz4dTzFfuRSgUkEiOADwUvcfe9
	 DZgBAaQzl1fDyl2Z5K/2kE8cHNYekaYg0WcUxScJeMreEZBGkNhg5h0WOqGk2RI4jnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yjubyEmJ2G3SX63GpdNl2fv/yt/Vs0Vq+wvy/WG/GrI=;
	b=oMnO13k83iJu1ddGOPMXGeI/2y7XEbsvULJ/GXGHfWBAHg+Ea+zEniMaAhU6whmvOJqU
	 xxq9s+LGPzfP4s0gZBuFQoB+vuQYAcbXj5qKINqHBmRQqEYQJoEV5pvFk3CgdHEAMPNAe
	 1F1JNh9CuxCtggBhs6JSCVC93c/kGwqlGmCwl2vKElmX1zzPCLdPICvt5ieG5IxavwEJP
	 oiFyXSuJvmjdysFfQ8HJ7Ctyt6q5xzE0Iub9bDr0Xp7twGLzebteNWU046xpX2U/tiK/j
	 gmOhWqDGzo2cjcejWbibxRt8jyih1n5YavoqkiIZxeSEfdskoWOvCH3FXiV8IDXkOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRIPL5bl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69010606A31D;
	Wed,  9 Dec 2026 01:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRIPL5bl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 211781F0092B;
	Wed,  9 Dec 2026 01:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781425;
	bh=yjubyEmJ2G3SX63GpdNl2fv/yt/Vs0Vq+wvy/WG/GrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JRIPL5bl5M1Iq2mCvpAphoPgt8f+age7jEQ9nXhq6mTpKufltd6M1i/GjaABeI8ow
	 pmHslNqZRavMrR7CWGSiLPqrJqe6UKLaD7RrtRVZP7YvhKF3JhxCL5Qn9PjxEEsQgy
	 kCBL1O4gUMXwF9WbtKAf726IZO+CILopNVEiHMLBxwMpCADJ7b8qHmJeG/g3nsMpW5
	 xsVHtEajC1H3EGdJRmCkRCn7GxMBzX9zAUh7ZqCRPgR9mghVxDwd2glxwtzb8j7zfV
	 Wn6qAjVfZc2DUBl7x69AVhFQWII2ro0KwR9WiOwe73A+Jpc33gMeADGBVCbrjdSrAX
	 wkkd6jsmO7agA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "Steven Rostedt" <rostedt@goodmis.org>
Cc: "x86@kernel.org" <x86@kernel.org>, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
Date: Wed, 09 Dec 2026 10:57:01 +0900
Message-ID: <undine-1796781421606786540-f1c561f2690c9853@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202211047.6c222287@robin>
References: <20261202053440.2609843-1-mhiramat@kernel.org> <20261202085057.5a08a448@gandalf.local.home> <undine-1796263658300348744-a6c3a632da02b14f@undined.local> <20261202211047.6c222287@robin>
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
Content-Transfer-Encoding: 8bit

Hi x87 maintainers,

Gentry ping.

On Wed, 2 Dec 2026 21:10:47 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Thu, 03 Dec 2026 11:07:38 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
>
> > Thanks! BTW, should we ask x86 maintainers to pick this via -tip tree?
>
> Yeah, I think this should go through the x86 tree.

Could you please take a look at this patch and consider picking it up
through the x86 / tip tree?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


