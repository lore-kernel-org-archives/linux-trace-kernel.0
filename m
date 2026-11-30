Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058025;
	b=TOEPDVPVWiQwimKZ+Hdxdwp1NPI/TlrdnzjJV6ntyAzT1kiicqMbY0pintnDGpVXLL3x
	 ImjLJxilqBK2rV7y6It+8Dz4I+ZZbBpDJZfDrJahyVB1KZURNsJxV4rIXJAqZomCfaDkj
	 MZXt6A85qRjBYLh4lUG9/WESCcRXUxWjcqTJbZWpsBitDQrz6AKzf1iQJuhjzABVkOpVq
	 RSUKt9xbMDmSpfyBE85kQNnilWf2/CMM8jUtMDRbeB/TsW/fiSl70BLJmz7pQSjJ/miq/
	 IohsE/2HV1DF3hbiv4JLNo/jAuu+RM2bZ+ywF11ER8geIIyMApaOHQ/UdMWqUt4ly9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oE0K5JBIQpvCTPj9A/TV71tqHysQS88MdLN5zSx3dYU=;
	b=utl81hbacJHGeK1tP5gZZ5hCtElIWqaGXTpDykzRpPX3L54YjviB3mK1vi+KkkgRil0o
	 wSg+ebmfwOiJ2cjH0kxmR75fO9dp84U0AiQYHG64Q0VDincEZtfkBqaNGnYAZX7H4rGMr
	 nxQhOEyqTY316eCy06pD0K/Nz7uMyHXCTSkrU9HBcOeQsvCvrYN6IGYqDNnCXqAdHQawX
	 blpDdEw7cOhu7FYJUWsEYwaNPjIXMzCLhS2UxeeB0rcWnBao4Mn1Zx/XRw/RmTn5j1osv
	 YqGImHZ6XCaF8GRBuE9OWMK08z7k0oHK2jMxasCjUvv0yhV0XrYu4MAN7Va4PeAq4xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9xzDqvS;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EFFF606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EFFF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9xzDqvS
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9215934a14cso87947656d6.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058023; x=1796662823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oE0K5JBIQpvCTPj9A/TV71tqHysQS88MdLN5zSx3dYU=;
        b=v9xzDqvSml9FVVegGmFO6k6cTD44Xz26hOV62/vPYWW3jG/yvF6r7jQhxbtQJ4ZlBw
         9/KclVKBZlkWMr3Qh7UWrVwjHNm/kLPvyzAnFEzZkG7EoXCs/ZjU1gONwPRPHtrPGhRa
         DDxw3ft/7YH6R5D5k0ND6nU5kiKm5tDC75rIkX+5Gj+PN2tlWznxHPRKtTpBnXNXHXFI
         5r7dBXYj7017T2Qg+mxqOCpFvqkQivflLAL+SjLSj5S7amxXKpv78eVDu8r/zww1BzXS
         ZxA/stwup7tGP/+JB3CFrnBcFmL742tCjFLJtjySg113IWpO3IAUEGsljyiQx/H5fb/u
         Ik9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058023; x=1796662823;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oE0K5JBIQpvCTPj9A/TV71tqHysQS88MdLN5zSx3dYU=;
        b=HkuCNqSx4uJGK7xffSirQnQvtviYz+z1YL3fqC2Y32IyKucAsOAIJUhf5rjMO5oolE
         9hIeg6f6cIQk2k2yj0xmqTE1PQGs4m+IXkki9YJMTmHPw6F1NqMNyn8Okd9DotuotCGr
         KI9rRd6weVDSMv2aiDJgo9n1X02oZmbHQJkQYBtKF82gYBZwsm3Wxo/RGRJQ+3b+PxlZ
         CxapaxAbIzwJJ7jyC5wAHrhqGj7/fLbcFQ5WNi5YTtPFtwnKIrGcj/yBuIQYpg2fdM+w
         9dvXfA1zvp8VeNZ2d5rLYgS0AWbz5C8lu6AcOA5FekmwBXjS9M9Eu2tv58xC6i9/IVVC
         hVPA==
