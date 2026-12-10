Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941229;
	b=1DKDZPozMIZimIjPBsL8mScOJWOwjjHqEbqnQf5lXm+Wd5DVg6BjrV430waJuRwjRXP+
	 0+MHpzqsm1Pr2wDIwTZM7PP6/tAB6WZNeiJfNGHr1s42LzzJIlNMJCRTKpWOd1QmQoF+O
	 RW2CqspXaRrLNtnc985kuCK0MgxCtTqtJh9zcUaXsmxU2D6HpDN6LvvpByqhah0HFKfjB
	 R3T3ysOeVu6V+ywCwkGVof4y9L1gvOC7IhoxJrIXj2Z+NKq3UdNp2vKFs9Vnmi7SVTCto
	 JKkLkBMfQucIWmyqbQMjTOFroCt9D5QcOZzFAazLGe1HpYlp4kASNDnRYUojyRS3tFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N3NNrpTYw5J/OuRObYYaWqrzHws2Q+c8InM46o8Qr3Q=;
	b=rk6VPcUMYsZ2pwY97bTRrXV9pW38zj6nqWWdkPUxo8oEkdV64MvUecBQMY6Lf6zd6T0n
	 LnMTvLc6ijc4AJ1TELLyuoqNLHU1lZSQ8aidWIPf5fhbWXWsd2nKhT0JVFeqXB1OxsciE
	 EzMYbC/6d3Qs0npMHO3qa9y3XOr1zaeB4CaWaYIak4X2ASGSlul+Q3XgoAZ+oKEjBt7Ox
	 4J4zTe2B37Glv43zqYjThqxXipHNco/fmUBlhgpTSpSLpHMYDA3V8Rc8RjFzXrEp6WY4S
	 SkhbnRATDzvkBFVGmaVzz+GdroHYGWusWa5+SXVmc1ddrxA/nlrQV1FNQZxB2Af0RjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL2FZPgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171F606A31A;
	Thu, 10 Dec 2026 22:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL2FZPgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0351F00936;
	Thu, 10 Dec 2026 22:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941229;
	bh=N3NNrpTYw5J/OuRObYYaWqrzHws2Q+c8InM46o8Qr3Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QL2FZPgD1klVAR0kgQKrjgQ5MgKdRSHFxrvXBPXcQxxCyVGd/0i1OYZKoVdige9P6
	 B2kYTXaG7NPIh57R8C5KsLM4PspZrdxiFgIOKA0qR+50slKf/VNaRlaNTOlqg8vJG8
	 ZctHy7ZR8H5O/339jRYJyZXd7UUbtj9416uIm/TvfBxUJnJqiHDOMT/WzMgKO31+0Z
	 JrN7BwGvBobT0X++W3CBtlxS3+p8RYwYI6AsIkl7p1ym3F28OaCqOSAG4yPT0pnFtD
	 Vxkq8+bu9H/PT6Awf7F9h7/rdSZM/oc76dADFJxWyL0A3BsKFGB92zPWuqS0g1ttPY
	 f55K+SqLABKRg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, linux-trace-kernel@vger.kernel.org, oliver.sang@intel.com
Subject: Re: [PATCH] selftests/tracing: Fix flakiness in trigger-hist-poll.tc by waiting for task exit
Date: Fri, 11 Dec 2026 07:20:26 +0900
Message-ID: <undine-1796941226164250873-59499160808452f5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261210164553.2eae82dd@gandalf.local.home>
References: <178459323652.354837.10711230683477156733.stgit@devnote2> <20261029163452.00d0980c@gandalf.local.home> <undine-1793321554749991836-eb67f28b1c374d03@undined.local> <20261210164553.2eae82dd@gandalf.local.home>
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

On Thu, 10 Dec 2026 16:45:53 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> Hi Masami,
>
> Were you planning on sending a v2?

Hi Steve,

Yes, I will drop those two stray trailing newlines and send a v2.

Thank you,

