Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035486;
	b=qagP7vo7YbEjQJdn/okAMkQ3R4ncwloc/Bq/ZqrnYizk7xPvZrpaavGAMDQwnNNoYRvo
	 Ces8ZTLgeWbM3RkZl9moFBz6fcCcAAnApd24mXfZN35WyLKgpU2v7B9tybqJdZkDIRneP
	 UfM7ZOPlv913uIS52Cg+JC6Xg0EFGQD1BnF2OmzSea2lqUsllw9AlRvkJQXct/rsI05dm
	 ewUoXF+MOAE5lAK0UdNuVLnNN2K/8paZtOGDJBNIlDC+cCZ5oTj7WdLnJmEdjyzjiiqkr
	 N8xt4FSfzZ+KpcUB6PqhX0MSIGA7m11/ypbRHR1t/d7sAvralnRseNYa0ksNRxrTpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035486;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=L8GvRAxBGqYIXuRqUPV0zefwUpDRNqapZOisMoEh0rg=;
	b=X8WbJmRdMHjLVGEsfvYFCpJ0bUu5GreMqIEoqb7yTKHxjSvOyXqeIXkvzqzUlAMhRxV2
	 ZumFyRzFeC0r5ti277aOKh8elb3m/XA7Ou4/vRAPoaseT8vN91eBkm9QEMA+VHbeeVS4M
	 vFSoUYA4rKpLy9bt19i+c16oh07wHUEX4pVQp5ppf4lUJ8nnIbdxC6/FDsxHhEhNGAQPg
	 yE9uIA9ikR3W4KI/HVL+ID19xvCNg7dTyUfjqAE9uklEIL+UK5ctn5gzliExpo12lQ8bG
	 uGKbunf2aB+QpV5Txq7n5q9tDoIFza8dyyBl7tTlDOPUas3nAnYTP2mqcSpXATUF46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P1kjX2d/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E199F606A31A;
	Sat, 12 Dec 2026 00:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1kjX2d/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C967C1F00936;
	Sat, 12 Dec 2026 00:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797035485;
	bh=L8GvRAxBGqYIXuRqUPV0zefwUpDRNqapZOisMoEh0rg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=P1kjX2d/HFfrcofafOaiBvahSn92ReUoYXMxX2yrAgCf5sN4dLk1mtT/wgzNGJ7vb
	 MKg7RrJ+VchOWMjBJ4UiKKAedXNVVpCN5UkBQqe/Bk6tYzZjykvwNdmXKvSq6kryDZ
	 ULKTsEPWj21Lyv5hxKemLAEsdI0DI+csluQfOhAKPhvOITQPgSKDYQSakP38QZtIQQ
	 6L+csv0kRK5HRgj41NXscl9t6pvlmT92bkhxPAa+2tOJi+qcSaWti6JkMS5tOKA+v6
	 b+8fKKRl3OQXH7iRr9RT4GtWMdTfHp09zBLsNxzvs8ifK+46HEnv5zB63J7uKof8i0
	 rcgRavRipfuCQ==
From: Thomas Gleixner <tglx@kernel.org>
To: Yiwei Lin <s921975628@gmail.com>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Ingo Molnar <mingo@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak <kprateek.nayak@amd.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song
 Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, linux-trace-kernel@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, Yiwei Lin
 <s921975628@gmail.com>
Subject: Re: [PATCH v2 0/3] tracing: Skip caller address lookups for
 untraced irq/preempt toggles
In-Reply-To: <20261210181625.434538-1-s921975628@gmail.com>
References: <20261210181625.434538-1-s921975628@gmail.com>
Date: Sat, 12 Dec 2026 01:31:22 +0100
Message-ID: <877bhffig5.ffs@fw13>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 02:16, Yiwei Lin wrote:

Stop sending new versions before a human reviewer had even the chance to
look at it. Keep the interactions of your AI bots to yourself.

