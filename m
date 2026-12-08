Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744758;
	b=0zdlA1aqHJFfu1Fg9UFP+a6Ghaleti8AjvzO7+QWOHXEmjsbAkRgWj01I5STF0/r0y6o
	 2qMz4LPKLIpvvHK5WND2fs46nZ0o3CL72bm4coVdx5xVDvIbrUnijnowmmZ0fbOIAQZ+F
	 rMV0zo6NU2tDnVFkdg6EBxCfRwvLtHLDQLpv31DnnHuDp4+AHVC36CCPpP/T0HiQq0lmB
	 yDPTXo8KQrLumUrVZhQ4qLnDVYTV95bm8CyEFXRF9cL/qE17etr3aEaHIHPS9/jbVkeuO
	 LIxr9q7AXlz2qjibzdTTVPWnks2MBJJlEiPD3wpODAFixzFYXfCUjk1fGVxapv1zRUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
	b=XBIGjfSmn4pWuoV+g+UD6bxExVY3HOBITIOItYijU87GhiWTMcPk3jJPahv+tZsg3jTJ
	 HTSUtXVflCOk4YuWa2TfZB85Md5hy5yEP7mABj8cQk9kJyoRgm6d7W/xJfcN6sg0s8BCQ
	 CkrRoZLKr5F8Op26GAEJL1Zr15/clAMmwK4LH0CggVSlK6iI7sbUc3v9IaPo24IG08Dz9
	 5hrf1qGB4mdyZuQOfMtsvo+LSx0ZmW+DBLdZaVQjPcFMhQb8uuatUTgIGBhNOxTtRfwDz
	 z19jsMYewXO0Y0ifxD+GaTQB3Y0u6u0SnfyeatebbnriILjgs05femr3aDd7EjA/FKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7CD606A32F
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MSn33OeO
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4b467581b98so36143925e9.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796744756; x=1797349556; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=MSn33OeOoJUYGlRa6dmHM0fH2GvPKX7O+sqQbH8isP+Qp82WcMXtybCYNw3riMgizf
         /9Oi4qN/7wA6QZUVnhKa7y4O337m0YFmggihUMb1Lj/S/b8661/9YxpIMKpWnEdXC3tr
         s1EraKIuJos4L9ibc5YXLYl61rfJFBLOIOrhohYy3s/MwtnwCscv2OSwAneqS85T5n+t
         vQkKxsl+fFV2MxFNOpUA3Y1F88d4deaKKhiFB6zedtEHH5K3cR/EJfRKzyHpHdAgVWCs
         Wti//UHYg02E+K2CrEMMrKkZC7Jaw6gOFrHCLl2KpQfISAAt8PLAwtQLe/Amo7lDq7Sw
         dDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744756; x=1797349556;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pClrXMUByZPmJjAtAC80cr9w6iLyMax7y9UoIdIZXOI=;
        b=wK8k7Ytoye1VbtffCA/Aepfgwh6/quQSzH98aIBMXfw2hQ6yOive6FPA9Yny4Ar0lr
         biBG4jKb7n+W2ArPRWiwBNeyf4OENe1RfDsUTxqTMTGdxp/8BHtGaUiYAXxlkHfwJCWV
         7pkny+6FxEb3n6DJk2wgY3qY6/ZORP2MwVPRqvWWGzjNjrUxMOWlm45I7kuwsu0IPUao
         aXBnOg548Av8t70gannCFJ3vWayOpyhsVcxltToIceZzT1ZesW5zLrMwdG9AfM8uoGHA
         Fsj0ok+azmGGsEtZGTa5agG9NCFe0CqI8+m8EZk4sRIz4FxNzPW6vCCXRDVKRQCQcP0Z
         2wVw==
X-Forwarded-Encrypted: i=1; AL+hErF/7wPJvx4FoJq7+Wq8JoLiGC08TwCtFfizBLHt3fuv2t2esSG16WovgO2jWbQ7ebOL50eetwGQmWx5HWiSUShYAZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Dqh23LC9k+5sEo5KjrQklGzwh2vuj82/243ldGjQQdg3ksj7i
	K6B3G4PMtbjARD3Md2s04S6Wh+/FXMWg94YOmbg+TxZ//neJFxTGsgTa2q475zmHDZM=
