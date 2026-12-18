Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631770;
	b=PSVNpu8XbR4vw+MFQDHc+mDCxVhFpmljxnIEAPPGcfa59nh9v22lv4iNa4l+GfQPLejI
	 PSsv5EsYQmYfAuK5oW02ERQTJ/5p/e110O0plJZjR1uh9hflx/S50un982ejrZVz7xcfG
	 y3Rpc82DcU2MI0kdoMjF0f3vFiGew2t8AV4UxrtIIvbRlLLs1mlLTENoWdp7I7QIcJ+TT
	 wjjL4mst9IkhyUI4nw9DcTpPdPg6VR078mHzElChuC73Pt6FPaRVly2NplZBZLxlwe5DH
	 k7ZyVfNAS8ERtXIY3ErTGNvClvqcWfJ6VRjjWMT7BO7oYtfn3wI/AJUPut1YuOjtqmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EltZzxUntg5mjJgnPolY9uUn/nRI2fj9ZimI+Y9j44Q=;
	b=va9a5QnE/uG+LLHwBLY2LNM3ARuq+H7ZQjsrN36DKDO0IWaSUi9DQoHYgWGMuPeAD2a4
	 1lI5L6HGeQaUGTA/xpguBj7/H5ogmerrxm0Ch61oOo0xK2hFGPzQI97Gicw8p80yG/Y63
	 6GP5WosexckyH3pj38VR21eIK2pkId7BlzBYsip8v4LgeFtiw7Ug03dwm7CD0fJREZzmR
	 xag31SUaxRkP+4V109eePly2id2zLjNdr5D8T8AnNIbLIElHMZgY2rVHEv7wEq4TB3oTA
	 RZbv5xJHOSX+DintfO5XjeQx/I+xy+Xe6la2RLcpA8PVG51R3c33sVY+YumTeXCVpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOX+dYRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73EB606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOX+dYRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D529F1F000D9;
	Fri, 18 Dec 2026 22:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797631770;
	bh=EltZzxUntg5mjJgnPolY9uUn/nRI2fj9ZimI+Y9j44Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dOX+dYRgaVe2OsNsNTl0NK0W0RqlnhBA3Xx6vbxMVD00JHJTQXeeuvFqJh/AEe/+p
	 zDfCjlvhve3iHQm1ycbh8NpgXILssLjRNHmnGDBt5VGWzemYKSeTNuYSwB7+20BH7a
	 R1cdT4mkAubyOt1JZnT3oeQ1iKLaucuS22V7W4suk/27RrIZMGYL69dC8rourWDXKe
	 t7cF13FpbrugpGqtbCo/K20FTFbeYGF/utlaKESZRDhKQc2bsldbrEqKqzZ5BfC98C
	 8vrAU+n/SsquX8VH3Fct7vsktF/pIMPyOA4YDYh37M9sTZYiZ20zV1f6qgL41IiK6c
	 w6o9A+PTgzo/g==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Only apply trace_trigger= to the top level trace array
Date: Fri, 18 Dec 2026 17:09:28 -0500
Message-ID: <20261218220928.4104084-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218145012.3e4b9396@gandalf.local.home>
References: <20261218164737.3543937-1-sashal@kernel.org> <20261218145012.3e4b9396@gandalf.local.home>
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

On Fri, Dec 18, 2026 at 04:58:24PM -0500, Steven Rostedt wrote:
> This is a bug when using bootconfig to enable instances and triggers but
> this will cause a regression for kernel command line creation of instances
> and triggers.

Yeah, I took a shortcut there. Triggers on instances are already half
broken (the string gets chopped when the top level parses it, so an
instance only sees "traceoff" out of "traceoff if <filter>"), and I
didn't want to fix that in the same patch. But bare triggers do work on
command line instances today, so you're right.

-- 
Thanks,
Sasha
