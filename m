Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789035;
	b=dsE763NIo+dlVMQMVhE64Wc+3bA/KNxhTGOLE+6JKY7iKRZUEpnNBQx/fv0Q5PsKN7L+
	 GU+8drF6MQ6H3Gznc7Y26S2lxKr7YcpKeMJGX/b3XS3V0jfP3iuVmqiK/BuEjakRCixX+
	 PlTQ+VbfRBBVPkcYx1D7O+C2w1Oja3mTQji2aBQqdQ7m21L3GWlbZxRBbKlDAOWQ27KfL
	 KgsLz+Jl8hUkip+w18DDdxEmc98hqf+wNfdl5LeDz3KqHn/BZJdoxsNEaRtUih9eXliAb
	 AFDrXKi2pqsoo82kA+YFLPQMLeaUbAi/AV2JL9oBWLmyutsPgToredR9P2202fUl2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
	b=PvUH6N3w1hwDIh3ZXTKwuFMfVuQ/V/PUjDKC0BZgK/y2mw7rqqRT4KaiBLvGYI6lJ69K
	 6g9b2wCFnmO/pURh3DjyVP3Oraou5k1GFWX+Jj2ZC/msJIxqWn2XF3v69fOS/fZvMBh4K
	 akbSc8QY8+BTIrmGkfGq9zVP1VcFSmo/Ln4HPF7GEMatZu9oM+BnRuIg5ZAXiY1C3p7Dt
	 6QqFrp8gqoiS45ZHoOJ5e87dzxKTlO5g7nHbyJvqyaB01pAAraH+R8Wi8weTNufWtdpnP
	 SKEUXGOnmdOE0Jf+08Wr8SOquFiqhHQ4rNLjCCXHG1uwY1ZfWzfbdsQDb5v+he+2P6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O4Rt+F0/";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE201606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE201606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4Rt+F0/
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8663b9e669fso1708937a34.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797789034; x=1798393834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=O4Rt+F0/5U8Cb+IDeCn2OQzD2l8d4R6wrWHTjtccKRrLj4GyK5aYXrMZ4cMq8V1gm3
         MIa6ulSBkWerZLDlJvUehJfAYFNpqOtjRvFBsWESAXgUM83eHWK5hvz5OGA7Lvrng+kG
         hVOfeweJhbhcRgoK38jjvgX5zgB/CBTx3EpAr5r1xzUgEaBhmhenHKvoWZM9f9jBtTfo
         FUBajr2xrRR3e+phfXZ0bglTt19fI/EEKCZoLgNd3I222w02FaPhHn2EWTSxlmuWrocv
         D5BZkIQrhpG9n8GYjJ4an7vgdrk0Cig/0W62GlOEO0T9NBaoRZH/o5TBbMJGNJXpNIuN
         Y1Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797789034; x=1798393834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jy0fQ0xVn+CI4KNjUeY1VuojtZDoYtDQMBSOLnDEAbE=;
        b=vHqYlae/73x2HpxpiyoNv7eFEb7OXv9aXjacWbuy4VOFWGGuJnjKcrKZJKhXb8r0sB
         1tgqEpEpQI76lABoVt8NcXrQQ0wOfvPL2JpBG6hu4IH2OyopeTau8bx7II/0cBDYAVPI
         ouQN65s4AzTv3svhZW50UJxFtMdOntYC5LAyfIIv1g6gaEBrK+qaRW0vbzLRK3Ai9yq4
         cAUvF5KJ94aJlRawkLtXB6dqwKkPHDy8hDyDDFotS/KJeUkQu/KCH5zqePlqC2AdMY90
         1wnJO+1bIbo0ffMwMrH/L+lRe7MtVLyN6TjmTqALH3WsKXCWnh/aTIIBN1c3wh49HWQh
         ERtQ==
X-Forwarded-Encrypted: i=1; AL+hErHG3qn/Mt53MYwGZ1Oxwh72CexyHSTmr12Tdwi8IKLS+FXhDDOhObsHg4nH9+Np2zlY+UPK7uiX9we9DUQwp6+Gqkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uErwv0pMjU/GPHKDEFT4DBAbev9zlzsqaeOqy/qsKceUAL2X9Wd
	2fnhVUh0imOU0McU7P2LrxkL6jSXgSF6FVjoSUEFjd+cxwuoC2Y34+VZ
X-Gm-Gg: AZFdTZfNH/ra5tECh+7m8wIY2ZXCf0SocqsEOSAlT08yaubPZGNGyzp827TrNX2cu0+
	hSVC6xhdiTlzXm/lQDB3hfhnsI+wTNQEXy6Yy0vHI/iUW0QagZkdoCb7+AMdUfEcUZSwoJd9loK
	PtkPrEK3eeMmehs/JQRAZMT7NVQ9eh0rdft1pxqV6xMe6bhR705DIzvi4VIDEZB7v9IWyEdbsy5
	r03dksljpU9yhd4jZNk65uXbEN6/HZQRDqEgJvXDXB7nrPHr7Vys+izAsGo4dArvFogXlXcdD2L
	RHrrqwzDiyU99RH7uXQeoDBAgrOrr1bUQ9Fqog9xmK/9CcxsEHAmsr8R3CGTDCZXmLgJIE7Eruu
	appdSm/5mLKZQVe1efzX0CxKXpmD5JnXtrQ5yefImYXfcAdHmAX8a+8Uv5bkH7Pce1BVJsmFRZe
	fk4RS+Cyby1VG1Omv1JsbiXLcGG6hHC9a0ZWFh26sKuLKdKLT76HCg2QkVsdjN8m/iBEimPpqu1
	HoKAyleHIDUIa+16x0ira3lv6/juaXzwH6srttdxovvxXbLmw/bPVaLLyPlDUQpZA9/2XYT+lOG
	UrW6WeoPp7glzeG+1DvweyzDsXiH2kQcmlmK9knw4WXu+9PSEg7LThqzMYiw4ZgJrfJuYQGy8l0
	9lJD+nGf9dLJbJ0HH9KupaO97j50XpW3UsFInVS1NmUM=
X-Received: by 2002:a9d:65c8:0:b0:866:61fa:ec0a with SMTP id 46e09a7af769-86661faee91mr1317411a34.12.1797789033735;
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86666d21a8bsm1164256a34.16.2026.12.20.09.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 09:50:33 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] arm64: uprobes: simulated instructions leave PSTATE.BTYPE stale
Date: Sun, 20 Dec 2026 18:50:17 +0100
Message-ID: <20261220175027.44518-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
References: <20261214184053.7427-1-od.bjerke@gmail.com> <undine-1797561505702689503-84fecad887e9b8d6@undined.local>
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

Hi Masami,

On Fri, 18 Dec 2026 11:38:25 +0900, "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> Nit: maybe the flag should be cleaned in simulate-insn.c instead of uprobe
> handler. (Then it can fix kprobes too)

Agreed, and v2 [1] does that: it resets BTYPE in the simulate_*()
handlers in simulate-insn.c, so kprobes is covered too. Sorry, I
should have replied here with a link to it when I sent it.

[1] https://lore.kernel.org/all/20261215104727.74721-1-od.bjerke@gmail.com/

Odin