X-Forwarded-Encrypted: i=1; AL+hErEKKGY5/6rpVfja1ioiP9xBTvMulR3C8YfWWjhTjQ5GV45leK2EYciOvm6FU7BbIPQ5ZgDw+qVADy2iiD4I5gbqTog=@vger.kernel.org
X-Gm-Message-State: APuU4Z91qTjzQVAEv9vSQ89fXCrmPxRyYvLd5jb1t4Wm/M080Z9Gd3Z8
	JJCRKnCAqPyQEnU1Qu5h6+0trGMhAgjKfPqt7EcY/PHHxHSyXM6WugL9iyUPfw==
X-Gm-Gg: AZFdTZdo9bJHHmFPHr1fLEQMq28qqxdlib4yuYCWrhaOdTU1gOPtdEB4rgDDjRhCHBt
	C1tlkj14Ka4npzfCYF7Zbdvnl9+XJ4IeBusZnV3iqPtLV0hETjX6UlEj11TTkiFIXTWAd7srScm
	IuYOh6Bv3HWc/PkI9M086TH7XDO+2vWhcEed9fUhDWTkDzDYO7Q5WN/PVeEbswpo+JO9Hp8daG5
	gCcsd0Zd1QM95pbUFwxaTsZmCHmUzobBX/IqQOohSkRf8E52aFwXNlOjg72bR7ea1ct8La2waD/
	8o9/3CpmS+SikwGLY/cqcX00tcU2Z0v734ktFuELPgovWjhqm2/8lCsaWnNQGUwwgLrQFbAwvs/
	jEu7OENcOc9ftKUOQu7fiGZ/NWm7Aa4ZjOmdTTVKBnBr7nS/MRr18B2T/rnJ5oD6CsxBCBF84Iv
	NSQHj9ZCIXcLgl+/9wKnU8ha5cz6fZ5gcTWdtK0I5AXhCy79oqFuL3Z8rU3TRXa+Nedp2QqYDWC
	x4zeMbPMBPCiWed179ROl3NAeK5YBjvec5ZG1KtVeZnQJpEsZ6vm4SaVNR8DbFCR2QITWgWzxqJ
	+O5zovASJDXNqogBg5DoYY9/Dc9AAEeoyMxwWAJUU7bSjWigj8tktBtxLrZeHsphXDBxUZ0Ekyi
	Q
X-Received: by 2002:ad4:4eaf:0:b0:921:1e23:3e9c with SMTP id 6a1803df08f44-92134a3730emr629046506d6.18.1796058021698;
        Mon, 30 Nov 2026 09:00:21 -0800 (PST)
Received: from brigit ([70.53.46.49])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm296708326d6.2.2026.11.30.09.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:00:20 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	linux-trace-kernel <linux-trace-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 00/10] rtla/timerlat: Add auto-analysis action and report spike timestamps
Date: Mon, 30 Nov 2026 12:00:01 -0500
Message-ID: <20261130170001.74941-1-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127153206.134322-1-tglozar@redhat.com>
References: 
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 16:31:56 +0100, Tomas Glozar wrote:
> This patchset adds a new action, "aa", that allows auto-analysis to be
> used right after a spike is detected.

I went through the whole series. The aa action and the per-CPU
timestamping look good to me. Pinning each "now ts" reader to its CPU and
releasing the reads together with the barrier keeps the per-CPU start
references aligned, which is what the cross-CPU spike timeline relies on.

One minor, non-blocking note on patch 1: --no-aa together with
--on-threshold aa (or --on-end aa) is accepted but then does nothing,
since timerlat_analyze() skips when no_aa is set. It might be worth
rejecting that combination with a parse-time check in the timerlat arg
parsers, in the same way osnoise already rejects any aa action it does
not support.

Reviewed-by: John Kacur <jkacur@redhat.com>
