Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322541;
	b=mD+Yj0dOHClvvR5t2/BN4hCylicJp4jx1CmqNiMnMPpboUN0pf7gzOE3gZx4C2eEvZdR
	 RiPtzSQVBIYg8AfM4h8DOaev7+3N1UJCtUYUl/bu7CBFuNOnEp1qU1jk7zvcQPbUhvBe8
	 aimwin8zfgWai3iCsue0FlBYN4O7ZaIylb+Om2W3RdxQtOBIH9F2w4w1JQGasmaOOfs0z
	 hN4uMMIRKCEcMasbMh8U/2AL56Tj45AjaATU43XY5nFvgmk1rK+dJsdm23ZeyCh1iEzPe
	 Dr55C54ElYupgOfUl2zKEXaeHjGeUxtHYYCEVZBjDoJgLeBexexIeIBSYiVE2U8yVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322541;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
	b=1LVAtr8aPakymO8zTX9eaoO1bLg1VvNyRIIjL+TtcWEC23KjGQsflrtsGjiiwK30LXZx
	 b+rRPo67Y0S8jXLGBmrHYxrEK7fNMjRcwqFDqL+T+qg92InIUXldm9fu+Hk907Go1LKMl
	 hXv+oI0bG4a2WjWShLpmb8jrn2EwS74vOnIpnTolo8JpXn1owVmH9MI3izYTXqFpDnIWC
	 dUb87HZ6Pac3S5WdiAsOJXlSBScCQc0rYckViv45fx9QDHWYjf4JBEnjVwY54iSAtbIbn
	 JExvfRSuurNc9i1K9E7Bt7nAetsVTHBzyO93Mb+oFfunnRxwuvwq7fXEgHn7R/sNnQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2mF+HMD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD54606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=M2mF+HMD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322539;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
	b=M2mF+HMDDbZL/D3vASRGRBS6Tuu2mtlVAQJ+Jfjl41N9GqAZdfWSYpMTu1KEn7aR2flCY7
	52MlAMaQ1zmYB++jkPcmSvncPMGPWHSCYffxZiuMtSo1fSwZHyRYPwP0sDIIBmChtuaQgs
	BeA8iD64WsChupnCygQXJaCVohOIuwY=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-413-MXaeAdbbPKWpSu0jR0J2Cg-1; Tue, 15 Dec 2026 08:15:37 +0000
X-MC-Unique: MXaeAdbbPKWpSu0jR0J2Cg-1
X-Mimecast-MFC-AGG-ID: MXaeAdbbPKWpSu0jR0J2Cg_1797322536
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so407155f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:15:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322536; x=1797927336;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cq6L6nSTF+7OWC75RG2cE0kplAzCXvkQeKLf52JNm8U=;
        b=WuUqH/aFY0z2KycHqIYcD4XCamMMtITTMtfTi+WUB2bVM+uqVwtYnzmEL32X0B9zKW
         xfaFlBjj1OfLp2vC+oRu3EbuCXeGuqfSzQZBrYHwQ0NtA/THgPpuFde2PVlmu/U7uzMa
         wDkRM+hp/ceQneAz/nMOBqceZsIv0MKwlhS1oNSe2S+d60YcrISewgY/5UPh74jQq9uN
         iRaxUu4U2MPxANssD++UtDCCKCVT2hvVyGsySri99rBDuapjYzqRwatzhWi5kGFIZpGL
         J6NfYHabWVAWlstr28sTJMfhgsjJ2j9X3jREqYyP6O6t+1KetC0cZPMkw3nXbf4ZNn1i
         UYLw==
X-Gm-Message-State: AB4q+uGoeNYCKn4gxdCSBbtuuy1f5sXj0qE7CSQbuEissW3b5voCO9cM
	NPaspwDT5lC1nyHkRYudPaOtUUZxkmGjaRNuRgSIqnqXpeE1Vgqhjafh9eI+JDZQMM5znZkHWnu
	wu+DnoOAt5NHv+YL3d6zbYZBQJyzV33zXtRHkUrLAXKuoq9OG2oScPa/Jhkfu4szNf3tl01DlOg
	==
X-Gm-Gg: AZFdTZdGwcnqoNjTvFsieFWR3v9ceKfOyDVIVP/jSOyqnDyB4Ih9PnKmdqYY1fQR7G6
	qfzTiPi96a4MnWAB0HQjNBvVYhiyuDRrjepMl7Es5dFOH9KsTdBy5KA1gyuVTzEQ73pHrMq4R/4
	DtYcPA+BNNsNzSdiE8oiCBam1TF3pXeVc3/gpqGvw3Te7uslmgbDml8GdDZERJxygSPOkgS+udF
	/fVSPn6+ith1nZSWqpWpk5wJWovpMRl1eK0dy+TSedyKWpWnX9nhjLIpyPYnRtWnqxh/RRlk2hi
	Kp4CdxeP91IeXX3I8IxxLSVQZBBRKUZbdjmz2/kMNiSOFHSS4mFrmAYOg17xAak1Q6oYYL+czc0
	sIB0nk2dQf3XxT0fVLBSERCmZlJYtbacXy+Vu2UMc/Ni95lulnT4a77CZ6q/HsCPNPsmQ2kv6zO
	Bj
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr17026944f8f.51.1797322536017;
        Tue, 15 Dec 2026 00:15:36 -0800 (PST)
X-Received: by 2002:a05:6000:40c8:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4e55a7d9845mr17026897f8f.51.1797322535603;
        Tue, 15 Dec 2026 00:15:35 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm2005226f8f.2.2026.12.15.00.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:15:35 -0800 (PST)
Message-ID: <f7415563f887bc57524b35f6ed1cbe34a0e5267d.camel@redhat.com>
Subject: Re: [PATCH 2/6] rv: Update monitors through a quiesce helper
From: Gabriele Monaco <gmonaco@redhat.com>
To: "liwei (GF)" <liwei391@huawei.com>, Wei Li <liwei1412@hotmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>, Masami Hiramatsu <mhiramat@kernel.org>, Mathieu
 Desnoyers	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Tue, 15 Dec 2026 09:15:33 +0100
In-Reply-To: <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
References: <CY8PR19MB70098BF493A3B67418C7B9ABB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <CY8PR19MB7009AD3DA7BC39C8D5419B1EB7682@CY8PR19MB7009.namprd19.prod.outlook.com>
	 <adf958e52bab320a5568ae5786435979d9a904a1.camel@redhat.com>
	 <9d766e1a-7800-47a9-ba6d-254d6edfb243@huawei.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CrWYzZI7yYBCgtsM6FCBbHUIZTIe_Bx-et3fAhQQHes_1797322536
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Wei,

On Wed, 2026-12-09 at 15:50 +0800, liwei (GF) wrote:
> Hi Gabriele,
>=20
> It's not so much about avoiding exporting the enable/disable functions. T=
he
> idea was
> to abstract this as a monitor update method, which in principle isn't lim=
ited
> to the
> reactor updating =E2=80=94 I think that's a more generic and elegant desi=
gn in the
> kernel. I'd
> greatly appreciate hearing your thoughts on this approach.
>=20

I see, I'm not quite sure we need a generic monitor update method though.
This pattern is used for APIs that have various external users (e.g. tracin=
g,
kthreads).
RV core does not, monitors are the users and aren't really supposed to upda=
te
themselves.

Using void * adds generality but loses type checking, I don't think it's wo=
rth
it here, at least not for generality's sake alone.

Or do you have other users of this update pattern in mind?

Thanks,
Gabriele
