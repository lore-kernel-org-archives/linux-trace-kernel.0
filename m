Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411652;
	b=v7Ey9gKDSR+C7HPK028+jCPkAAud0ZmnueufjStG8eTJwEbyPXl9DKlgqsapbM9htnNM
	 0hMLfdaRiI7OMMrY6eK8B/x838BvZxrivHrBZwxzs55Iqo1uXbGXrUXQSqkE/Z5qZLEya
	 XxYc/ZxUhsPcm0co7ECBj1WsgTXyibB+nyoT84b2pN+Tmn6antn4p8HTEkxJAWEHnAAV4
	 f1UED9NZeXeKpCmZjTgHebSqBBLUBCJoneDdcc/eDweCSJl5Ns50ycz41YPDE1GdeFPWw
	 EXgE13GIkFu2FKwu9K5E7/KodpDL8751SYB6wCV7mcplUUviHgg9eUzlwp46IUIyNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WC1NqpStnRTBRnNHQE9JGTs+l7Mi01Q12dccWgmCtJg=;
	b=FVle1Xu/11Vb4/3oUmKrafm0BqDHr/m6cIP5uuM2lPaTEfXz2m/ze28u4C8G9n7yBv3o
	 Yz4v827j4zcLjKBZ33IEYbxzWWo+s52ucJSgiEslMpzsHMEhlWcrUHBf4JuaQywRRqGMG
	 ooly26Zq1yATv2WclHroaET22YMVs8ex/QaSs+/16o8/Z9TBQTtN0E3cJGyE6l2+Q4u0i
	 UCRtpmmdoOsnRqwmWuPxcLeMkYPxsgPzDLv3xXhkTKT8OIT0T2iwL1MSxkG7HpXAxkRKm
	 OEvkniloUZvXsbkDWKBQ+BnUIPvIYJ939ESY7pb2xY9fMT6fWCRhPcwb/wRPLrV5xvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NimypZrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52A7606A321;
	Wed, 16 Dec 2026 09:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NimypZrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6281F01566;
	Wed, 16 Dec 2026 09:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411652;
	bh=WC1NqpStnRTBRnNHQE9JGTs+l7Mi01Q12dccWgmCtJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NimypZrdrGqhmRX8hNO4C4s5aB+PqP8M5AO9DevYs6tHl2/wauKvIuMe1FaN/vkMW
	 j534nfF2K0f4beWEygJ1QNqAlj619pP0/xHoBMNj4wawRFO9QB3km0vxQcPOxCzxqE
	 lnbv8B+VUZdRvajO6pGnLU2X6avDpCEAF1IL5ZVvKvrUnCMwQ0KYdpamvFAk9c2Z5W
	 siOVS2CnT2RF5G9Alez6+giPMx8jWLz4BnPKkdKpfWfCZ07QksXm+oOOvN+vIonCg0
	 It9nKpW5jtZ82FOaYQfjxHf23mWjtMVS8I0C9PTBZV6ULQU7Br/RQJlSRt4ChcRRa4
	 Nj4j/3BR3NG/Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Tianyi Chen <hi@tychen.cc>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs: tracing: Explain how uprobes handle file replacement
Date: Wed, 16 Dec 2026 18:00:48 +0900
Message-ID: <undine-1797411648818562565-77ab89caf4a314c6@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261214050808.2913602-1-hi@tychen.cc>
References: <20261214050808.2913602-1-hi@tychen.cc>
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

Hi Tianyi,

On Mon, 14 Dec 2026 14:08:08 +0900
Tianyi Chen <hi@tychen.cc> wrote:

> +If you rename a different file over ``PATH``, ``uprobe_events`` still shows
> +the same pathname, but the probe applies to mappings of the old file.
> +The kernel does not look up ``PATH`` again when you re-enable the event.
> +To trace the replacement, define a new probe at the appropriate offset
> +in the new file.

Thanks for documenting this behavior!

As Sashiko pointed out, if a user defines a new probe using the same
event name (or the same default name/offset for a byte-for-byte copy),
register_trace_uprobe() appends the　new probe to the existing event via
append_trace_uprobe() rather than replacing the old one (and does not
automatically enable the appended probe if the event was already
disabled/recreated inconsistently).

Could you update the last sentence to instruct users to disable and
remove the old probe first (or define the replacement probe under a new
event name and enable it)?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


