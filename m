Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340072;
	b=2c6Hj8AbaiolJ0qUH67rAAicsBSTjaWhNZ936XhV5hsQhTPL/UotVs64B7BTUIf8+f8U
	 vyCAEHSoPuyEhwHT92xMDpT1cScKG7l5gn9N5yfquVTa95EYmQ02F1NZDVPfijC3VqO4E
	 biWNdQ9fZb2JSnG3R7MI3rC3nx80aM9uwdGZMCQ7Ruk7X6puucL3hHcwOiKRmGf2mS5wK
	 u+Y3eKK1MMQJ9smkArpDMTTXMAk0E61c2OeVVMfubkVeoUCaipmvOuhVfpPEIpvsaG6UX
	 +mz9RDK82FNnhxmaMihX9i5VlVSprwAbTfzYwjgeRtsRoGGhaOmr/ZZU1iij8vjzIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tliJdJjZ1X2LtLNzPo9HyQsNrasTHRIXlrUAM6ZyeQ4=;
	b=qQXNtLVuO4VCH/IpMla7b8/8EN0DBcaHC09dIdUoGMp8m/ybHwomrD9+MUj7InRPsnGt
	 kJZJ8J3bIMa3yAKKmZPrqiBGJVHqT6tgzhVJQNphK9FNt1t8qk42dugzcKhSTRU0tp+6x
	 pagY05jKVXQV+HPphK4UpE8X9a8RYbswk2kxbllOQitg1z3EqGyKf8gWvD1m4USM6uj2V
	 S2NcKQw8OAR+hkatcY6lrg5EBsXFDwW8ilWQHCkGTpsJ5k9xY57Bgv6A4tUdVrGsqT5cj
	 ceyqnwBMZjJj+7c9U9xghLWY+DamtNotXjrjiLkaMb8AQebaUI6CblLqxfMQ2YGT9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2Dt+Dys;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D18C606A31A;
	Sun, 27 Dec 2026 02:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2Dt+Dys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060781F000D9;
	Sun, 27 Dec 2026 02:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798340072;
	bh=tliJdJjZ1X2LtLNzPo9HyQsNrasTHRIXlrUAM6ZyeQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2Dt+DysUDY/bGoxL5f20NXdUzx46/fNL0nqhUn1dn7TSahB6rkdLO6bJInnXa7yl
	 AvxOydejGNrjtI/E0GjyqhWFiHofUeM2/K8iov1/kqr99hz/oo1whM9zmHPGF+pdfr
	 QZ9RRnLplKpWd6Cl/cWUsulGJxlKnqztwsohuLCcLPnZmjGYJxQW1ZyeQbG5vHlilS
	 fK1PuouJ/IX24DZz4xWYkReFcS2ZEnaT7OsS0xr4ah3sNOoSBbL7ZUFekr0T3ZvtOv
	 TRRZdmv41FIPe7zHGk0Km/uG/fdazNSbenGzfstYBsholGdCx94lZ84rgeR8Voee3q
	 RfHtlFQdESUvA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: bootconfig: Track the output length without advancing a NULL pointer
Date: Sun, 27 Dec 2026 11:54:29 +0900
Message-ID: <undine-1798340069246628021-d43fe5464d115855@undined.local>
X-Mailer: UndineD 0.1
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Thu, 24 Dec 2026 12:20:17 +0000, Qijun Xie <xqjun0315@gmail.com> wrote:
> proc_boot_config_init() calls copy_xbc_key_value_list(NULL, 0) to
> measure the text for /proc/bootconfig. The formatter advances dst by
> each snprintf() return value and subtracts pointers to recover the
> length, even though the sizing pass has no destination buffer.
> 
> Count bytes separately, as xbc_snprint_cmdline_filter() does. Only
> form a pointer into the destination while space remains. Otherwise
> use snprintf(NULL, 0, ...) to keep counting.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

This looks good to me. Let me pick it with:

Fixes: c1a3c36017d4 ("proc: bootconfig: Add /proc/bootconfig to show boot config list")

as you said.

Thanks!

> ---
> Booted x86-64 QEMU before and after the change with no bootconfig,
> mixed values, a large subtree and an init argument. /proc/bootconfig
> matched the expected output byte for byte in each case. A host harness
> also checked the required length and truncated output for 170 buffer
> size and bootloader comment combinations.
> 
>  fs/proc/bootconfig.c | 27 ++++++++++++++++-----------
>  1 file changed, 16 insertions(+), 11 deletions(-)
> 
> diff --git a/fs/proc/bootconfig.c b/fs/proc/bootconfig.c
> index 87dcaae32..673eb15c6 100644
> --- a/fs/proc/bootconfig.c
> +++ b/fs/proc/bootconfig.c
> @@ -26,8 +26,9 @@ static int boot_config_proc_show(struct seq_file *m, void *v)
>  static int __init copy_xbc_key_value_list(char *dst, size_t size)
>  {
>  	struct xbc_node *leaf, *vnode;
> -	char *key, *end = dst + size;
> +	char *key;
>  	const char *val;
> +	size_t len = 0;
>  	char q;
>  	int ret = 0;
>  
> @@ -39,10 +40,11 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
>  		ret = xbc_node_compose_key(leaf, key, XBC_KEYLEN_MAX);
>  		if (ret < 0)
>  			break;
> -		ret = snprintf(dst, rest(dst, end), "%s = ", key);
> +		ret = snprintf(dst && len < size ? dst + len : NULL,
> +			       rest(len, size), "%s = ", key);
>  		if (ret < 0)
>  			break;
> -		dst += ret;
> +		len += ret;
>  		vnode = xbc_node_get_child(leaf);
>  		if (vnode) {
>  			xbc_array_for_each_value(vnode, val) {
> @@ -50,29 +52,32 @@ static int __init copy_xbc_key_value_list(char *dst, size_t size)
>  					q = '\'';
>  				else
>  					q = '"';
> -				ret = snprintf(dst, rest(dst, end), "%c%s%c%s",
> -					q, val, q, xbc_node_is_array(vnode) ? ", " : "\n");
> +				ret = snprintf(dst && len < size ? dst + len : NULL,
> +					       rest(len, size), "%c%s%c%s", q, val, q,
> +					       xbc_node_is_array(vnode) ? ", " : "\n");
>  				if (ret < 0)
>  					goto out;
> -				dst += ret;
> +				len += ret;
>  			}
>  		} else {
> -			ret = snprintf(dst, rest(dst, end), "\"\"\n");
> +			ret = snprintf(dst && len < size ? dst + len : NULL,
> +				       rest(len, size), "\"\"\n");
>  			if (ret < 0)
>  				break;
> -			dst += ret;
> +			len += ret;
>  		}
>  	}
>  	if (cmdline_has_extra_options() && ret >= 0 && boot_command_line[0]) {
> -		ret = snprintf(dst, rest(dst, end), "# Parameters from bootloader:\n# %s\n",
> +		ret = snprintf(dst && len < size ? dst + len : NULL,
> +			       rest(len, size), "# Parameters from bootloader:\n# %s\n",
>  			       boot_command_line);
>  		if (ret > 0)
> -			dst += ret;
> +			len += ret;
>  	}
>  out:
>  	kfree(key);
>  
> -	return ret < 0 ? ret : dst - (end - size);
> +	return ret < 0 ? ret : (int)len;
>  }
>  
>  static int __init proc_boot_config_init(void)
> -- 
> 2.47.3
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
