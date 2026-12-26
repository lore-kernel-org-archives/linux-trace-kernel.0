Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260416;
	b=t7woFrEFF5UbeAvdFLJObg7Gn7nDFTvaHdSrcHcV3Et0CDuPU0OsYvREeQAJQaWjHO80
	 wsE5NUqnJdjuQXIe4rXma+GuWcnV2mrGf1nnD3bhxArshDlKX+EvZJCO/c8s4ryspkii7
	 ZKH515lYP1v6X7rU3+MPfLG3uG3g/AnaEjxm+8XxbkqK+x3TggnzYuJdVIeYqK8ypQJwt
	 wJs/j1Z3yB7cosATOV7exDidS8qFluGVAmPYNbIGIx3mu+JiCTllF63GLekZwmln7WR8C
	 qXDK7qkOWqQGvk083tebTzqKAK3nScaCVTPR6azWaqsXjt9j0iW2B8nMAUVlZNSkasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
	b=XLCuoxG2xRKxej98eFyBMQsUYU08tBoMi1X8W+it6hrHgATTFsDjnTfbjkpjvulfrqPP
	 1FQ27w0yI7ZDAPT5BkVcufzU4abaIhcFAtdF/PLKHIzno/08es2sye720O7FxylcFlwMb
	 td91uoYBhw0WkYNgs0Yh9kSukaaH+gTh6hiZQty3Kqcn+4lBmpFek45kqPrvBISlGshxL
	 1QUPQi8Bsq9m5oRhUQCzOneiSw3LcGkWQlfgttvY5rJFpFqb/dOZb1o56gvJ4c5PUk1Ea
	 sBHDVFQX3/qUgnnP8X4gHy4jfD6XwQ89R42WtX/R64Ut3eZ7ZomT/CeatfNN5eGAG+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDFC606A321
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDFC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjlIc5of
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so5149302eec.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260415; x=1798865215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=sjlIc5ofCYuobd7kYy4TAm0yhWBM8hVuIeZN8edOZDY5HNKa/2xkzPc9fBICkHCfBh
         cNkQbE9G4W1hf+Ym4i9+2t49XwAOlvsg6fu2zy7cAep6u77X3LlFb4weZv5Zuzud/DXb
         QQ7ebEfMmqTcGzvLkaN51OWOtXxaFBCslqdwfKfgTrOWgavWHM0TqRQHzd13ceAmIBQw
         RQj6LO57Mei11TkHjqUX9qKrvmrmgGEDQU1/y6VPE+t57YpmteVo+E5b0btb/x275h2W
         uqMN/ewlEyiVq5YE4WQzSK9nJApfQ81GQUJ5miQa3mhJkvXzhWAs285nWLz3uknG8nWp
         6hPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260415; x=1798865215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/EhnF7XRtYZAKx7LW3sV/ow8PcxVjamSh//EpOU4Uto=;
        b=xseWdMtcmyLKWwXW+ZzzYGjP8/FWFmLvdHcsGHvvYNVU1Ka48gJwgQ8i9vGtCT8zCy
         xMsWi5YOWsxgEsYX2A6N6eLUog1P1R8jSfVPYk9OWQ7EAWMJw3tdCrinz36j2PCdVDXJ
         c9jpPko2Uwo/4z5NibhnIKr1NtMQIYKuQIzAhRZH9Kmw57AbAa1ghXrAg4jNjpKWztve
         xPPu82/xnINF/dJ6ZMUohiq/4GWQtdXPr1BlkKrFhQ74If4VUMRaAoFjkiR3ErAPCJV2
         R/p3SoVq6B5D6IEnVWRLhKKxVUTuizIcabfFBuC/FoTRlSS5MP1RyQhG3AYfAAScc6/l
         F0dg==
X-Gm-Message-State: AB4q+uGap3wZQkf5wfCVqE6TNFOWSyDKsJcNVTzaG6PXxTFRam5IG5kT
	7fy/aqFy7JcvgiplD5WtSK4JvTVhLteOoMvDwkkvGVAfyq5uQSzne6bL
X-Gm-Gg: AZFdTZdEILaXHaeA+nZLhPGFKQNf5FjxM27CihCx1YJJIgDa0mqDR4skbvWwAb6WQf1
	gojOgArEGCoj62/QsRvbpAK1oWqCEJCLTC6lv5H+XqBeKyuL/l4xkNWWmB7+MVgzBpOylPSUKsz
	xveu0iADCwl+TMrGg6hhXvhTLeIetSou+QEfysCoQvqRP8u/HLNANaeWmHeZ6wC6W0u0jR++M18
	7xvf+LRKgKgsWqcfQYzm29ehKKdHzgNgpigPvyET0ZmOkIjPqveYhqN1qCwNkpfMfWJVfLz/GCu
	kYwkpHikptLvLzKOze8aNw7JAoM1If6PCNysPvqOxst7jTBu8CZ4dfpTyNoBx4dNOjxavXJgYM0
	ZinA7mBeXLL9NNLMeMBbSLSvx+P/WlK8CytdQJTSLTNUYYY/+cFU3V3EUI5+/rK45mzztqIClv+
	EsGUwoByyHzqzrgk/XOJhmVDhpFASYC9FUnHQA2/7uFFNYQZgkrnvCNgsltyaTApEFpeziO36W6
	BSJtQMY4O1RmqYYoXKEZEH+wWK9iKQdQ3J3MmNXOfI4ddfxB0ozoNv7KJ0CGiY077uzpf6g8HyB
	FPkGFz9idOyWS2rZzyKPVWByXQeNLvg7Psx/3W09Yq/HBbGjlGbYD3RiLcSkAUwMvXXT+PyPYvU
	t026LBScYZgwC
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr12580604eec.12.1798260415298;
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm6992277eec.21.2026.12.25.20.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:46:55 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Sat, 26 Dec 2026 04:46:51 +0000
Message-ID: <20261226044651.75920-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224122017.968448-1-xqjun0315@gmail.com>
References: <20261224122017.968448-1-xqjun0315@gmail.com>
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

I checked the original commit. It introduced both the call to
copy_xbc_key_value_list(NULL, 0) and the pointer arithmetic used to
calculate the length.

Could you please add the following tag if you apply the patch?

Fixes: c1a3c36017d4 ("proc: bootconfig: Add /proc/bootconfig to show boot config list")

Thanks,
Qijun
