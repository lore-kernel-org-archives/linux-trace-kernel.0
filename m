Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860357;
	b=uWp8Pk67VzGoDeLcWZ3vZ3HaWg/yIbQFoasOM0Pbedqq0CzICqCkCj5EuamnkCQAR/Sa
	 GE1A+ydbFq4f/4SPRBBwYu/Qrr9LekAR3Y92PQjieqN1Gkar4kjMDNNgDn0/uPMXz0BGa
	 Uo3TCXBdBwFb2+RM1KR/lKlqKdKQVnzWZ6xEBYbl2HdBxb+89pl3jImjUrDYNh5cA29O0
	 4P8J39hWBiL2xwdOow9J8+VFaS1v2fS7Ex3DsnIwDN1KHWSPqCOBegcgGF7kuKPDpWi6P
	 T5eiVxQuEhihC39DGctRkSgDrF4SYpqjvB2+Fyn88TYMbdgQd58QPrPjxc9ouMKDHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZagRlo6EN27fjOb3EDwtDZQVPZrFlyClwZdAiVYisy4=;
	b=j5vLfLcVg9xAHpXBhrWBRYa2zmA/26eDKH8CPI67HvCg+AQNRNVZMYY1rqKwfx+NWSSe
	 lXF+FQ1O/Owhpc/PDmZFXx2JRDD+8DfJJZ5DExYAoZklZfSPggN2iGJPFZyP9cquHEbJm
	 4lt4DM/n/Bgx/2mBlCYkPDWdYNDBYUCs0QWVzRS+XZ+Zu04OIp7E8lnI5/KgqXV5mhll4
	 NAlYYki0jXskFPnLFwBXQHELTyJ5N+HZclLCnqgyL1+dnFV5XGTfigjZ5lckKDv/AkTUX
	 hh3FdQ8eXaF7RkP1pQN3Gh19usqfTMABJWT7r7Y7vhHju9kyUCXHP0isQtevf4YsjXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNggzESO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C44606A32E;
	Wed,  9 Dec 2026 23:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNggzESO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CA0B1F00A11;
	Wed,  9 Dec 2026 23:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796860357;
	bh=ZagRlo6EN27fjOb3EDwtDZQVPZrFlyClwZdAiVYisy4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNggzESOQXiW4NDhom2Mv1QWSJV7iKjM9OpAI4gzh/85UEJxtmNqWRiq9QkWcYA74
	 SQY7KDvp8Qy1UaP6Y+9RoFaBFFHatUgbWI4YHrYy5YxyECtTHZiRlPt3kAUlFEEVP6
	 2RHeFMDr6grhblcy6PDhfiurb1DgN5a7rOYtZmiEF1Khzw719yf/SUGpteMWD3tfuT
	 WxdOma63YzkVAEf2YZe8+ACRUwLXCLU7cSMl4UCQRrLy+d7HQq4Q5rpY/ymhRzW/gV
	 PNYvSjzn2mLwCzBTqQ47q+PQZAQnj0OvxuofkiaVLeFjQ60gvH5WGRs+r1zNh59+q5
	 Sh998orjEpfYA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: steven@rostedt.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Antoine Tenart <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
Date: Thu, 10 Dec 2026 08:52:34 +0900
Message-ID: <undine-1796860354445927867-61bc510a0f3a1001@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261209143108.6bb9688c@gandalf.local.home>
References: <20261204161150.21170-1-mhiramat@kernel.org> <undine-1796462574527977604-0da2a90da49a73cd@undined.local> <20261209143108.6bb9688c@gandalf.local.home>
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

Hi Steve,

On Wed, 9 Dec 2026 14:31:08 -0500
Steven Rostedt <steven@rostedt.org> wrote:

> Hmm, this patch doesn't apply cleanly to the fixes branch (which has also
> been pulled into Linus's tree). Can you rebase off of v7.4-rc6?

Sure, I will rebase it onto v7.4-rc6 and send v3.

Thanks,

