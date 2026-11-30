Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004772;
	b=ZxBrBEKe29Suze2eip6wPwgNawgDW1qtWSAR8mHBjcDOhZxxdp5WylcR/Ks5e2M4eKhK
	 Z47ykKGV5t0F506nV+MibOTsGHo0dg46DnFTxZl7bJYihRYzK+3D7YCbMY0nGoluj+MDA
	 EhhJsY51X680gEcVSJMtFt3eo4v/9L0jAUT//9nHeQTMSVB+oSNyZqP8d8kL3dJprBEn3
	 HXkeG5h8JtUJe2/6DwmarEFIh6FZIu7eviK7CFAdrmoI74RNgPyvCwU6Bnywk8K9w/xEo
	 +5wcXO2tHE1MAaWCNipSK5L1JHXu6A0Sn8VW4vog0y3q5hcWOAWTdjZfYJp1TMn8l8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
	b=IOHNgX50EYK9PsPQVh0OL16jH7PR0G97CsyTkUg8TWvssuQLvxGbnh7XsIgx/oUDU9dC
	 yyGa2jCjVNsm5NjrapemW7NZzsOM9bLAaYngS+KN+hHs17hWoywwLisTJHbTN9oex0ysA
	 IX3RQQrpc6PxCwUBJ10v6y3PtSSpRYW53pXFzeuOMbwtKBCVJaDGvsFJqbIiqXt2wNAeK
	 z48BU97KWMOtk6qnkMyVohvVU1jNuQ9/w5tQkX5TxOPG3I3r+AmC8AC6UVq6UifPUy4T7
	 TAY869T5TbAkeaDHAMHFFEbCQz2zlNTUQDNcecnAqAMP+eCHihqDWfr3eJ1zGXTrjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4A3606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4A3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwXIzpr5
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8cda7e349b5so127803b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796004772; x=1796609572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=vwXIzpr5uel39UQZYKxg5vJud4Sxcb6m4JD0mw1hjDPc/BC+MIjE6CjHoLAkCU1t/j
         59rjoBkZj0OlPcLsT4CzUVoTapA21L6akb+OVb4VWdScVlRi/iD2EhyIq2Osuz2pAKla
         YCwkIppSNFvwCXk/YvX0HdG63inLOmXhmHVEL2j/DfM85ttqgJD4xUMKyLWEQ2gmPIAg
         3g/OohuiaRwpYdixKJ0/ybZPxkNKA4lWXjnevFXgD8Dr/NTwHJQYS0Ldbz+HxCq+b9Te
         t972fBN4hxti9jb2VLteicPRNltzPwnWNsoXxW7FonbWb4XgPFgnCTX2l+MXGaahkAKG
         17gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796004772; x=1796609572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12SzUUjb7S3anzisJauiBF89HkApqqa75JjtI3QnR4s=;
        b=gNBcZd85v9A1tZbWcB0Fy7U0U6ndWbCP8qUrhmMQ8t2xNbk0f1AKxkcam+Ra596YAI
         JbSTlif/Z7BHvlYxD+onefs6wE37DV9Mg6gj353SnYScOvcfkDzE9KEVZ24U41uZE05g
         zdjrWS5h15LfJ4CYpAgMg+UMDReeI9An1cqUey/UE0zdLUtSPpDtAU+O4xvg0UOAp8kk
         YtvJgSCxQzsn50nRWyvEcGRUvsds7CFQtUsN9UDPpz1NYfqdmZXPWOlLaVJkftX9sHzv
         D2s9nuJRDL9vCMF1Ll2K0QKuVLTOrp1lpOKZ6kcoDQy0L98pJB+g3yaCGaLa6SumW/VE
         nYjw==
X-Forwarded-Encrypted: i=1; AL+hErEu8bpBOsOoNC8QKV/7OPdh/8OnXaOQqsvCATXmE4JFqONSboNoEWQWt5brRZ5fUz/NGgT7E2EiRz+SXPfaKGqBpqA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9am8UBHgmcO24s64v4gx8jN0jI6c6WYLBfk/acHjXIXsTzp17s
	Y9P6FrgqZSQHYKpNnFiqGZZ7OJ5bkqZgHh5TuGYEkvQCmv3eXgrZvYj/
X-Gm-Gg: AZFdTZewnjiYivgTqkcc2pil/rrNHZws2YfCfyF3CcavRD0pBSscNOtN4nI9rAPvn/T
	ltnCVdLPlU8mX/nJxTM1ckPC1aK9drqXMLr6+ysRNvQ/ky3wztbS9fzOLKFpULHgLUXOa+LgSoK
	+VrbkfEoZQ8C+xID/zJzjMvOM1doLpMSwr16y0axb/xhzwwIcscd4WwzN1Vg+ebQwo9hXRN0mUV
	haredqf7yWhUqAagZmTz94sehuSTSWzm5gz+JSBbUDD2efFsUnQtGNVwEQ1hgwjlTFX64Y155sP
	MAoSgrEuzVshcniX974oXI+jsS1QUFGa0DF/HMMhF1edoFgA9BZkHgQ7P2WLbW09Chm1yZl3Vlh
	Zel8buj2QLKCy5Wot4UKFSIsSYMYYre2h7JCus2WAeCJUFevGz0VqFUTAKL7iD09+Z67DOlzoVn
	zGIZC3TUZS4tGcCTMJ8er1qgtM71WFmNuLOOjagFS/SI5JXdBj+qH9AFuDbOsolxvjM8PHU5+BU
	PJ+0LJeX9rpD7FY8bheHYeEgzGeLVSpJ48m17BwyAcSepgWOVXFCeQyvaZK6u91WCLLpODM9daW
	1omSj6ZbRu64ttYzyjMjXvTL
X-Received: by 2002:a05:6a00:93d9:b0:8bc:35d4:a983 with SMTP id d2e1a72fcca58-8c87bead563mr36065225b3a.3.1796004771698;
        Sun, 29 Nov 2026 18:12:51 -0800 (PST)
Received: from gmail.com ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm16308182b3a.34.2026.11.29.18.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:12:50 -0800 (PST)
Date: Mon, 30 Nov 2026 10:12:02 +0800
From: Wenwu Hou <hwenwur@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Frederic Weisbecker <frederic@kernel.org>, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] tracing/hwlat: Bind the sampler kthread instead of
 setting its affinity
Message-ID: <awzbcmIfEDN9843p@gmail.com>
References: <20261125084600.2306377-1-hwenwur@gmail.com>
 <awbklFE66PIMKFop@localhost.localdomain>
 <20261125103822.2129a7ec@gandalf.local.home>
 <awcLwio_qyE3d1bL@localhost.localdomain>
 <awf4-hjPFkBxPUev@gmail.com>
 <20261127110037.6ab35dae@gandalf.local.home>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127110037.6ab35dae@gandalf.local.home>

On Fri, Nov 27, 2026 at 11:00:37AM -0500, Steven Rostedt wrote:
> On Thu, 26 Nov 2026 17:16:42 +0800
> Wenwu Hou <hwenwur@gmail.com> wrote:
> 
> > > 
> > > Right, the affinity should only be changed by the kernel if tracing_cpumask is
> > > written. Otherwise it doesn't seem to make sense to let the user play with the
> > > affinity.  
> > 
> > I agree. Perhaps v1 is better.
> 
> A version of it. It needs to remove and prevent user space from modifying
> the tasks affinity.

v1 already leaves PF_NO_SETAFFINITY set for hwlatd via kthread_bind_mask(), which prevents userspace from changing the task's affinity. 
Is there anything else you would like removed or changed?

> -- Steve