X-Gm-Gg: AZFdTZfduqzGDF387PZw6/Za9yMP/iF5HYRK+lzqC+G+hVQZlCILZIODjC35EBUt9aK
	UW/WiipXt5Vf9G9Q8rlHfwDQ9DGhqo0WLSJTjK4644RNAIL7AfAMfVC/K8wQEG3YYSh7DQEkZJL
	1Fh3ocy0AaYSm4XiuJhygKZJyykpfNqU8fMU2clGtTIY3wE8OelMiDCZlWoNuMM7qlyrEBBSF4H
	GCWWlUeGesh1syomIAta/knCR24OL1kmA+cePZG6n4gEeTP8BxSvhtfCnvFUE9TH1f/6KS0B7Tz
	wRiMCBXABxfh/ubSG4m/kmjHB156cmNrpPtlNDZKG1Sz6CvbDwHkul5yLFLM2OVqAN1teJ6YdYV
	rdC4yYLWbewie6es4dXI581wJV9pPikp+11Ns7U4w/NChiN3IeZEraxFeZBKpjYZoydVWZsBJo2
	XTGsR+3K/3DFk2/O7XUpv66EWYPmUz42E56HeIvXxasFa4bXJBY5SecPTBMFvioXhbBxsvWN/NC
	6CVNxfFEhWoCCJpvdcTzvOW9u56QH6PK4z0PUKnD8c0Rk1tpY8Y7HPwm40c/udolOXqUknqxm/h
	J1MiJPR/cTZPHZ75PB8Uo48I8wTcHXDn25t/X1mDNVJ9XUg64nKsIu6+zhHK/HaR
X-Received: by 2002:a05:600c:8b67:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bbeb8dc36emr256779345e9.16.1796744756504;
        Tue, 08 Dec 2026 07:45:56 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a155csm52170875e9.0.2026.12.08.07.45.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 07:45:54 -0800 (PST)
Message-ID: <48dcc9e2-74a7-46a8-8701-6233d251c0ea@suse.com>
Date: Tue, 8 Dec 2026 16:45:54 +0100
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
Subject: Re: [PATCH v2 2/2] ftrace: Drop weak function locations of modules
 when loading them
To: deduce@gmail.com
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Stanislaw Gruszka <stf_xl@wp.pl>, David Laight
 <david.laight.linux@gmail.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
References: <20261004-ftrace-mod-bsearch-v2-0-c1de73e72e73@gmail.com>
 <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261004-ftrace-mod-bsearch-v2-2-c1de73e72e73@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/4/26 9:51 PM, Lawrence Lin via B4 Relay wrote:
> From: Lawrence Lin <deduce@gmail.com>
> 
> Since commit b39181f7c690 ("ftrace: Add FTRACE_MCOUNT_MAX_OFFSET to avoid
> adding weak function"), ftrace_module_enable() calls test_for_valid_rec()
> for every ftrace record of a module being loaded. For a module address,
> kallsyms_lookup() scans the whole symbol table of the module, so loading a
> module costs O(records * symbols), all of it under ftrace_lock. amdgpu.ko
> has 16821 records and about 67000 symbols, and commit 4099b98203d6
> ("ftrace: Fix softlockup in ftrace_module_enable") already had to add a
> cond_resched() to this loop because of it.
> 
> Commit ef378c3b8233 ("scripts/sorttable: Zero out weak functions in
> mcount_loc table") fixed vmlinux at build time, noting that the real
> solution is to not add a weak function into the ftrace table in the first
> place. Modules are not covered by it, and still have such locations: a
> weak function in virt/kvm that arch/x86 overrides inside the same kvm.ko
> keeps its mcount location but has no symbol. In an x86_64 distribution
> build of v7.2.5, kvm.ko has 18 of them; none of the other 6483 modules has
> any.
> 
> Do the same for modules when they are loaded. In ftrace_process_locs(),
> after the locations are sorted, find for each symbol of the module, by
> binary search, the locations at most FTRACE_MCOUNT_MAX_OFFSET after it,
> and zero the locations no symbol marked. ftrace_process_locs() already
> skips zeroed locations, so no record is created for them, and
> ftrace_module_enable() no longer has to test every record. This costs one
> bit per location, about 2 KB for amdgpu, and O(symbols * log(records))
> time.

Ideally, I think that build-time logic similar to that implemented in
ef378c3b8233 should be applied to modules as well. In modules,
__mcount_loc entries for unused weak functions could similarly be reset
by setting them to 0 and canceling the corresponding relocations by
changing them to R_NONE. This approach would have the advantage of
performing the processing only once at build time and using the same
logic for vmlinux and modules. Unfortunately, it looks like this would
require some non-trivial reshuffling of the tools that post-process
vmlinux and modules, namely sorttable.c and tracepoint-update.c, and I'm
not sure how well it would turn out.

-- 
Cheers,
Petr
