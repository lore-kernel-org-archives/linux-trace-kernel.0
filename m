Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797732402;
	b=A7l077vQDSQQhfUTW19ZKY6CzR3pVkGEgiY4Oh9cQ5ApZ62FDaCRMUM0dT0xF/f+qSHZ
	 oUEVs2TNXWItXgorhYvuOHWeGdU5Z6UoshNdkJbGkfnyyFCWyAj9gTRXofuQ13MWf139U
	 OLa4WnBQVxmi6mM1JfQV1mcGmpmvemUiA1dnMZqxB+7RizRaZajZaCKS1AFucJGuTJvVz
	 ODyxKn62RXFIt5HTb133R4zwHRR0RTZOx6KsXLlbTs+MZQfJS+Sxdi+I7AlUNWYoTKj9J
	 cwLVEwI/yE2NTUfWM5NNH14gCTHwt6xL0xIIF/D3XA+kznrORcjwkIYCJk2vN3JnHvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
	b=tjW8OE7zB6EdYHXGiBtnhyr2hh2Euzs/bgzYSmbt0LhwwSzjOp5YgSvL7OngKV2HYmE1
	 Vi01VmpKAMhbjxJrydggaE2Pweak3nSNGsbIfw0hbGIk+YOq6c8hIADxTG/4ChnyZZYEQ
	 VHEGCH2pgZUjipPT5iG5zG0+0A8voR3iGREaumAu8uKZUzylceTo2wpCxIRRNiBvYWtdl
	 JX3UGZ0QxIzUDvUahN0rGdjKarCCFG8ju4ptVABLOEnJ8QM9z0e1Lqb/pmthVuf4vay4Q
	 SksUEIIKes23nAuVLEIIVWnWUtcEXjO032LQJ6wFXgDK2dwDaP2+/GIdmfs/gXcYenA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F57F606A32F
	for <linux-trace-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F57F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6
Received: by mail-yx2-f11.google.com with SMTP id 00721157ae682-8b8e5ebfc0bso1884067b3.1
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:06:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797732401; cv=none;
        d=google.com; s=arc-20260327;
        b=Cn0aL/b0eoFfFX9pQmeEjP8Jtj8WUYyhkRJ9wgrDQgaaUouIGgJQtVkqpmtgOTPNRJ
         an3cwoShWcRKLaZuOq7ASvaXxeVBV2m4BVZYSbMXrRFUnUWMAkxKrWPNl7V3FJFnFgOh
         /iDo1Wg6dwF8IJgyK7jNNje2a+UJ6uR1U6AHhiiNqLFhUCQ7OkCtoPIqNKUEn7Aj+Sgx
         IEa5vGRIOep0LhogLuEQdgpFrY3hB1XU7dD1ZzMG6r4cFyR200T/XGQr+z2i+IUoQMbd
         cSWP6IXl6Y521ONjQs+e2M1CRwL2uhsKriq3VjKDI684yyC2T8wPIcrEW0t6VdREIR9h
         d0Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        fh=l6KAh40V/ClVWtWTy8Yxgq90hbCif7Arb27csWID0Sw=;
        b=MvQMw85qydTvstGbzfYcU9CUNMeHDy9w0WqIEIB1Ab2Vig+fxa3EKIj3IXbGeQfgwo
         7LD26Ac7i12gUkwCW1BvaGqONwg85HSyPvI9qJ/q+SkVN8LKBIILSwCVjjUeDeCNck7X
         T4zMTlF5B/MpMUa+1t9qMMWjHFtXAnnm/4PeCVPShSeEyppcVN0VtcUGQ1sNqLVqKEg5
         tj/bXvYLgnKk8uQoKlJKKnKQgCKsXeOyoSZUsxm49U/mtvpG9xPOfdfCmj90TthHc/2q
         wL1Acri8amN08WcfOugvhMN3m0dk7oQLbQpp4Zbc8BIrXjKwjp5tvB36g89CiY8NVOvb
         Ae5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732401; x=1798337201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=MZMSBTR6+vqCwF3ReQHfb92oN4yrQivaBaUx7O5GmD/zdJ96JgXUNGKS4GEsw96fYa
         //4Hxb6+KEYy/GvqYHVpzAkrLHoFS6LwVBnv+vLH9tuakWAXHHtXmBWkcb2NAWoDWe2a
         jgbFAoN3Ti8SFRrntM3EWIGwLiRM7I30Z5goeXUKEoGBu48K/tPWw0TQ130e0lOg7WNd
         qFI7El5ojoF1w/qdqVuU+FszTKFrUmcPkvanwW+SoJESFmD9HzVmpn1T171A+jtxo2/+
         1u7pofM9enMXTwrdjGzG3J1b5KH+gsDiw06CVGbyK+OcP9g+po7B6f/WuP7o4ULTtpaW
         Z7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732401; x=1798337201;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=tSlnrTD98gp3PSlQoFZP36MlAblQ5cXXcxCvewq7awg8WhbSDg2N57OCodA9Ggdy6L
         3HPAOihw2kPiArn3UfrZEhVqtnXNYjJm+6yxYdTPicckSYrTtk/cq8AeDuGTOzQBGR3B
         2KBWLMW/SuoDtyQGyUqVOhBNIhQQTCwAfQDJJGWLWq7s2jRi828IfLoa9InJDUMsct/1
         1opt2FDlDy+uu0xILBJiei3sdRsLZwXlkRbUWCS7bgXfsGFI9F0JmyI2rnuKB8WElI3h
         gpVUkpcgsMTdGGQl13L+QNp859SmvQNr///T+ymINFmOj+mHLgn9z2/TlnpCB11njpZg
         R4vA==
