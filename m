Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307667;
	b=5BNvz8bLz1cAfXif4aL1dch6MhEzklblu+dQl91OXRqNkPn9XgEGBzWtysH6JSbkF23o
	 i8myHrKX09HhHI5MjMJ7TEF61udpT/dR1d+AMLRXI6rPVMTXPcRJ2fVljKtI6jdGsa9FQ
	 98gdaBtSRYgDEAtqUhXzofhqjQ8GN+WFOj7NJUTbguSlhAUgkZEFlJdHtwbtKBjLXmrly
	 GrRZYxnp/U6FJ6GgHyUn2t9gH/aEVO4M0++ayiu13Q6pPSChtS91++tPq8ND346slxdZZ
	 NtqDfbmGmJw8n06pv8mnYg2UzrBUPt0X3uqnwYOB2cgVO7UyKCzuYOXQj739JnuqIKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
	b=X0EIVKbVWob/kHNPSNaNMQs6+msbqbvQ4OTWSW4NLItl4MwaUh4jlHfx3qZ39xn6jVqW
	 ofXkn8WAInRmOYLgRIA0ke7ygdzbKW9dTU3zrbh+tEGo8mksNjCtdyQDfMoIwCYgt4Nrp
	 cwtHvWVybHz3j7MkZhq1/r7K6xhhoBF4Wtt0R13O06DYAwNo2LNJYuUDA9oyr/a2JGhsR
	 3Ex7YszJ1k2SA4AlTYJn3/pAsMWYjV02WO9KqRKlmVtFTrg7IQL7drwLI4QBsY/AuZi0/
	 nribtv26S6SqPEKfz7im5dhsruy8DTeeNJYTFgEWjhnPLktj6StROZq/GiHk62enPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E135F606A32F
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E135F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhHx+NIq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so132342565e9.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307665; x=1796912465; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=NhHx+NIqJpgWKjSapIAaqNyQe+dkfTF8XF2Pfk0gKW8vgTcJyOTWTjZ73Pww2Iy74W
         1fb0f9Hr7L8j0Bh1SoZ7j8CrJl1O3xRktdRYS8zdqIHAtzhzCx3wwWexYnKbywJfx3RX
         ApPPZLbiRA4v0KSVo2C0+JcGfimtLfI0Da6EnG8hJ0YxIPf+cAq9iMH/UftUUJgHxGGH
         FvVM57Fj1qrLxsgF7piBRe90lsILKbNwam2sLt5b8iZBxKdnh/FWVbWxwf71ib08G3Kz
         expbG1lHc/9yX0oKiuhlwbgebgBO30HUfDsTkriyJx9lvBFDIaZG8ycz3Z72LslUa5oJ
         s4OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307665; x=1796912465;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ec92T1MWsIHA8L7kMcpj1ga9YQjSfsa7bmifS9nToy8=;
        b=OJQHZ5KiFANTTO7Hyhjcn1FV4x63/Kzpgo5zMvh/XZa65hQ2uGnj93FxcbAQzRdezC
         tVpMUpINjJyGpMyFHSCw2v6AdK2V2xjoXscs9L9lhdNvfXN44BcnnSYc63rQhUd62TFh
         1mn4DKYQxRvxU90EdZJZ2/u8XWFDl3+w2idTZPYjHdUKiDIZc1P0I3P4PuR5L2qFtTqA
         tXi3Kwa0tTqHhLGAEmMQ3yZ1VxRPNlEyKW3oLAKsQdsaE3QxMql36uRlxiJbhUsAxsFV
         XITiN+wYouoHX/7ITK5zMD3Bh+JOtITu4y01I48qcpFaM2kLXxSS50TQtBcFPT+GdQJX
         T1aA==
X-Forwarded-Encrypted: i=1; AL+hErGUdeNGZZ0nDoIe0ix7u4mMeG4BgVbaD5pfurvLGR/nckYfGGrCDr3Swgf3Ud4vJ/rUEaEXY/0eL98Xo+NEQYZvd3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/azhu4nvMOJm0x4L4XFqtx6guT0ftzrlELU3Z42hKLbU9mzUvL
	f2ybohEiQ4yDRtXi8ZxD9ZQLLgPM0ZMXfqWL/LzxVVPGYssk54PvfG4f
X-Gm-Gg: AZFdTZe7fmElGVvW+vopAtzq+9LR/9Hvi4fh2lLq/z1gEu9E4Q5587HH0kHDoTEuini
	aRvPXils5V0osN6YbfiDw49s5OjwQAw5UVh0DTTOQIu8i0BXnwvpuXA/AwLYofHIHCPd1yMRxv9
	hPrzc73UzW049Z++AchSUgOeSTiIz/PnA6fxKX/wKxpO4Y1jVJ4sJrUO0eVB0mdUUOUKKJcJU72
	CCLILt8KW89aXzw8CcnhAfcBL1aUjCyRJAAwfYqLK15Or1zVgIhnOhqs2xuWpSFEUBy5QclIJfI
	QZ/ID5Z2udKFRg9td0msHRhf1iZSagS5LcjM99+fYRuRXoM2EHNBC2PQ8rmm5TVHxwE4fKy4zUk
	AZmdeGQqoBmP+avX/n/OGbVu+pLHRNvZ7d8tOU2aS4vshbJSkYlGoIIQP3Hgb2DqtFbimFqlzMX
	PsLV9R9Qz91KVpCm6StUFHO00ziHABMDg/0rWUrVvT9owtJuiE2FGheTnib4fafUtAGW+/4TyKX
	NuM5uX/vsR6UO3i+8W3iUql19e1KZVuWb/FJGKRr2v4UbKjyEnWnjhvhLrMPVFaVU3ROey8r7jb
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id 5b1f17b1804b1-4bb8882672fmr894291285e9.6.1796307665267;
        Thu, 03 Dec 2026 06:21:05 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm6487136f8f.59.2026.12.03.06.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:21:04 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Thu, 3 Dec 2026 15:21:02 +0100
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>, bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	x86@kernel.org, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>, Alan Maguire <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 07/31] bpf: Add support to attach inlined
 functions with kprobe multi link
Message-ID: <axF6ziLLbpL3zG8d@krava>
References: <20261202123035.10335-1-jolsa@kernel.org>
 <20261202123035.10335-8-jolsa@kernel.org>
 <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>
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
In-Reply-To: <DNAPZFULRRWT.3G4DOY5KK9616@gmail.com>

On Thu, Dec 03, 2026 at 01:51:38AM +0000, Alexei Starovoitov wrote:
> On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> > +	if (!kallsyms_lookup_size_offset(addr, &size, &offset))
> > +		return false;
> > +	addr -= offset;
> > +	return ftrace_location_range(addr, addr + size - 1);
> 
> gcc moves unlikely paths of foo() into foo.cold, which has no fentry call.
> An instance in foo.cold is skipped, though foo() is traceable.
> With the strict flag from patch 14 it fails the attach.
> within_notrace_func() handles this case since
> commit c7411a1a126f ("tracing/kprobe: Check whether the non-suffixed
> symbol is notrace").
> can we reuse it ?
> 

yes, I think so, it's better

thanks,
jirak
