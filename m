Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934899;
	b=aDDkJ8FbxuimqRoER6OR+UAvCo7V3zBvPOHzV1tEk5GbT0UmxHdQ/G4abjQ4rBVL2co9
	 GM/Ecl8j5+0nbi5k4G8uZrdE+SEp6e3QFc4H3UzODv+91Kp+yTvKskhXiV4SwX7Os991E
	 LhSddAWgAKYbFUoMvTFRfXVsWwRdx8aYYB12LvtpSHkX20r1g26SwAptwDkaYtm0cqkx2
	 sV/kqn8vq2i5WjJp+Vxk5Ek6AhxIn0wYMbQdZbvfMxPb9c6l0/PLIRgixYkw0/xybV0SN
	 gix+ktF0r2k9oaJsyclNkUnO9SqPn3MvRzR/2b/2avCtRcUatEGCYG8LQtGIoNyJP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
	b=oa4pn3mmuuOGaAJHIstp2DyV4DMfa7Po5npfPVaZKy+dYyyQoVcRJLg2CIEVOmcAvN4V
	 sa0ErhSdz1B5Gi8c8aekhDez13gpTBwklATMPVi25tNfPBTlu9/QRrhYRCcFos/05eUbX
	 76KuvdFeKmMC1KMAk7emPzpZWLAJgvTjENHDUf4qCI/uWCBx+ckiYF78qK2R4J1LrF+Wa
	 3iSCygyz7fCphW0LpcLo1hgxaIVvVzx88bobt9btgOUB3hr37TuCGwY3QjkNgCHocy0nn
	 RX7TRjvGQq0Kh83n4iM7AxK/RDIXuvnF4YE9GIALO/XGkxcU1g+wFSBuDtj3Jkimztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="W3yQJ/YY";
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD508606A688
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD508606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W3yQJ/YY
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86621a65739so629171a34.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797934898; x=1798539698; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
        b=W3yQJ/YYd/6Zn+QAnXeFgeot8Eak54vB7DkM9+jTDyR799tTTiT4vRMM2BRW8Yd5mz
         h+5Bm46dHLIXR5Sh9RpEIsX4/2UOWYkX1Fa7KnwT/bPuvTIUHTiC0Y+1FHWZds9jLh9N
         92I5b71Azc/Ep5j90lzYHdOtBGdRyZkXjJ18PEcIYZ/xbSwle5A/Wyi2Xlm3IzkdrJ0s
         40AEL6cPhjw4kZ4QtJUr0bUo1RwqKt4TNln58rsDoDTKJwcyQhTVLf6gixZx1iAEKxxG
         ybU1W4mA+wYJQt/lgGCZVb6fkJ0Q473syu2q9L3o1xflWFvPHNutQy84QQCbI13Wn7i9
         VLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934898; x=1798539698;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLm6Bzvg/fJr+26Wu4mngVqnFSrfTuvWYq42luL1lVQ=;
        b=haKEUmyVEoUSlA7n2zzVFRLAr2QlVHPKnbwm3ySDpibWbdEyosTgmwcwf95XUaJdx3
         +5neTG1it2MG9xW3PvQySni/G2xSOWhodHK+Qby/gVMlNrldBDGhgfBNctxtCaOszuPF
         M7zzoPq0BLm6R4HQSqBsMgTvz5GYIcl8BsWulWn8U5afVCv54q2mNzOX1fr55K7hvuxZ
         GFIiNGMhyKH5I0PFpoiVBXBUegokFs22TWdgVJdw7buFOFQRQUzt45olVctxrh9Iitok
         DO6c/wHrN/xfVhURvZDjGV9MPAiu16EuWYR3lopVzHWDsKi2YZngx4s7GTmNiunXJZkT
         k+QQ==
X-Forwarded-Encrypted: i=1; AL+hErHPFQuVlzM7tlHXMm/+nBFImYRXwwJMtfMAF2meRD9lvkJahLbTAvtYv2lDLpUclErB6eYFl5bYsfq++sYMuQ5eWmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF0KzhzeGLS1tck2McAQRxUSWCKW+JXUlZZc+gf1t8DGupSOef
	gYbllDUHk5z32M4aOkjACt4Yzq4ny6fUD5CR8g2ksA1euLa40Hyy+AYVQpvNcPB79l4JghGk+od
	FzqbmX7UgjQ6cl/6Xt5I46TA0q101vw==
X-Received: from iohk25-n2.prod.google.com ([2002:a05:6602:a619:20b0:9c7:75ad:5e7b])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4f25:b0:583:71b6:a238 with SMTP id 5614622812f47-5899d9b3396mr1219587b6e.63.1797934897386;
 Tue, 22 Dec 2026 02:21:37 -0800 (PST)
Date: Tue, 22 Dec 2026 10:21:36 +0000
In-Reply-To: <20261221100703.2134264-1-zhenwenliang@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221100703.2134264-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222102136.2480032-1-zhenwenliang@google.com>
Subject: Re: [PATCH] ftrace: Do not free the instance ops when fgraph ops
 allocation fails
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Type: text/plain; charset="UTF-8"

v2 posted: https://lore.kernel.org/r/20261222102103.2478717-1-zhenwenliang@google.com/
