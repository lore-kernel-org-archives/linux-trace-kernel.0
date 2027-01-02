Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798888310;
	b=x+EKADLQ4KS0eAlogRwC0Wn4F9lwgKz+CbumNskWCksJP6NwqdrB1sUaDyHeZ0Le5ftD
	 7AhTyFd+uC1BRvVkW5VCFuEPDJ9QZndDA2h5Si0ZvbQli8CU2oivB1m4IMyqMSxM5yMsD
	 ROz/FD+QxrnSTViRw8MDzRz9TH4JgvHnw2MHP4hSufKoIgXLzk/Yek0RWM4YW6B3eAEM5
	 Ygn+IPChzxInJZW/NNrRp6I+KYdQfxi9m5ztST1F9dtIk7J6+SiPCj3G7u+XjIyMmTQJD
	 5p60i9DcxFQoeABefa+cHmPJPCj75RP8xY0xR/fkxHdJwnzyi6hYGXbhBHYdfxAFX0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
	b=zDnZP+5joru0D6AHpnBGJIQFkDKyJMJLFL157Nwr/Bq6NQLlVlCt9CaeoA6YUXFO9eWh
	 QLgCxTsv2AY8p6TwOzuDl7HUAT60fJ7zfn3zF+kRRCBdxaMvPn7zv5tf5j2otC98cyE3F
	 sMdyUn+OQeNwBKFGM7oX1Po7VOxDEMkP+BEKq/4g+8kSvlzQBzcKj+IamkYmrShgOXncU
	 IRgHS/19ZZWtqoqsLm33QilyEhwJtUojD2E38PI9eRH6Dj7EvcYcQYbDzT4e1wTnrzpDx
	 YPFhbiNHUc/sCRcOwxCps5qh83G8xR5CMQZbDBfhEE3WlAJMDjiczpIalkkx116qqfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxCn84TK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9436606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9436606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxCn84TK
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7321702c4f9so5168643eaf.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:11:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798888309; cv=none;
        d=google.com; s=arc-20260327;
        b=OFndV2i0ElqsA/BqjYhSTZ/Ke/sdGY6Wz3reCbnnlXnylBx6Ez4ZgfHqbXdqt7YIZd
         GvdAfKUSpt+WGx/x3pom/PHXCj4+4IKurh95uaKLvhCNVij1imFMa23CNNtLBX9NdcXq
         x6jbK+F9nqQwIjopRx4E3LYKgxund3ul5WmTYRi3YiJbwVvcuTYhBz92qrnChKuT1vdI
         Ut/Mcxr76RSvM3rmXpQ53mMU0hs7ObkqXQSw8FZavbh4YaIRdq5T/kjlaOZ3n752cWLX
         75WJUybtfpyvQS0BNoJDfFq255v0/4dItu4YSaPVRJGgXrpavgI64kYb/tDJzyQPinmj
         f64Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        fh=bzS4lM/aJPXUVVzM7ZXP2ar0QUo2xn/bvWtI5toWN9Y=;
        b=PE8sxx++B+Nx43He+1y7KGxOBCHdHnsodhp/LY5Db30osnFgZxmBfA9J6Oqtvd/u43
         GQjW6qrFSHGbzJGqxIJOaRvtAJ1vnE9GPc6C1+wSjOV8ABO+IP0mFpStY0R8+ai/2GmH
         etwoflFgmi7BGi+u6jlT+b/s1Oic5tLGAl4AFdAyR8A0r08KhN8Ewirzx2f/8N3dlNEG
         H3o0lKwtXAIpUCmQHffdsmoM/szM3fL6mk7ndFLIW+d7URy42doGyqHDCx/mTUAjTm2a
         tvuAnTg8tGsSIz+nT92pvbmP4G9C6D5+jup1lTf8sNddW8qt4STzNJzLmDVvqbF+2uwZ
         RsOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888309; x=1799493109; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        b=DxCn84TKmTRHLDEyv0dOUOTwp50o3mht4JpDg2ruXK9GqmlsNeDETG3RkcYBDByHjw
         HEljTqs4jc4hxat92QRAmzNClP9nnMKefn8pnOsJadatLGyQTw2v2U21D4zBz31mWxx6
         Lk1Sny7Eh06jspJFrXB/ceVQNk+RZA4F9FxxmQbBq5c+7T61FKqECSZL+ykO08jJMDMj
         bEU6GstF9IcCQD9hvSxuiGLSLT4S0lR8/JuJvJQ8rh1cBGGZhXi38LnR7C4V/aEp5iFR
         8nqf0ex52cYDSIACe+vNFvrksQEAQ7nLsUJZm8btA9Oc10SOiTE8W5ceOUqebCTR+qdH
         mSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888309; x=1799493109;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XeLoSr7u4V8F6UGwySIt8rHZENh1jza8KiK43ulmYxk=;
        b=f2gizB7WbcgnLSe7xaMPPhMxJO96eSTyDj+a/Acz9ZufjwWV7KDTf0J+2eEYWNfkQ5
         T0rTpdYhncPzXMzG5HciX08xH76AOqh28zK6Krwh0I4Qqr+4S+v9f2k7e1gGhc7pAOM3
         z97mhZafgYsgnhuuJ/RDkiw05BkQBm4fqOgWN1TvXi3NKQjJ8lzCf+xV7EbVomkQK6UJ
         dyVcg9MTkWYQNowwlMmiVRbojyFEt+k0ANE/2Uxs7MaVytRJI11WhZxDKWFL4c57o0Bt
         3CQS7iTnfwa2+FeRMIyViBktfIPUTPzkLgF7e2banmfoLX1j7jZlBv1ff5lrcKoBlVSE
         1QmQ==
