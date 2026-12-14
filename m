Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289775;
	b=EG5ExEv4hunACu0zrJBKIrueAlu50h7gixjXv3h2C0Sf24tjk447SyL/fy9+uoVM8FM1
	 fLjJGUoeGC/JSyG86DVDqWxlpEOEYhIF0pto+gqOSvmh/5pWcMlrkByr6foqquAKA9Gd0
	 2OaMarzyLYAn0cYUZkCIniglNNxXBTOWQjjRTYLVOfIIVfVwy0H94fo98yUGqfCB0jZRq
	 oN8u9MAqdATQs7oPlPV+EuL7RU1xWOFSe2Rh+VFn7I5Gt4aSqJjkwiEyLi2myeSFpXy+j
	 HgWXYJp2LbcFWorglWvHr05fmIwLk9++YLV2RTxPXNs1xxpo8usluLPaAbwscfE5yJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PF+CV6dFH3aNdisMpmAk/BN7XzofJyQv8K+p6EpDy7w=;
	b=M7HfQmN99ZLcvBnwAeWB00eeDF7pIUPTlDHuLnyzFNJe0V17NUGxdcVlyZAH1545qhb6
	 86MkEiqwYAo2iyyyKEYcJKC9a5+UcPNK/3w56du4aEazgNAJ0Vcfmoa6EXQuH4KZCm59c
	 ErXVl2QReqvpQ1GWkvy7uBvVlyupZKfskJ+WhdT895gl1IefG0DOgHleQtCtN8GJpUaGH
	 4jcPk+5qhVJs0TsQ5B44mRaQcFExk1U7o8X3+qadVg8DsBQAvVvQQ9e8so6tT7azMwD5X
	 yR6ggt3SVVwm5pJ6K+s3UObLpVVVO3jtIapi5Bx3WSf+2lArQN/3XWjZvjZYjbmsg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahvm0oM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D860606A31D;
	Mon, 14 Dec 2026 23:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ahvm0oM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC7F1F01565;
	Mon, 14 Dec 2026 23:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289775;
	bh=PF+CV6dFH3aNdisMpmAk/BN7XzofJyQv8K+p6EpDy7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ahvm0oM5AtX8b7jWPKTBp2MX89IDIA1ASfiR1o68M8YLoNUQfnO9LTOAYfJFZ0IhT
	 PaPeYtQjL07TkRmS18BdCvaN750DmGcNcmuKnIDIK4rCNsnWM3imrANMZs5WFgCSNE
	 zcFvCh0hD6JIX6EdHtYdfX6p+eGLH5BaTAZtTS3ciDsb9JHIYtxBL9IlE+HRUHoYyM
	 LNFYXnz29LeDzn1I6geiItCZ9XFq+KWUazWzYIP7NYrP2HDvKGKoAABIu0Y531R49l
	 0GXCg865iPdBI3FlITFzuMCFBvDc0NiUUTiXgUgZeZpm0kMORbn1JLOdzqVSIF6yd6
	 MeGEtWb12arYw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: dave.hansen@intel.com
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Tue, 15 Dec 2026 08:09:29 +0900
Message-ID: <undine-1797289769047759810-fbb99a4910802191@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
References: <20261211085052.19721-1-mhiramat@kernel.org> <c9a49398-d00e-4dd9-8b55-03eb6610d65b@intel.com>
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

On Mon, 14 Dec 2026 11:27:34 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> First, please work on that changelog. Your LLM was too verbose.

OK, let me trim it.

> This is missing something. Do you _need_ to flush all the CPUs caches,
> or just the one this handler runs on? Your LLM waxes on about how
> CLFLUSH broadcasts, but then you also do WBINVD which does not broadcast.

Yes, as Steve explained, the persistent ring buffer has per-CPU buffers
written by every CPU, so we need dirty lines from all CPUs written back
to DRAM before reboot.
If the wbinvd() is misleading, I can drop that because it is just a
best-effort fallback (and that is not recommend to use this.)

> Also, if you *really* end up needing a >2GB clflush, fix the helper.
> Don't hack around its type.
>
> Convince me that a >2GB flush is sane and we'll consider change the helper.

Indeed, it depends on user's configuration. I personally don't think making
it bigger than 2GB, but 1) we don't have any limitation of the size, 2) If
a machine has 256GB of memory or more, 2GB amounts to less than 1%. In such
a case, it wouldn't be surprising for a user to want to create a ring
buffer larger than 2GB. Anyway, if we limit this clflush size, we should
limit the persistent ring buffer size <2GB to avoid this contradiction.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

