Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986611;
	b=hf0ZDsbafH81UzqKIZDngx2AHLBhd1F99nPYKxCChQcjWt74MS94O1SNrQoMH8Yiap1t
	 i6opv9gU6tOM0GqLpq+UY2ocI9xARi7uBB4BwCPnKaWEtMyWPH78pO/XX3xOSFLzdC9F3
	 EcmO+XiuG8nhLlRui2aQl3ewhW+/1igLyW6qSQ1eBqL3UC8NdV3qsybGl7pwIAhdRs+se
	 9NH+e1Hl2Ae7zSAlkGQ2pwpOMjgHLKkPTsqAJy1upLlnv8sLy+zFlVBGB9thOyd/RIvrU
	 a468UHx4AW4DLEUnR35lwKCePyi2LJfv0asxnT2tLQMl1gdIebiG9z5c9WbYlg11ANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
	b=2HoR67UPkwE45AZdakg9m053qgtsif9Y/j3dgjOavIKuYXejulupO8/92cWoKsyh6UF3
	 TmZu7b2z8upKDG9e5pgctR2Sls/51nai7b7zRAYdLYZMCihu5Yvmypugzfna8jK99EJK/
	 g5MTDUce/53EOOwU5oJnbBR8DVnhTALuNUui3I8iN/Yo21/bAhNdxyIqxNhn+gy9Fc/6Z
	 kBNFGoPiqWAtEKViTrGRp8Ds2/7VijKwmNOFka7zDl6vNdioCkWBJlE1eVUGjeBpGgr9c
	 JGzfmHe1GrpeMqNMwGV+EFZUCB3B2BdafSRDmpqC2+Nx7oaVHYhiJF2pUDovcYtUt3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcv0W7RD;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69021606A31A
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69021606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcv0W7RD
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b90927d41fso1363547b3.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986610; x=1798591410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=zcv0W7RDXpyQSsngZdqq3B0BZv4ANJSCuSJEtdT4588H5511xNMZVB5Hs0vILfvaC4
         HYhMsCisAkQgTj2ehdfoZpGmi8nKtcRH5eUHLg3YWhKRgSli1cDEjxqHpjmqcapbDDBz
         Oq2ce6AXDclWq+c8YJujcmSeirnI1tN9chZKrRg4lhFhLcsLIXH6Abic/Klt65XOiUTF
         abq3xF0eDA/hMYlW6MR8ZCgEPQzfKnXbfItpWpttccBaUmmYC8C+QTFLueLOBQLBkoY1
         MpBYHBVZIDoKezi56WToL9t8yUEKYAGWwhVZlaubGKT4UqPkota+bo5G3nhHBFHtOTNh
         kV2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986610; x=1798591410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pNg89XmxpsOp5xzhMyCkZmG460WPA+InyGg4qGgJSsI=;
        b=S67K+bK4jMKB3586if0lvkScwG19878tmBEyFFSSrQFzn+hryLwlXiBIDQ4ftv58U7
         RsGosjffyOH894m4rt2f6qOVJRso/EKyvp3obw/8/EIeWDpYCLk1gKcPjd5JEwLMZvKY
         jPJ33yo1L6zUQECtV1ye7Vsy+gykN7XOZ+jy6HGbaIHuDgzjPBGx02WUe8Ub45MUxjWD
         MctxKsx7ZRMwcK8MRHXbPZAVAJPwBMqhXvMrhOyomfKR9XrznFv5NRdYjmsZsw9P3+cC
         gmQfcb0KLLPdI8Wk1f1LYls2TDacgkx6K3K9qU3jOgm8huuWnvZ7N7dq5DxGgW3Jzl0f
         6AmA==
X-Forwarded-Encrypted: i=1; AL+hErF/EdFBPH45eYgDefxyjyismcMLjU41DctwCukbn6NtXs3a7ruWwejIELHPv5XRR4kwO3/nrq8QehGkLImYsoXZFE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbr+kRU7a3CbWGaX4RIY8HY4zBbBFwDXHoqbsFlQTVI6VW/5TR
	WnO+BkVYWUY/YkEb3uA4QMtNY9GTjGXU9rN/2DITD2cQpQlrzMQrmtU=
