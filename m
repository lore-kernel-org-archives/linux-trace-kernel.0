Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687044;
	b=AgckHUPjGZIVoNZPawkMxWRRO6D3aK+Eo9dV1afs4M3YTDpBXzIsbQ3wsQ3uo1mv5/yF
	 DVYQkP6o2g+bT5jsFUpQLXxvyh5obINKBDwiUSQoXbcAwtXdVxBhe9bWxH+ngZ52yHus3
	 PtVFV5Ftn+WGcSBleH5t0HqAwD9TM4qIXu3aisAf/tIrYlPla2LiiNxCgXSUrlPqT423D
	 5rPP7yd6hAsJ04N8RSJz0E4841nh1RP99VVOJE2nZZ5uywBu54Zl2avJAfoz3TcHOaWgy
	 s/agFUqktjJIk2Yg5tQzgw5KHtXYU1z0B4bUzW0nConn1yMcBIbQafkqYaBWiF2XeHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e73/Rsp356ASQf/+9WKkWT74YxaAZIYs5qYFEzuLCv8=;
	b=AzukegQa7gBJpkl2iDXWcgqE/6bVJKbKVHOjRmg4FfF2suVqqKGapTzYNRDUk8RPP04s
	 6Vk/upxsZLlhGF91D2/eWOa7w7Ft4H06H2ApXI9gDD8De7RwvHujicYt+LsWmBHxUrkq2
	 6Yj4F+wwQXd+cBjKFD/f8Fppt82Cw0K0E3/79kY6qFw6smGLiVb0nxy4Yw79zRSnBYR+l
	 LBGs+WeE6pQmFx0MwoX6874egv8u+pa8soQC3HyuBvjXxOnQLTAqRAjgG8AIqNq+4fGaO
	 pkAR7Tg5zqLlGFBdFxARF8nHe6Md8mcnoh/g2AbWRdzSj/+umSNHF9Zq6cUbe5r85Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqgmrXnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1105A606A32F;
	Sat, 19 Dec 2026 13:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqgmrXnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3593E1F000D9;
	Sat, 19 Dec 2026 13:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687043;
	bh=e73/Rsp356ASQf/+9WKkWT74YxaAZIYs5qYFEzuLCv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqgmrXnSQ9s7qnCVnnu6MukyCPk5Y84iTBK3wcqb5EgtSzPc000J4PcLqTCbGGooN
	 cc4VZRFQh4H5X+c1WGvHQLezxVzii5UaQbCDVkovSbx24NUyIii4aYzoU7KRfzq0FG
	 0UvEP30JYKBYAJunE76dHzjMyfuj0hyvYu1wZNQIG0Nka+I2f8SlVZrr/0BCN/MPMN
	 lgVVh+jSkwlfMn+l5vlYaAkbacmufg0Js6YvANIdbyFg34coSl1G34pM3SZeC53IL2
	 N/DkeXnQsk60tAWDD2a7dAK3Ur86OATZUd7Rh/wlufoRzTE6C/vi3jIu6swDbXn4HE
	 AsorNYpYxlKAA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Weiming Shi <bestswngs@gmail.com>, Mark Rutland <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, co+bba0c6b49150bef3@bugs.sh, Xiang Mei <xmei5@asu.edu>
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update failure
Date: Sat, 19 Dec 2026 22:30:40 +0900
Message-ID: <undine-1797687040362487686-580149f783e896de@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261219081604.539fe748@robin>
References: <20261218191904.1532531-2-bestswngs@gmail.com> <undine-1797682262924155206-2a675b4abeed0efb@undined.local> <20261219081604.539fe748@robin>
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

On Sat, 19 Dec 2026 08:16:04 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Sat, 19 Dec 2026 21:11:02 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > Thanks for updating! This looks good to me.
> > 
> > Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> Hi Masami,
> 
> This depends on changes in your probes branch, so you'll have to take
> it (hopefully you test it well!).
> 
> Acked-by: Steven Rostedt <rostedt@goodmis.org>

OK, let me pick this.

Thanks!

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
