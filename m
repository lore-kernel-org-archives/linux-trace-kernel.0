Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907428;
	b=aQ0si4WD2cxMBGJOGiOsU2HyiI6+wYfKmHMmWDkkWCsHeejsYx36dcWgOx8e1U40UV0j
	 vVagemuudt184sGda5j9yx6S5U4wfjpR9wtN1oP2lsvj0UO+lMZVDwgK5zZq5la4Pj9HZ
	 WE8C3pw2KlDKwLR/VxqFWbKc2ygxRdsTDvSKRMV19feIejUZ5zfDuJ4COWQmPMvz1bEmt
	 Yq4Ekb2FN3751e78qN8eULPHczdfjIkM+bPyZStIqWTmelu0Jtw+TRlCzLvjPalNK+ZoC
	 JkYh/H7Bdv6b2iTbg1UReBi2knd6jshtyfEJQyGqEMZ5qkp1tcbP6WNzL4qaswIv6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FBqFIetKozoZML7oOZKXuzwRNIiEJN0TtKpl4tcsGSw=;
	b=IrQELlIlDe7iqZmzpP8ZoGcGOAxOWiz9p5M3efXP+1sGL9cB62mtCgHZEkOqIIX82E7H
	 6r04J7N67eT3GT2e+9itJuOg3phMoWbdrZAqXMI3jNyw288Uq7obCf8fVhr5i6R68+x63
	 2seh1PJHxzVeQO7OQ7KgDVkiFCj2FvI0huqiSxZroqXRy/FX47D1l7us+WCyma20NdBBC
	 RIRWtl0AGWS9FIPBJzvPzrDJ4bcWekiUhz3m4TxB9M7oHfUL7aQKmtyLkfv5IogZb88Fc
	 AJm/ksRZlQnaGMaighNs5oLG5Su8uLKg3M4bUl01mRwjDohEM0UDnQoYKVPKzwPL4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dxjv/Hdp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5622C606A685;
	Sat,  2 Jan 2027 16:30:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxjv/Hdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6ECC1F000D3;
	Sat,  2 Jan 2027 16:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907427;
	bh=FBqFIetKozoZML7oOZKXuzwRNIiEJN0TtKpl4tcsGSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dxjv/HdpXAwbhZUoCo2AmZOH3CcvtBgigGyWcOH7PAPAIsPF8g9GIGmYrtZ2c1qOm
	 VME+CbLV+bMYjmQABeP6wQgxF9pm69lKURJt26eN39nmTWkp/9glZMgB6bYmBORH7r
	 0yWlUJCd/HGWUm44XgnBgM0yiSK4Z/EiLzwFN7ZUy6bLZ5PFzVnTNwgimTMxH+xcsg
	 1T207L8y5PkqzweEu5Fw3dhw2lminNYPmkS1fw2ry9tU0EFjA6IIrw2V5nNMq4UcVB
	 Z2wyCP6egGjhkCgQ2geiakUoE43Jn6hnJeuTsA92cSzODkJQxsZd/QZZNw/E4DTHd5
	 tqgXxkrQV6JFw==
From: Sasha Levin <sashal@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Sat,  2 Jan 2027 11:30:05 -0500
Message-ID: <2027-01-01-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101082957.105780-1-kazuruuni@gmail.com>
References: <20270101082957.105780-1-kazuruuni@gmail.com>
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

On Fri, Jan 01, 2027 at 10:29:57AM +0200, Seke Kazuru wrote:
> 6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
> modify_ftrace_direct()"), but not the patch before it, which was only
> marked for v6.6+. With just the one, attaching a BPF program to a live
> patched function can turn ftrace off:

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
