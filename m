Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720567;
	b=t/yVCzTwa+9544+yWyulVcG3MVVHNHKmGUv4MXIsKrTaRAiQmtUHTklB9ePHtnEUFM/K
	 v8MTtOtCc5e0ubEMDgVCEk/C8b4PxSS2N6wePduhqwuVELRLMn+pbLCJdPHYawuDzRL/E
	 44shSljbaKgVMWItvv4QLKhxxYDcilFhPfzeH8EQpMHzdNGNaFTEuSeSRdg9YDXML5spm
	 L/eblh/y5d4mbrYVAUVervSKpDgWN7S5puspxTWb7ng+G6kBsgnK67wI7LbML9TeuV4I0
	 AarIJP2YY4mtzZJIr31sRENSeb0vz6hII2H01zkLygQ+8wkS93K/JXFJiXwncY/4kEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iDWJPmHXqktKdISrEpheBcI8k7tin72XqGKgOTlMzHA=;
	b=K5dB+IHk/5oqubSuT4aQ7Y30BfHUrurWwquoGvxNXvJ54DurkURJlZl6xjBvE+44Gbj3
	 ODTo8nbCZ2goCuSXM7Cv818GMmU31aYB0WVPXHDlesFS1h6VnsE6xijcBIlsuX5QkWUOb
	 SNGXiGd8AV0V4uWNEynXwFQJ2VbXB8tZhsm6Jd0FOhjWHoUwAEpQtO1GXSFcnUrovd0xw
	 wAHe0CZmG8woRr2biRw/w5t3CAGThGyeTvDgdzn577K0Mv03o2+Wfgcx2tKOfJzVTsnzf
	 i6yDb5A5B7lAwMhhu8MYdm5wxjU2LaPfhI5k8/C47la/qOx3g1pSe7Drz7s7VhI/wAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJSFQ+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8C4606A31F;
	Thu, 31 Dec 2026 12:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJSFQ+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FB531F000DA;
	Thu, 31 Dec 2026 12:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720567;
	bh=iDWJPmHXqktKdISrEpheBcI8k7tin72XqGKgOTlMzHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cMJSFQ+EEBj6OL6bpJtNGljTRw3RnbMv2dAISutdvH7NTABafnorYxUAT4l3ugJRI
	 HgTt9wBlBRg6QwcOgSIFoWFINL2xZHTGynoa4lDvuz8OZCYLN1jo6BXMeVNuvXC7nL
	 zQ+kLw0uSnArctMOiJ0fQFJ3186Ja0OAhpQGhArrV+SCSdHRqGrLJZ0VzWUU1vIZYu
	 6BhjQK9WER18W6z+QlqaRSARb4GMNZdHWM8UwCXOMEZYLPT5r+jaMYcZktTIxxpcJX
	 ZutMyQ2ofv2BjoNvf6qbWKqng5s8jvpe5M+yliGcpKtfI1K3rbDIn5dZp8lVC33zFB
	 x6iQXAspFCMVg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 13/26] fprobe: Pin owning modules in register_fprobe_syms()
Date: Thu, 31 Dec 2026 21:36:04 +0900
Message-ID: <undine-1798720564745441870-19f1b87f86c67aaf@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293021@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org> <20261230150245.82233-14-mhiramat@kernel.org> <sashiko-outbox-293021@kernel.org>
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

On Wed, 30 Dec 2026 15:49:34 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Can this pin a MOD_INIT_TEXT address that do_init_module() is about to
> free?
>
> Rejecting within_module_init(addrs[i], mod) inside the RCU loop avoids
> probing ephemeral init text.

OK.

> [Severity: Medium]
> Is there still a TOCTOU window between get_ftrace_locations() and pinning
> the owning module here?
>
> Pinning modules during symbol lookup under module_mutex (as
> register_fprobe() does), or rejecting !mod && !core_kernel_text(addrs[i])
> and re-verifying the symbol after pinning, would close this race.

OK. Let me update it as so.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

