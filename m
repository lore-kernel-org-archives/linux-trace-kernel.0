Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730363;
	b=nFFR5vdYFNL0Vr6ODku/Gb/3GZmtY4Mhrr5ELdiejxrxGwfZDn/Tl/DubsjtEipAUBri
	 ixuy/OE7Kp64arHYoN1hsMJQWrIJ0sR8T2IvbrYc4ayFi+MYBARrqRyF0Aau+X3kDSfOe
	 Vrel+QFSJRGn1NXlvR9gj3MfI7uu0zPFt3xFySLxII77NnUVndO+EOt5/z0A8rADwXgPS
	 rbEwmZFPaiHHb9TnpQXqMbKcfee2HWAnwB8DVSGrKiPPpstIJDwQ9c8DKSKIKJrgv5RuL
	 TFwfJEMlyoEHSfwUkkoHg5xXb7XWvUs2Wd0wOJWTdS9yGQrCN7HpWW7gUmtGKA1p4+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
	b=NVlz9zEbguZdVguFV8szTEPcLytNHeFiji6tciaSBC4cYHIvs8DD+itCKQ6vSR6RlKLj
	 qYZ0KWsHi9UZLaZ3XMMN5RzWvFFxtB+YHJNcFg7oVhZw+HmZIuRcS/5GwNfSMuhflHtq3
	 Rb9oHW/jq29t9zs3+ze4V9E7/4RUy7Yv959RunkmbvfKoY+myubQp/iOeU5V3lOFk/BMG
	 Lu+J2UbPW85aCdoElx7lJCbvlhQx42NMel6XZziSHR5O0qtNW7zBpGw1Jms+JTe87iOm6
	 ROeimyBkmJd4XJzkuMG+VBdlnB2exCur6/AMmWLNoNCRulCemHha0onBvRNU916v1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9722606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9722606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so2635578a91.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730362; x=1797335162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=woOfHo8WuG0KWpg6xVJ8088TyPW3xjT3pRWthMtGI64C8/m0IwHECTAn4mSJFIhPSo
         qbCZrBxKN3tQKHLM3k5DSbM+xqjO7H0nPFIiamvTTQQBgIZpud+ngh/AjiLSchfK67Et
         bZ2fCHkLItQzuPrUOv4ZeyeoZSR/VYpwMHtRPQyR/4ZrR1dmkLgVjaad/RUTSwZxu5oy
         jb2qRkjP1+Yr8FTc95dzoHCE1cpLtxaN29Hoi//PkodBORzvP/ydDaqwhb7wsGjz12in
         cOD9I30053pVGnNtNpFeHss7jpU+43Fgsln76ywjV/TIvw17pgiqZY0ECqmw60XThglh
         ZvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730362; x=1797335162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=PkJjDYe3UJXjGIFUj0LHvYi5mRCoIww+FXMTXcVp4a72sut6AJBiZ5giTwBO4APWSS
         vo1O8xEq/vT8RMe1tW9ls6WY7Ho4j7xa/5jZkYE49y6KmfnnUirAHNxdAFB1LJMYFzW3
         bkNDMAqv5J00f7rEbGdbMYtXx7eU+cbnwUibCVJTqJqUHxLeu4uZgNc2CBnEcG9W8ger
         CmLE2eKoIOnrBt35oo2q2FnU+aCrOArF4HoZISzS2WWojbpzHdx2Wr7QBrcnS5oOvwKS
         qtQLCuNkD+65aptN8xBZchaTy38ltlZGWRHwIUetBu2rsxW/Z0RPH75NV2sUu4yzvanV
         Wyzg==
X-Forwarded-Encrypted: i=1; AL+hErG82pmEgXxVSyUiKaLZFLri1UnVBA6LBoqKdHLkip1bRij8YTB3iLJqnxuDJfj+/ODtLip7ZckXSZOBOaNi1pHnCbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0RWboBC1tx2hIs6rd01SEt2nzKQdvBkcS0NKdSbQBdykR6wUA
	Zox5tHZNvoSEtE/PVZcNVJDKYZZtI9Nwm8aQT4f1DsfnoUQZvuAQtBjlq+qENFUy
X-Gm-Gg: AZFdTZccZvgn3Ai45hSezDdhtz/sziLQEvM62+wHLazuQOfKx54J3LLGrCdT/LlA8AF
	uSkX6NYI77/MRyTjBIk49ErK4FLq0UL41E4EIjteEQPYdwpcr5w7DGVLiNgnssDjeUL6ErO1RZd
	GE8EQze6RrKCOJQdo90hKZYY2YtAybMUbi/LNmVVIf5uo1FksPv5QBt8tDu8kAw2JEE7FzSMe10
	TqZ85zFhBke+kHsxocxjt6J1tqcLiWoKODToxKm9WyHbNta56nPrrXBTKeCkih0QvVT0tE+M3eh
	6eyp/ycpYbhRS2h3DDNH0PyXPEWBOFGfKaL81w51Yu/54GGEaNUhXMmMMUvx/+vqBJLsDKUI1ZG
	YP9XBp48ZaiADdIHA0tg6BESADTk8F+n8z1t8nEDP+TfBNp1fTj+IuUoKL0VYP3iiMA2/FKpZNT
	FqMxPo6RjkFTrjVDhlfSfXDUyRWn1lmL0kEi+p4fQIEmtmS5RZ8fzXf9uC6sOTLfL3yjmJGqzuA
	Q5yxD40I2FJavw9G9UHitm6A1BMqWd19y/d7O3CjWW5vgDtMuY7e1LP4mCWzTTr2oe/sxB8Oq9b
	YPjlY1H2xwuPIuvgqi5475RoAYjpoh8aAnBC9fnqzOO1DcbXGvBFrE5pId+GzpB+7WaD6Ns=
X-Received: by 2002:a17:90b:2790:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr13249913a91.49.1796730362285;
        Tue, 08 Dec 2026 03:46:02 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:01 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 2/5] tracing: Use the stackmap from the ftrace stack recording path
Date: Tue,  8 Dec 2026 19:45:20 +0800
Message-Id: <20261208114521.1085474-2-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255814@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-3-lipengfei28@xiaomi.com> <sashiko-outbox-255814@kernel.org>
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

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 05:40:59 +0000, sashiko-bot@kernel.org wrote:
> Does returning false here double-count dropped events in the ring buffer?

Yes. If the small TRACE_STACK_ID event cannot be reserved, the full
stack cannot be either, and the drop is counted twice. I'll return true
there in the next version.

> Can wiring ftrace_stackmap_get_cookie() into __ftrace_trace_stack() cause
> cross-CPU cmpxchg contention and cacheline false sharing on recurring stacks?

Same as the ref_count comment on patch 1.

-- Pengfei
