Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278351;
	b=B1gu3ZTczz6L0dOTkUh/HVT8j1ta+R+1xKxYw69y7kGD5t71ybVPsEM1g6v/rXUgxMzX
	 NEFsvZ0EYxNWCCNLvKjGKA3id/J6GHA7Y4bNSAsd0zzrlKsN3JOVsc0L4AekUQpmwH/J7
	 YmuoOpvo3OQzjETx8b25xkh5bkWpc8czZ54bolvZmNuAZBFVqDPz1ccGPyoWLLsmLuSsi
	 KrfZeiwfLdPDF/I7CjDZqBLvSF9Q63XkEWQpPjBNmoYq9AZNhpj6loxLEjgG4RgI7/cH3
	 6EVLGQe4G4WDtZBoPwtNMN/Z2HzyXaKzoPw4qIrkbjxkri0WjdVqCi3P0pvzvZYsgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
	b=kCaG4jC+2YNBwzWBJ+l4DneUn9FkxYg+5kMsv0s8VtZ1BaGKLpZykwhlYSN8bPV60pTA
	 tVdevNv3x241k8h9PkricJ9QKGpPEyBoYWMDwul4qdNbHu5I8Bd3x1zIBZemhciu4SKZm
	 ss42/1Boo24sCezkup3xrnE62ObHap/138/NeWj0LF3Tk785/hROPPo9ekQRz9T70tw67
	 8xcignjmrCkouNjiEXpsILbdokOtRF4qBONQqzc4/NXhXtHUiX9xrR7fWeyS08KXiL+8x
	 CI/1WJ+AeQx8tEZrUZWua3skqjtrneTgWCOmALgf+uJzXVzpx7wkmgEWKDpAATfubCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADDA606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923d573f6cbso27290186d6.3
        for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278350; x=1797883150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=Z2YPeKJYQGNPaGBeErfM1j+oUI6MAS4P932NqK7xGUlJm/iwFn89bfdWAvbJkV0PE6
         DRGoSVq0qiVlULRDZXFLKId3+ZpPQFREl3yl0WjDEQuD6N0hfSOy6hseTxTl40e3rtS4
         /BTda/VdMy8GkIKwav8LhqJlGqmzL+8ICQovRTjyiT6RtlA9o5/90wmzFCNtFj34pEnm
         iJtuzXlNBQhgZmDrYcB63v1BQbZxpfZ0n+uVt6ieOUcqG9lfWqX27i8cn9eTao3sUUXP
         /Ism5ZmE6nHi5kEvcb8R2ciXbUskYofRrwSHzivTd1SxKMwxSGBBMaF2XdvI2hAwyDg2
         t8CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278350; x=1797883150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=Brt/rtLdtPUVtbt37XdONOWhtIKIJ324VfOAxagfmoiFfmw8iiuJr/G2Huml6hyWb1
         ShzhyxMdazYuUnfv/SyKMx04tbjYUPZ+iczvDRJfdSO7E7wu73W7Kww67PeMtxSu6DzH
         k6LfYCGdNC59+YQVk14c92SDa9PrCT8Mi1J1Iio5yctAe9VsmdjU+XLx1Vv/uWkP5r/F
         O1czfNaUDn+IhM4VPLJXJo2RE/UW+08vgGkEtKhESXN6s9OimVa5SZmLAzv4AG4VjC3t
         Bhu8ApSl/MEWOQktKUOPT8nHNviGuqN5hiUoe/i5dXzVlIxQO0K1VUDNk/gkAWEjyFqZ
         BLHQ==
X-Forwarded-Encrypted: i=1; AL+hErEK9nlZO8Uyj61DJzi+v2fOso9xMDOkOgj5BRpmi7AoFV6S+DoCodO+3qxsZjlDvgOjPdvczgyhdpu3U12xlKvKt+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOTNTEoyh/nKP72Kd2qRXsj6S3Gnu/Avz08W0yD8CpMzPM5e7a
	dkIFnuYpcEfORyOVFvigRfX7QNxRNdriMJFCczH8zj5VBWwKZPCGFCMW
X-Gm-Gg: AZFdTZew3Wh1TZqMG0SuJf/MrM2QrHZU591KXoLjdQhgKcpsqjOJ8uLuePWiuNfsdGJ
	eUms23ZTgIHzU425LPVbcpKxxfTTSc0G9iJFgfsOS7/DWS5UugZXnEofWjemLVIiUETpOxyIn4R
	sFGHJZpx2vq5kHjCOCNAapzaIx4COV3RU9wh1T3OxXTbwzuv0o1O/k2Wo93S5GS0zc+Z69GMdWl
	cNa1x/vxKN+oJi/ItlNVogn3Fmrk1mZ3M7tTaWDon+4NYCcaEi4p54xAFn12gBfiLCdmL3tA+Db
	tzDAIsjNeuYB38g8gwCIVjY0ZcslSacG6Ju1TM3rTC3th6rNFVyrjonHGmVLbGQvZxMhJ0D6JWX
	E690beFRHD1F18stlA5gz6UncFfR6gLNfP8UxniosJJQVvP8fnavZ1YPe8OMvk1o7lUHJEwMu/T
	G6ekNxhyAWdwIofahuwgAmrWMdSg7FhgYt9kI1fvGig9ITT3vVHKoxwJ38Ouyq1Zdfe81pImZ+r
	KnZAZfT83eO8AAKz6GGm3u51zU4V68jyMfGGEYJ1L5gnOsME6QBueYlSq5FlDatLlYC3lV4coL+
	iaCuUw2GQOtSjEFtPyAijibNeJ/ZG4UVIKE=
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr135729396d6.26.1797278349545;
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-9240795af58sm42991366d6.2.2026.12.14.11.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>, "Tom Zanussi" <zanussi@kernel.org>
Subject: Re: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 14:56:50 -0500
Message-ID: <20261214195650.0b088a095af8734c@gmail.com>
In-Reply-To: <20261214144818.0b75886c@gandalf.local.home>
References: <20261214154811.0b25605f2f163195@gmail.com>
 <20261214144818.0b75886c@gandalf.local.home>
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

On Mon, 14 Dec 2026 14:48:18 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> I don't know of anyone that uses named triggers and I'm wondering if we
> should just deprecate it instead of fixing it.
>
> It's one thing if someone sends a bug report/fix that discovered it via
> using the code, it's completely different when it's discovered by the new
> AI onslaught because it's something that can be fixed. I rather just remove
> it than fix it.
>
> The commit this fixes is 10 years old and nobody complained before.

Yes, good point. I found this through AI-assisted review, not by using
named triggers myself. I'm happy to drop this patch, or to send one
deprecating named triggers if you'd prefer that route.

Peter
