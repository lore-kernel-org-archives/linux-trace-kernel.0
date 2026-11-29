Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915648;
	b=QSVEsXBcpIY/YEfYF3/4pk8GB7na2om9fsxjHxrouHmFFHMqeahOrrChQVK745luEuj7
	 Lw89K+hd7hZ+3bRLJ0v8GJ2NVHqmF8UModgREEPgaLGRzTXbE2tA/dnEKtx4faqQsJ2Cy
	 2MdMy7XOGu8rwifDToAL2IJAJDYgMVcI8OeSoldoo3d3oNhY1StQI+TWKvUKvyU9LFQCG
	 CHtVn8nIdJ08+pTkI/yvxjXEu7cycRdRCZDhTwEER3Plz1kmGNCvnmToPzVgk5Oi5PIld
	 kxvTEFAZRb2+6a72MyUl8LbFSicSRn7gseExHqspVb6LH2UaO745PhvMiEAFdcfxBMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YA8Nyj54rHvynpKmws0vQMhyhSHDjv9diwmK7lyD0I4=;
	b=jLQ0Us+mOhoO7w2FRm0AaE6ZdOqCWqMGtedc5xD+x+21B9oKl3GriWbPJyWMYQ7YcSV9
	 cZ4oUnL4FpM+i7RHeg3U8IIKy1iBfwSozCKfbTGiyoD+aGnzJR+AT2s55Bdx0Iz1mm7JI
	 ahJLrd1t7tlTUFN4iuKOMYyFK93wJIQI+pdSXUSSfN8ymklUJoGtwRMqk7BcOCJ1jaW/x
	 rkRF4c/IMC5M7gtw0eYFhGRRB1RoaddBNpPHodOUXp9zzgGp7ZUP8QsYstS2E8RFEkpj4
	 ahiplrmuc40RNWeV+2mEWpEQvLKAMvwQlUfb1dGUmrfqBRWvxDfYbRMREdAgzE+uyMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSNhpqwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EE4606A31C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSNhpqwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24A01F000C1;
	Sun, 29 Nov 2026 01:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795915647;
	bh=YA8Nyj54rHvynpKmws0vQMhyhSHDjv9diwmK7lyD0I4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hSNhpqwT+OyuI9i+QSADxbbymEuQvph+NXBjfiQRpIglL/GruX2e0LvjuteV4WbmK
	 OWR3bAgRCKHo7HZ2iAY0qkMBMdDlzBpu2aAyKwR9ROOCKw0w2XS4iulxoV59IEmuB1
	 PPw5RXz6LCP4u5If9S2ImBUL4eeRXWb4gKX2NrVe3R6+9edYFifCNLR7faRTkYzS4J
	 09zVebUp+jUnmZ0Wh6GiqseOoBt826HMdU/7Ccm+RZaMKAAszskOAT/cH/ISh2KI6I
	 W1urrpUexQAeBi/vSiu1yEr0NAXSkazG5QeVICFdxzJ97zYuZm43BAIAOO+FmOyO2r
	 9I13yiiNtRI+w==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/5] bootconfig: Support stacked initrd bootconfigs and bootconfig= selection
Date: Sun, 29 Nov 2026 10:27:25 +0900
Message-ID: <undine-1795915645141636860-ed8799513495e0ee@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-237682@kernel.org>
References: <20261127144614.61194-1-mhiramat@kernel.org> <20261127144614.61194-3-mhiramat@kernel.org> <sashiko-outbox-237682@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 15:11:05 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> 
> [Severity: Low]
> Can this blame an earlier bootconfig block when a later overlay leaves a
> brace unclosed on an existing key?

It seems that the same as the comment in the previous patch 1.

> > diff --git a/lib/bootconfig.c b/lib/bootconfig.c
> > index fe27e72c9ee54..44177b7c08660 100644
> > --- a/lib/bootconfig.c
> > +++ b/lib/bootconfig.c
> > @@ -115,33 +115,54 @@ bool __init xbc_embedded_cmdline_applied(void)
> >  }
> >  #endif	/* CONFIG_CMDLINE_FROM_BOOTCONFIG */
> >  
> > -/* parse_args() callback: flag when the "bootconfig" parameter is present. */
> > -static int __init bootconfig_optin(char *param, char *val,
> > -				   const char *unused, void *arg)
> > +struct xbc_cmdline_select_ctx {
> > +	struct xbc_config *cfgs;
> > +	int count;
> > +	bool seen;
> > +	bool active;
> > +	bool warn;
> > +};
> > +
> > +/* parse_args() callback: track opt-in and update enabled bootconfig entries. */
> > +static int __init xbc_cmdline_select_cb(char *param, char *val,
> > +					const char *unused, void *arg)
> >  {
> > -	if (!strcmp(param, "bootconfig"))
> > -		*(bool *)arg = true;
> > +	struct xbc_cmdline_select_ctx *ctx = arg;
> > +
> > +	if (strcmp(param, "bootconfig"))
> > +		return 0;
> > +
> > +	if (!val) {
> > +		ctx->active = true;
> > +	} else if (*val == '\0') {
> > +		ctx->active = false;
> > +	} else if (*val == '+') {
> > +		if (!ctx->seen || val[1] != '\0')
> > +			ctx->active = true;
> > +	} else {
> > +		ctx->active = true;
> > +	}
> > +
> > +	if (ctx->cfgs)
> > +		__xbc_enable_configs(ctx->cfgs, ctx->count, val,
> > +				     &ctx->seen, ctx->warn);
> > +	else
> > +		ctx->seen = true;
> > +
> >  	return 0;
> >  }
> [ ... ]
> > +bool __init bootconfig_cmdline_requested(const char *boot_cmdline, int *end_offset)
> > +{
> > +	struct xbc_config emb = { .name = "", .name_len = 0, .enabled = false };
> > +	const char *data;
> > +	size_t size;
> > +	bool active;
> > +
> > +	data = xbc_get_embedded_bootconfig(&size);
> > +	if (data && xbc_parse_id_header(data, size, &emb) < 0) {
> > +		emb.name = "";
> > +		emb.name_len = 0;
> > +	}
> > +
> > +	active = xbc_parse_cmdline_bootconfig(boot_cmdline, &emb, 1,
> > +					      end_offset, false);
> > +	if (IS_ENABLED(CONFIG_BOOT_CONFIG_FORCE) && !active)
> > +		return true;
> > +
> > +	return active && emb.enabled;
> > +}
> 
> [Severity: Medium]
> Does an unmatched bootconfig=<sel> parameter bypass
> CONFIG_BOOT_CONFIG_FORCE=y instead of falling back to index 0?

Good catch!

> xbc_cmdline_select_cb() sets ctx->active = true for any non-empty val even
> when __xbc_enable_configs() finds no matching entry and leaves every
> cfgs[i].enabled set to false.  Because active (and bootconfig_found in
> setup_boot_config()) is true while no config is enabled, the
> CONFIG_BOOT_CONFIG_FORCE fallback (!active / !bootconfig_found) is skipped
> in both bootconfig_cmdline_requested() and setup_boot_config(), so no
> bootconfig is applied at all.

Hmm, we need to check all cfgs[i].enabled at first and if no one is
enabled and IS_ENABLED(CONFIG_BOOT_CONFIG_FORCE) then fallback to
enable the first one.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
