Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747398;
	b=LNjDIzBNJnPbsXkYNn11CwFvAdOHWyexND+KRtl7RpTzrog/6hYjVDBkg8MdLm/AHii+
	 FMuVe2N7E0UGhBljTs1BrkARb+sn+KguHa4IXP1ri9Ufj45ZOTvXKJrKNixrZkYuIyEDY
	 5qQxqMP24gEMlXUYUfxYUS1Wba9qZ//kzGnP+klsBVL1lJRGXs8bM+J4AiosHLFcpBgJm
	 Ez9GYxO7AhFWai54jHyIsVuUb3vQIgCh89GclEFyZ2AUlbZwp7c1/Ty3ncY3A+fFbLj2H
	 I9kJzp2qqdunTjk7YZ/Id0yoFMRJ0heLRfEGqqWdoTso3NuWnW4lU7pkZHiXiQoVZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
	b=acVBt6b0zz2yoc6v+MYbw0YsXKwN9n5UF58aDzpbV30nO7lRZRVWW28qV4sY8Excd0qf
	 hBoXkrNkn35C9DFFCIapLozzKOas+Lg4MfzwBAeZ7MP7DMhrMSnspEtSENBoRI0scUuQ+
	 ZONn9OCRuTVqdQzwHDnB1xs2/nyhmKmHiKtK1VxFPK9BUwcf+a36Tw9bzs2r3qCObH2l+
	 hw2luKYcqFUXqBxEAUbpzCZzl1eOPUvLdJps+LpvtImFAwbMjd1lbGGsvBo2n6EgSTkcH
	 5YA0ZYUi+Nda/vcVaz/fcPE6Vac+cxd5Avr9Ze6RwX1LRiMUBj5Zde2s9SRrDrak+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F66B606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F66B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so665833e0c.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747397; x=1797352197; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=mLFAglXlghErOddPmDh41YXOiIFgo0/kjY4s5FieOB9GUbEOmhwikB6V9ugSMN6h/b
         jqPTjAXCwxvHuqdDX0TEN1Nlbf0pyVOCEDlXfPGVrCTZ0BL0xUqwycs7KwT5wm31wn3Q
         gWTzCg1EBZcblo/G45wNjrRuDMUOCvw4ct6et5cH91jyQhEgodwYKcDKTEpSXXYA+b7n
         WSw3MO/A2pi2i3B0sbirlZzq+2uEfaLTvzI0QOXK3JWvrBF49aR3lkuByxcwZP/rp1gl
         joj/yZpNlVkvTiYsvs4LbQQPULXMr3Giq32MZQFQvujeU/mphCbhR4l930Kfc4IbSvGs
         Prbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747397; x=1797352197;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=rsPSFWwdZeWdzuteQhjPufGOnqNPSn9j0qZHbFWM9oYgvp/mg4kTE+an/87NeqiJ8p
         ZvZts31AdxaXFgdhLAecQ65TXT0Z3cIdQGcz6Qgj+IdP3koz5vr0gSIhGJb8vRcY0MTx
         FtrQk2XTSFOr7AaVVkV+SNXMLj2g941fssd4pbZxPOqHUzkskRtHFNwB3BvQO0nHR0Qp
         aMadOEOfNO/PgnX/2UJx865Xuy8XZXkFh2i2cb/9sAxW0PW8IBcy1XoAa8ladkXIAXb1
         +P/nJinrhWdu0srIsFWyXUazFHQvEaJ7klAKr7cshr4NYG3/Wm4GOEdPa5qvIBoWN8Qg
         tzxw==
X-Forwarded-Encrypted: i=1; AL+hErEIKzqtKiIReCTxZgKlbau9hDikEVSb/4FGchryWseQ4taMs2ouakmja/DZs8sK+j/hKV2YeVId+Qq3HPgKxhMZjr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHK8QfToFL+gqIuxAFYvJM0lC4It9nr/FvqWuNWiHLZFHcRGzg
	iQ9kf0JPcPudosoRm3lZFv3AsWuGOF2aNDvDGCjNFB85zcLovqYeCl6mMFs3wg==
X-Gm-Gg: AZFdTZdae6tIrthnxdRDluHeQ7hXX74RDdPRalZD63ESpgMTY/kN4zTdpA4/atoZImG
	vOIwbPF3FYjS7acoKbzbf8vNp0m+QtEsgh29I0+l7DEWC2NmC0kruyJMN+B0m/VGhGGvdcB1nF6
	op8kj0xq0u3xCY55NR0mjsPvy4dlZcmVYv7j1kD0XwttfxFgxybe4G0GAN77aWk8s7LJ3eNnHAd
	cw0BGMUDETnEhcHgd2GZF/iyjtiC7QGgv8I/Z4uuOsIfn1aCHwHfof/uq4dgXu8UMRGChtlGxJy
	GX7iJnSgarEQsY8A6EFZxp7huQW77wFRIKUqkoJliOnE5RREBqI7stIliCE9KlBIm5aDP/DdtxS
	STPpMakpDWoE6tH0C1mzhYNctbKx8hdRXljrDIvVFgIgCeyxUaBiiF411hdzbbE7fz76/iIf9UZ
	0eGm0PncrHBKat/y7ZVlNtF8zsYYuN3UnYwPqjua4ou6uRmI9W3GcSeZbO2dk4oEPmhzXlGaOt3
	I1k+zovL8GkSQehVtoQT+lcGoesuMhEqHKBibaO4bcp+GJMWzC7YgPsuXj/ZbJMfl6J1zA2u4yy
	gBhGOXKJO3xVQdAQmv5TcDGFN0loWDy+id2LjcF9UbV3esGCD5xncwBcCJ7YyREzfwMHGpIXwKP
	7mOXWW5rAopR+v/dkUiCGllLdyqGj/M9953oG
X-Received: by 2002:a05:6122:6c0d:b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f047d7b59fmr2393879e0c.19.1796747397242;
        Tue, 08 Dec 2026 08:29:57 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4495581e0c.16.2026.12.08.08.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:29:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:29:52 -0800
Message-Id: <DNFHSL8MPW7S.Z3WNT9XSEWZV@gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Matthias Bertschy" <matthias.bertschy@gmail.com>, "Thorsten Leemhuis"
 <regressions@leemhuis.info>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Mykyta Yatsenko"
 <yatsenko@meta.com>, <linux-trace-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <regressions@lists.linux.dev>
In-Reply-To: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com> <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info> <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 02:26:12PM +0100, Matthias Bertschy wrote:
> I'll report it to the distribution instead.

Pls point them to this revert:
https://lore.kernel.org/all/20260816133101.83109-1-admin@ptr1337.dev/

Alban tested it on v7.1.13.
