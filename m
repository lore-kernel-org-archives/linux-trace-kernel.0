Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312399;
	b=kHbT4oeBHbi8ELqeDnyL2CuHTfqeQXWtxIL5epiuKzASpddEdpOgv5dyjj8T4DofHTru
	 BIwD7UDv3nuyDXYd0NVCr2DaEt8MHaoRu8rrud/Fv95JPZmW0n9E0PyCY6KGUeTePGPYf
	 /ZKrGKywI7nBH0KFzmOgi+eCZBMK11/tPfL5bhxQkWKr/7YkUo/Uz0ZzivSu/iVvVFGCR
	 UdD0Bsd/oGlFWKcszA7r4LxJnCkAvogKjGL6Hw2d4paaJDeo2TN0S45lPz6aEjIveXgam
	 dX1fBIA19cc0+HtlmsVjGkpyX/SmkddQOtEscF2ktKyC/yvwt8TOhYkd8gmL6bYwAhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
	b=w6JUj6gKaAwy1EWyQWkF8DnpykFaEwYuGXhB1+9sj+fJkRwA1cMYj99qyRG1xgutaEzO
	 0XSdNFtnwU9IZpHoeZYMsUE3W98ffMb/plTVl5EYaKZRawNRk0s79MvzhvvD9j+BaeVAK
	 EmHpNi+pOSKYxgdlmN6nCLqxFdUNPvzijmLB0OUeYtjmqynwUUMqybHmEnwxSlQYCwtP2
	 K5FdIqdQQ4effZ8KdQT4YgQ128vWr4gW/31CgltMAC0TZa90hx8lN14dI8y/Rhi6Hh/qp
	 xd7RXDOjmiQ0MuAh1WGN5LaK448p7gEFbBNuf1dZn5hcZrtuFLe0aYNVwvlVI3f7RzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A54606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A54606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=VQll573m
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-863bc454a85so2463541a34.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796312397; x=1796917197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=VQll573mwOMD9GEVPcgVwypCyyCUdjXh3jJnAGzzSy/aDFoiWFql+4hj9zrE8jx+NB
         Y78tV9t/zVphN+NKDmWOEvEMK9l3TME04qwge8uz8BlbMsf/4bd9PFuKlXKTn9vzaHGM
         tZuDF9ZJypFOQlVIHm8jbEzev8RH/CZbB7+sQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312397; x=1796917197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSoI9U4KUj5AjBszrY8TTL9+6hj1DTCwXGigUf8k2IU=;
        b=FLenVJPvdRg3L/Mcp300ULwgc7JeRR/OvSb5aHeKBcZM68r3xBYgWJVuMciUdsZh0N
         HYX6ir2QKD2rNQcAMDgvh4Jsy0yGxjfvHKGksa71gEGsvVY5rSn/CdM+2d0iH4cCnR3D
         k0DW0spM8draOBmr/f2oH9RIWClsTCNc28BOV4Hkp9O34IY5Emrfx+qps/bjl1dKgdqZ
         o7ck7MaY7bCydAyKeIqIEGCit508JiBWBV3bS+WZfoIpGZlZM16lIfo5G9QJLqL3rwmo
         TWtOSrl99ECcriu4cdNGuo9s013bgymSzaxo/We0dMFI+SdiotKmOBtookgrIydjLnrG
         n2TQ==
X-Forwarded-Encrypted: i=1; AL+hErEJdizmWJtkZpn5du4Nn6FDZ75ntU9bhrltezMskYzNhn+i0GUxAJ1gbVDmbzWVkZGnBgc7vILlUbcOlA3x+9CFm4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/J9ieJ3fmUkYFUXrxTb1+eNzmrMK+6B40tM68V7OHQHFR2A4pI
	r/eizMSSGH92sQqAqGWu/AdDpvoO21oYDW+Xq6xnaIOIe2nqmByqx8GjZ37W3o08Otk=
