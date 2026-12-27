Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346047;
	b=kBYzZnG4ZKhOrBlWvjSVDvDRkZMTdsJn9LP5ETnnrUjARScSDnlQYeGLlOJdjWOEqab7
	 3/D7SfKJriDby5TJZNdR2XWKkCG3+pVrEEP/joIShgH/ZPk7urZFxd6sA2RhhgAbH9K6K
	 Z1pe1gWVI60hQ3exbgIdlM6g2yifkdvRtYvpgQJ6X78yfG4bFI1Wt/Gk4wwed7PrqxGqt
	 759pKraeIkIaRSOJRe0Ee/4H9uwalAr4q9OlLF7n7D2z6ea/sqsZ4sbIAxcDO0I605JXb
	 RuzmaWEt0i7wdvD1UxHCCpF6uHfqaKrMETYPMhT4mpNl2yesO8VhwiaSvNuwzXgbSng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346047;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=S7cnBFRb4E38T5GjPnjPR93uWoSYmyLDGgo/2seXC3U=;
	b=iBHsZJMem1R4s1gWXu3vj7Xx7Egrx089AI2D+TATWhpXoXOSR1nxJJuwu6s1m0vBIblC
	 lpQYbh2oNXa6jWLpMEQB1oxVnK42gOGYFXgIJXV6LRsH5fNqprbiFltMivt/Q0sM7itU1
	 5liZ8YaIdlxmK4/3i8GVo9BCtpPgIJiLoZ+El/zP+N1idudueG/kevnugjbRUWLAmO0+B
	 srI0Vo2vChTnChBhWziwIVDVgBW+qi8yAtAnNVG/vu+UBJuY37dwBvc5yi5V2QY/3cA+U
	 M2YeFlOnfrxtKc1XH6udNhFILRi9UUhRntX4GXtD+whk6CPrbmbDfrnpUt0XXVal2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TCkC9+jn;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3FB606A31A;
	Sun, 27 Dec 2026 04:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TCkC9+jn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=S7cnBFRb4E38T5GjPnjPR93uWoSYmyLDGgo/2seXC3U=;
	b=TCkC9+jnfC0RawdX8dnuRoUnDEqs+MK3fik2aNlBNSseAVJ2+pGnc3GngPZaUR
	kgaiIj4+3RrfKZnIfgrnCTkLNhRAxdZtrZEYeL80E7bXP1CgSZeBtn5ERmQop0Fd
	bGsi/jiXSIkeJHvPV+o6pgK2hCyT+K/BUusCCmhV7K0eA=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: show tracepoint_string() strings from modules in printk_formats
Date: Sun, 27 Dec 2026 12:19:13 +0800
Message-ID: <1798345154.71658.223845471648827@163.com>
In-Reply-To: <20261215102820.6476ca2a@gandalf.local.home>
References: <1797343937.113119.213280381830014@163.com> <sashiko-outbox-270805@kernel.org> <20261215102820.6476ca2a@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgDH2pQdlTBrG82WOA--.22693S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOjgxUUUUU
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC5B1TyGswlR1vjgAA3Q

Hi Steve,

I just noticed 1e443753bfdd ("tracing: Export live module tracepoint strings
in printk_formats") is in mainline and already covers this. Please drop my
patch; I should have checked mainline before sending it. I won't send the v2
I had prepared.

Thanks,
Chaosheng

