Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353559;
	b=Mi6o9nvikzKh7U3FImI7ggi3hX7nosQNC0fvmtdC0cnYy5w8m0wuPTkIejxqm88caMLV
	 Ri1x8gsdfXQxRjzLNxRwBnImNKT2MMhsJ8vABNd7VSSkzj9TSDNUDx7Dpzgt5TVbH5LYw
	 Y8+zDPVLUwGcXh9kMsE5ZXBy/puJRHBjikeSpYyBv1dlVxJ9xECSebDBQnzJCVTMYqTqz
	 R8V2lS1A1DlRKQB90qHNtrT2caPCF3Bh3QCNWRJaRtqvrhstVcS8ysXrth1JxBqN4uZvd
	 3DsN/k4yXUnetA2OedbV+97u8vDHvHHhGTmlCPEdctSsOERZcTAjOrG0S9mZbLtYH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qpnXxySdiFobGPL6jK6cEeTAJG+h15ngdbEn4D+Vftc=;
	b=Mx+RUjTyIL6TI3hwtkdlu1Y4wS2XH/L8XD44bAlht4gbCFwbuz1moYbsUHcw1ddaxHpk
	 qc1JgLYUheKRPT8YW8rBhS2tkm93JZaVT0K5ksgdssO7LlnztrCTci4lWhP8W0ZO6BO09
	 Rg8jhKz12BQpxY3Sf1b93OB5Z6wNGj+y4mjsInl7BUoowa/DpW/wEEELyly0dru03OSpK
	 IbfBQeGwBSEYkD4QRJrobK6mGKsMQ2WGwGSEX/ffKryw7FCl7OwgHknNSZPIYxmFVxzea
	 ztUb+nXP98v2l8jJZHcUW36wcP6KTQXQwWIaDvg/jHfsJfg+OshFWS7f592J1WYmRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1X4+tvq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59187606A698;
	Fri,  4 Dec 2026 03:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1X4+tvq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661B61F00A0B;
	Fri,  4 Dec 2026 03:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353558;
	bh=qpnXxySdiFobGPL6jK6cEeTAJG+h15ngdbEn4D+Vftc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P1X4+tvqXbnNWEDTL1KcJpF3vIMvyPZU5yrnlkgsz3TlL24EAK44p5u4W1htfCdz9
	 znNlpv82Jn3NKY46uk7gZlpDMzcCjxEwUseiI2ULH0EU2lRIu8fV6Jmd573or+fTgN
	 brDd88PDvs+BuqQWdDBqXQlJ57wmpPb2/FJ/GSpXaM/gjvwR9XEQ4G6hMnkPlmG+q+
	 TMs935ymsCzfJA24TAdrqhRtR2UCwQckpMXETnfPdqKWjrvFVy+jRyjJcUD01hW6tG
	 9RvhSANekZ2A0cGOvZnkRNl3/XYPka1D0HC+KuWUFkSXST4yHklVuHQ0XumvJnipWg
	 NqwhiH2qjcrkQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: Antoine Tenart <atenart@kernel.org>, mathieu.desnoyers@efficios.com, vmalik@redhat.com, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and event file removal
Date: Fri, 04 Dec 2026 12:05:55 +0900
Message-ID: <undine-1796353555879112942-6770516dbe1af3c0@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202210631.556a1ba8@robin>
References: <20261202162333.168965-1-atenart@kernel.org> <20261202113356.744159fc@gandalf.local.home> <undine-1796260833367088696-43c903a19e497330@undined.local> <20261202210631.556a1ba8@robin>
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

On Wed, 2 Dec 2026 21:06:31 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu, 03 Dec 2026 10:20:33 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > I can pick this but it still has a sashiko's comment.
> > Should we wait for v3 to fix sashiko's comment?
> > 
> 
> I believe the Sashiko comment is a separate issue that could be handled
> separately.

Agreed, so

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>