X-Gm-Gg: AZFdTZf4NQbAkhT4b3n1Mw5U7YEr7bWaL07rwCMpahCOhyF8ya7L+48TUdIMDkwX+Fj
	3DvtZMERAXH6ThaO3L3atYMq8eVk2X3NyOUFY1KWt8lsusQPMweVSRX/+Arm2Mon8QDhb8Rzv/W
	MkxjcZYncDYrZDSwd3mY5MWwjl2N3c9CnuzKDXhEQRrjQxU3WP8vUD4AGZ2jz9c7P+pl4BIMPfH
	cCCp4mi81rvb5vGUS5Xlssy5wKpPc5pYd2+PYZEECljEeMcdQbjojjFYB96ae5b6PPbqyxsEZay
	P6he9tOy8cFcBPygM6nEyHuvkafnjGZANDIb4nWgjcrGdfCr3/unUkXaC22ryzCSHFnPjefaJlo
	9Rh99kJWWfvsruUgd2PPfCuyD52ZftV/ROSIVeri0RKUrlvNSNLHvxXWN63xOhgmE3X56eCfRe6
	IUVi7lksiXxN24dRY+FtxyNGUdAO/Lc1MzPvH9GOnAb5ODk5WLU+E5b+0z+UrxMVAHnBOSOLMeh
	QSunmY+I0Ncul2xC1gDxj7yqQNhvWp/JzNDqZHgsvrE1RrvtPXTdD+hkFAw//STuibsjS5NnHVI
	HF0/S48OOcSvUF0xASzz1CbXfmE//QmdeYYx/ZaA4ZTrCeP6wwnihdEL4WDFEA0xswjRgiIVy2c
	qzw5yiu2AgoZtwIl3JvMXC1otCWEj7UwEvlDA0Ho=
X-Received: by 2002:a05:690c:ec5:b0:8b4:dba5:f100 with SMTP id 00721157ae682-8b9192c0506mr12083217b3.10.1797986610440;
        Tue, 22 Dec 2026 16:43:30 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b900c2d880sm34816887b3.11.2026.12.22.16.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:43:29 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	kunwu.chan@gmail.com
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
Date: Tue, 22 Dec 2026 16:43:27 -0800
Message-ID: <20261223004327.99638-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220214424.111042-1-sj@kernel.org>
References: <20261220193709.65224-1-ravis.opensrc@gmail.com> <20261220214424.111042-1-sj@kernel.org>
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

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

>> -    # perf record -e damon:damon_aggregated &
>> -    # sleep 5
>> -    # kill -9 $(pidof perf)
>> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>
> Looks like the above changes are not really needed?

Agreed, will drop these.

[...]

>> +``ctx_idx`` is the index of the DAMON context (currently
>> +always 0), ``scheme_idx`` is the index of the scheme in the
>> +context, and
>
> ctx_idx and scheme_idx are explained on damos_before_apply tracepoint
> documentation.  I think we can simply say those are same to those of
> damos_before_apply.

Will do.

[...]

>> ``goal_idx`` is the index of the goal in the
>> +scheme, matching the ``goals/<G>`` sysfs directory the goal
>> +was configured through. ``current_value`` is the goal's
>> +current value as used for the score, after complement
>> +handling, in the units of the goal's metric: basis points
>> +for the ``*_bp`` metrics, microseconds for
>> +``some_mem_psi_us``, and the user-supplied unit for
>> +``user_input``. Comparing ``current_value`` with the
>> +goal's configured ``target_value`` over time shows how
>> +close the goal is to its target and whether a runtime
>> +change to the goal has settled, which the effective quota
>> +alone does not show. In particular, the live current value
>> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
>> +is not read back through sysfs; ``goals/<G>/current_value``
>> +only stages ``user_input`` values.
>
> It feels like too much details, and sentences are bit long.  What about
> something like below?
>
>     ``ctx_idx`` and `scheme_idx`` are same to those for the
>     ``damos_before_apply``.  ``goal_idx`` is the index of the goal.
>     ``current_value`` is the goal's current metric value.
>
> Remaining parts look good to me.

Will do.

Thanks, SJ. I'll leave the existing examples unchanged and
shorten the field descriptions as suggested.

Best,
Ravi