X-Forwarded-Encrypted: i=1; AL+hErGckD62nwv0dp7xxVIo/BabuAPz5Cfhwv8kbe4ltCsGOVDZ1v4FhKwOp2SiJPa/hjkMHqPzGXoLCJGEk79Z3kWK02g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWELkYx03e0s/QYIn+1NDLRVK4DE7aok0cx4yOxL1aaLqASbhy
	+se3ZVwBhSa9SetCCfWORBVDU0P4KLTcfiSnMof2fDj0syQ5MKaEl3Qg68YvFFQBuijkP5vvIQ0
	8kMImQ+ZDtzXbkO8+rnV62ovEi5kprLQ=
X-Gm-Gg: AZFdTZeflWvzILekcilIDC3JzJLLF5zjGqNcMeV5yyXaPsQxhZUAUPWxiNsmp682mo0
	MeSCttrSEGhwxggdrbkyAazwvQ9onKde3UllmN1S/uEBzWdyDyuPbDA3hV7ibLE2BnmpMqJ5MY0
	tkRkU3kXy2SCqRFaPN9Rn+/scYMompuHpKtqDjJkqBv/UiU9NSC+Febnmie9kSBva/XdT8kO+fU
	ArWnwKI5ooCLprAG/rEiwcGYwkeANGW0dXuLmhfZV9X0XI2oWr2GwIy+LSeqjAuOEi5/PQRoqeY
	bdUaDmFLk6rZ55mqkiZNRHd8K2GlZZIlZ+XJTy9hsumr10bP7HYO81vkuk7gsoK09jrKqBpHvIn
	gKwmodmcxSRLntyAZkr/H2LmTpPZZtDCodvl9frn5IpUOcarZdIBatZAuLuw=
X-Received: by 2002:a05:690c:fca:b0:8b4:ddd4:d554 with SMTP id
 00721157ae682-8b8e34252e6mr10010077b3.65.1797732401331; Sat, 19 Dec 2026
 18:06:41 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219083021.772558-1-l1za0.sec@gmail.com> <20261219210224.29d2b974@robin>
In-Reply-To: <20261219210224.29d2b974@robin>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 10:06:29 +0800
X-Gm-Features: Aa3M54qYTqk3d9WkLQ3qsMaIn4YqgAMH1kOfhL8xDI4HoLS7KM_9Ff82yOc4Q4I
Message-ID: <CAAwbnpfLES-5DEo7=EkyOt9QO0kLy2RY9GwCB__+beTPbRwBGg@mail.gmail.com>
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with variables
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, sh_def@163.com, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:02=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Sat, 19 Dec 2026 16:30:21 +0800
> l1za0.sec@gmail.com wrote:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Named histogram data with variables holds a reference to its trace
> > array. Sharing it across instances can make instance removal release
> > the final histogram under trace_types_lock and recursively acquire that
> > lock in trace_array_put(). Reject cross-instance reuse when the shared
> > histogram has variables or variable references.
>
> You can stop fixing named histogram bugs. I'm deprecating it. It's too
> complex and doesn't have any known users.
>
> -- Steve

Understood. Thanks for the clarification.

Best regards,
Haocheng, Yihe