X-Gm-Message-State: AB4q+uE/gM9sUx+K5P55gPYPDaLmdVRYrL/0uRSxKlxC2Dvi5iPbbHIY
	AuCZVG8tTBNnEwD+oBbomLQC3u04Hg1tch069rYDX1JHwfrlg0mRkMEnGlCzvqkK+01hTN9trrZ
	flTIOUpwarHRq075bi2XyFW+0cfJbKn7pJrnB
X-Gm-Gg: AZFdTZemcDWzHe8Bjj6MtinnvLMJTiXzL6/qI/SjBrTAHrMMtcUDkbiDQGUBJaxjwVI
	DySIK13tPSGSYyrdaItvw8s7Bdx4YLsua8wSW7j+iebYSKmqX7/I98xfuc3GilahV/8ecw2lHsV
	DE0isyzYH2G9VCeVpFMrMm9uJzVxt/cYPuD1NFItVl/Owy4V6lcSDmdDhOLYu6En4vK55+v+oUB
	jxM14jaBAV03JO3AO7NrQHCLUQw/5Me1Q7gtkCxUjjLJFP2E/ZLknEtdJugGVMw5D1KY3befoVw
	dyijPmKY5gCmawe8FG4Z+CtZ83ImJBfNt7jST84LXxQqCdeu9lxHIvXqUT9waSPhv8Ykj+erQrL
	7FYTS4BLP9DTjwTYfZWaSfcGkFwQqBzAPYU6kmcB4GqZrYWbeI9wwwEb0b8PVe+LhzZ4+/N7a2l
	x4qZC3CkadGj8o
X-Received: by 2002:a05:6820:1c86:b0:766:ab2c:2f8 with SMTP id
 006d021491bc7-766ab2c0593mr2074630eaf.2.1798888308703; Sat, 02 Jan 2027
 03:11:48 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102104605.68741-1-devnexen@gmail.com> <sashiko-outbox-295330@kernel.org>
In-Reply-To: <sashiko-outbox-295330@kernel.org>
From: David CARLIER <devnexen@gmail.com>
Date: Sat, 2 Jan 2027 11:11:37 +0000
X-Gm-Features: Aa3M54o8lpdbonVavBPDob3mpbu6Z2ojvDu3liTHLZtFpDXhFMkZxJHce2uRV2U
Message-ID: <CA+XhMqy95wTDG1jqMEE+_c3+0+HqwSP2+iqWUKWo5GQ7bWPC6Q@mail.gmail.com>
Subject: Re: [PATCH] tracing: Take a snapshot reference per function in func:snapshot
To: sashiko-reviews@lists.linux.dev
Cc: linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Does this leak tr->snapshot references if ftrace_count_snapshot_init()
> fails partway through registering a multi-function counted probe?

Yes, but that error path is already broken for all counted probes. Sasha's
patch, reviewed by Masami, fixes it and drops these references too. This
one should go on top of it:

https://lore.kernel.org/all/20261229022653.1252141-3-sashal@kernel.org/

> Can tr->snapshot overflow UINT_MAX here?

No, the count is at most twice the number of traceable functions.

Tested in a VM with KASAN and lockdep: the WARN_ON() and the stuck -EBUSY
are both gone, for snapshot and snapshot:5.
