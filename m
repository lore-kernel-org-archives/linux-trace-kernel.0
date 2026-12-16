Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424274;
	b=u0wyrKVbE+OtxLXQ6jWUAH3st5p4Ye4iWn21zsatXNLq86ltgef3bTADSU9BPVQc82An
	 nzIVEvQlXLFKHbogtKNHjB8Uk8RMqrX9ehXTpcKGib5c7UuTHL+8JD9vy1Ql2VcQv0rwK
	 4R7acFBENOQ0yswyzGjzmHUkRpkwAXG67FfM7GML2WPvMuV8dIni8l6V2VJ5bO7xnDBP7
	 m1mUfwh0+6+qWUm2T8YW1+qDAwf5D7bgyrjKujV3sQQzM85+M4r/YHxUuqhhvJpYOcwp7
	 iHY06qSthsnrsFF6exzDfMAd5ujMxUcTqmEBMUVe2mr9hPHVkRz46+Xnj3HVyuUxDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
	b=KNJmraTVP5px0WrzWWvNZq7j5yC+DjRq15LOWO+d5VaDeI5yi7ELSuHwx++4gcFca3Jd
	 7SEck1BWzg6iItlhnxesmJvKB3stqOnmxrzwqh4jAE4s/yUU7fve1ch4yFWtmAf32t/ix
	 dZAi6xtoZOiHYlKnakbyEYxNJPxYOuK8GQBoLYzQbBXhDrvVCALO+M6LgFsG0ehqC2Lk/
	 XHjwUQF67uF1rZISeRbyPXm3HJwhMItpqXog1B7i+4G6Hb0dmPVvSffrRFG9bOneZa894
	 kJULRw+4Yv5+NKfRm3m6zJkqn2PXQyUY6dI2z9CP120SBtDwmnvm3kJjr8gM2EuywHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6C8606A321
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2201955a12.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797424273; x=1798029073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=HudryUznGQ1xUIKqCxUvI3zDE4w2Vfp10keCYhGxMMJdiHEjevAXHmtpuB+PuhQwsa
         pYXhEJQPH6sXPHt6vnL1VfyRi+amZQQf63p9eq37Ia7eONade5nml/yhOZ4sUJi+HPub
         hRBMSJdmeX0n1LYvnQnoLwITNJGRCIvhesHApJNptlS2Vjg8vjC0OH+Tt8OM3srf101o
         SqtKV/hLJE2k3iqqyUMRmOarvVuq7uutmB8YetIegginnOA4BFsGDfru+X2cZ41tWnF+
         B6iBgHuHKUaNRhPU4HtZUw8/TPPe64AV8Qn7Vw4Bhm3vbBS4a7CuVqajWc1jlPDF5I2z
         vI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424273; x=1798029073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=xZx3o6RKUM8sVyr9anHcysNL04gAs+AgKJrL83IiAr8zUfJsgMjfJRf4Ex+qVS7ocX
         tyHJ/cfL5d6xS9Nh8q7RhMFPrTjaHmUQpF6ZZaKihoJhz7u+1dQFHsGdA3OgKa6mcHnf
         Yk1moqTdUEpckRkNuhW5Hvz0ePbxnjfs7KMVMWFno5ErwN7UcQ4LtxQxsJ2YYu7M7d4b
         UxqI4n+O7dCWHz7EVUjHQZAzCBrNcTAgH9GxIKdjMaOtTWKtbAB/TgFOjPTdB3ouGvXA
         xixtfnH8GHfQucCHgwrMtjQiMWuDw3yzEVeBt2spqTMH9D6BfaPdqem93n3U4xaMj8e+
         aw5w==
X-Forwarded-Encrypted: i=1; AL+hErF7QyeLPX182VrvjrdOX32K8kFhPgmT2iZTGtya25quTrzXeyRbSuiPv3k3YQ5lMvbPrndyeAHYhSFs6n4XxBAnh8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBuvuZUhGbQCA+7uFyR1HjR3dNaCtvjFQlzqfN0hh5vI0jQoLi
	HwqGmCmAhdYqmI/zBnKeAKS0J1GajJ2sGELdsJmhTxT9hhCj3M1X0zcAZ49UVxraJhk=
X-Gm-Gg: AZFdTZfPSPilhQitaiAeOOO1VA9W49AxRl2esp8GxrCaToTSwAkS2SXVmyFWKeb0gBV
	muIhS57ZYIR8Tiz2JR5X1eugAebyytnMysY3JNe4S3eu2pNP8A7sDif/WknffHCpp0i6lxusq57
	zMQoihhV1wJ6eG1n//L5cV/M5KOckW48kBa0e9kw0NVZIhX51LUhj6tqDVO6HldrHfu/f2bD4i+
	jqvAoo/it0qMpN82QiyrMjGaU9EE6D4pb/qnnF4H6UXpqHSl6MuYGCweoBuQnFgu429u2mY3shn
	OFjAcSlG/CFvIu8nr9GrD4difqgmfrPcFz78m9mNlWEavNBf6zY8XQf6dLlADLQHM2gNEP1pyDd
	AR4PF7jYbUIngkGGJNUJHIhMCAlHwEfAuZLEaLwyrQiluSwy8jEluvpPHOgMIcM4ZEi9GGfJlhP
	BrHjIf+X347hv5juf9K+0wxJMcB+1+w8jt56zvvFdkrb9oZkIK85F4IclgPxfNUuO77Cy6nOHWP
	6ZjPQq7Tw+bwdDmcSO3RMGC4CnAwkdlGAilYoUvQlvbvAz/x82xbSJg+vUWeZWns/oFH7R9qFC8
	kKW/SUOAhK1/0w47mWVLDdgkE54VOQ9f4vzynCsGJztIuGSqEF+MRYwYnJmzWx7BEe8CoiqN8uq
	0lLGtB5l8t90=
X-Received: by 2002:a17:907:3e20:b0:c55:cb9a:e7bd with SMTP id a640c23a62f3a-c56750297a4mr151262166b.21.1797424272481;
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm5256353f8f.20.2026.12.16.04.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Message-ID: <cd54e333-00f3-4145-b377-b640d8cf6d5c@suse.com>
Date: Wed, 16 Dec 2026 13:31:11 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] module: Move strong_try_module_get() to module.h
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> This is a prep patch that allows us to call strong_try_module_get() from
> tracing code.
> 
> The later commit "tracing: Reject event references on coming modules"
> uses it to refuse references to modules that are still loading.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

Clearer documentation providing guidance on when to use
strong_try_module_get() instead of try_module_get() will likely be
needed, but this looks ok to me for now.

-- 
Thanks,
Petr