X-Gm-Gg: AZFdTZc1C6KIL/xM5sNBsZ28LMSJikRV2McaW0SZffNJIkBhEmKwU4m6AupJ8PEiJYw
	PxNMtUmQlRJBNeX4b1myEGQplWXtkR9CwRbtH43EES9WuCaA/h71cneyiDI6xQ1TR7B40WnYKev
	4XR+B6C4Cbi7+7HJAHYYdjEbLz61JcjW7PcC1qwqcwpQx/RZgb42LvKvrh5OqNFUa4AclGJeumc
	UhQ+zgrHjdpdaUyNgk7Q8wPjoDMtH3dZ8VVTPev4M/r5s/NagrHFnQCFa/l2ZyEN4HdjvaG4KkS
	MPVfMTOyen0kaEtzvbh1yQNtemJQf8guvFY9XO0Q9xADeICmU+x90iXhZSDbOmblJAUioo9ytrz
	h8kxXZQgIFvlcBb1LBVmyF2Asmbt5Rxv9PRTECQf0GjPY6xG7Ki6W+vzqH3og9v4UBbpkL0+4gE
	YVSadbZvlRSo4oy6PHwbBtRCx4tPGBts/rTFItWoLSGKipq85Rp/uQiK8x0E7n5Azr4ZWAxLnY7
	FMFe8V8RT9PnsdYLIdmgn8HZ2ofTpNXCgu+wNnxrtnrehR6Bg3GTBmaO0/HIQKLitWBM3/9zWzG
	8IqsDIt0mAX/zohoOBUbNj7GB/CAIFKAQ6NfLw==
X-Received: by 2002:a05:6830:84d3:10b0:863:161f:266b with SMTP id 46e09a7af769-863161f28fdmr27889526a34.6.1796312397015;
        Thu, 03 Dec 2026 07:39:57 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm35478507a34.8.2026.12.03.07.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 07:39:56 -0800 (PST)
Message-ID: <1b5ae9dc-41b2-4335-8062-3a87e0456ec5@linuxfoundation.org>
Date: Thu, 3 Dec 2026 08:39:55 -0700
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
Subject: Re: [PATCH] selftests/ftrace: Remove non-existent CONFIG_RESERVE_MEM
 from config
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, Shuah Khan <shuah@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>
References: <179547315291.329986.16935545207857031949.stgit@devnote2>
 <20261124091833.3c3d705d@gandalf.local.home>
 <7f316b69-1910-4ec6-87df-0be4db05e362@linuxfoundation.org>
 <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <undine-1796262094608877590-8626bdcfbf6ed7e5@undined.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 18:41, Masami Hiramatsu (Google) wrote:
> On Wed, 2 Dec 2026 10:37:33 -0700, Shuah Khan <skhan@linuxfoundation.org> wrote:
>> On 11/24/26 07:18, Steven Rostedt wrote:
>>> On Tue, 24 Nov 2026 07:32:32 +0900
>>> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
>>>
>>>> From: Masami Hiramatsu <mhiramat@kernel.org>
>>>>
>>>> CONFIG_RESERVE_MEM does NEVER exist in Kconfig. The reserve_mem= boot
>>>> parameter and reserve_mem_find_by_name() are built unconditionally in
>>>> mm/memblock.c, and persistent ring buffer instances via trace_instance=
>>>> do not require a separate Kconfig option either.
>>>>
>>>> Remove the non-existent CONFIG_RESERVE_MEM=y entry from the ftrace
>>>> selftest config fragment and the boottime test README.
>>>>
>>>> Fixes: e666e6528359 ("selftests/ftrace: Add generic boot tracing test framework")
>>>> Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
>>>
>>> Reviewed-by: Steven Rostedt <rostedt@goodmis.org>
>>>
>> Masami, are you taking this through your tree or do you want me to
>> pick this up?
> 
> Hi Shuah,
> 
> Can you pick this to your tree?

Done. It is in kselftest next now.

thanks,
-- Shuah
