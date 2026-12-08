Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741967;
	b=zrHeekGAWHTkyj+UDS8L44RQqlfMA1WwMLyOO3qDgXvTImVOF27We8NWCA4xHP25y4xu
	 9JS5enVERyUGwJ0/84SaOivb7WBM7c0y9nvCA5sfn6lWDmzuOpXLDjxuU206ghONpzKqU
	 9bFlm2IHFqTHIoqugKbM6qv+XLL1h26xlE8KrOmi4joZTxM7bX9CHN9QaauRJRQtLzilG
	 SFbkSTfTBFRtYT16W3eKh3tLe40unBRaTysxFOOedJrNOv5lujLHkOBlYg3LiviCPjqMA
	 ZIbTHPQSz08YvQJx+kAuz0m2frlT1WVS9zcjwdwOjNQnKeTxi9hG7UKhZL68ZUsarUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=veeoEtht0U8Zgg6FP5JIxTquffTCY2P39Vs0+9xJuJo=;
	b=HybYBniT1RDVawDG+WigobszuaKGiYRz6auSk5uJTsW0JnyhFO2yPp9Jf4fnNc9AxxC+
	 DyVTh4qvsFttBe3HD7gczXlKiNqzSSdVwYTo4Z8u9QYvc1y4xouUDMcbdj6DHS4TdGjuz
	 NZI7WBeZ0I07yC1gUHyAT9MqstSzK/p+AEie2+aRlVj/6tlYzm4ZjLyL21oe1BfYujIyf
	 zZIK7WIk2ZukAbiX9FTCM7Eb/8UJ3KvTyGFe44/TAz+5lC8y53539BVdOkx8sdhDqTN74
	 7VvuM9SoOpGQXXscHPTkST/2O2jaY85CYeGwGhYgac+5IfMFS84zSdiC85edtd3zw9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7Q5l03o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3284A606A31D;
	Tue,  8 Dec 2026 14:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7Q5l03o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59F51F0092B;
	Tue,  8 Dec 2026 14:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741966;
	bh=veeoEtht0U8Zgg6FP5JIxTquffTCY2P39Vs0+9xJuJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7Q5l03o08jr3FsVN0JT5qfchVlzJ3aK23nzMACLMgBNzpjoOBZMofwEZTKmB7ddl
	 wSgBNRq3osa3SLrk6zBLywteJBUSYxdxO5zzBwFqaEoRozcnFU/U5Ze7wo2CQ1DgZC
	 u7z9S1iA5bweIltXkso1onzud6ghX7WthduavNYhTo9qk81paQ+MdWezSsFtXWlql5
	 swaPwGEbPC2vnQG8NGJf6ahSBbWPDm81FqG0tO+jaJsRcAnxrJ1HvWqfmdGEWHftfO
	 9X96qSujT6KBziWw79j3c36GQ7UY9Y9kQ/qRaIl/vLVKT9y4vFQbcEv4LZrPnZuO/7
	 0aE4upDwgnwBg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] tools/bootconfig: Return success for -h
Date: Tue, 08 Dec 2026 23:59:24 +0900
Message-ID: <undine-1796741964365578949-89ac709a399787cc@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com> <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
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

On Mon,  7 Dec 2026 11:32:49 +0100, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com> wrote:
> An explicit request for help prints the usage text and exits with the
> same failure status as an invalid command. Shell scripts that check
> whether bootconfig supports -h therefore report a failure after it
> prints help successfully.
>
> Advertise -h in the usage text and return success when the output is
> written. Share the stdout check with the display modes so -h also
> returns failure if stdout rejects the help text. Keep the existing
> failure status for invocation errors.
>
> Test a successful help request, a missing operand and a help request
> redirected to /dev/full.
>

Also, NAK. I think this is over-engineering.

Thanks,

> Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> ---
>  tools/bootconfig/main.c             | 21 ++++++++++++++++-----
>  tools/bootconfig/test-bootconfig.sh |  5 +++++
>  2 files changed, 21 insertions(+), 5 deletions(-)
>
> diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> index 1a0ac55ba3eaca..4f736934805ce3 100644
> --- a/tools/bootconfig/main.c
> +++ b/tools/bootconfig/main.c
> @@ -538,12 +538,23 @@ out_rollback:
>  	goto out;
>  }
>  
> +static int flush_stdout(void)
> +{
> +	if (fflush(stdout) == EOF || ferror(stdout)) {
> +		pr_err("Failed to write bootconfig output.\n");
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
>  static int usage(void)
>  {
>  	printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
>  		"Or     bootconfig <CONFIG>\n"
>  		" Apply, delete or show boot config to initrd.\n"
>  		" Options:\n"
> +		"\t\t-h : Show this help\n"
>  		"		-a <config>: Apply boot config to initrd\n"
>  		"		-d : Delete boot config file from initrd\n"
>  		"		-l : list boot config in initrd or file\n"
> @@ -577,6 +588,8 @@ int main(int argc, char **argv)
>  			render_cmdline = true;
>  			break;
>  		case 'h':
> +			usage();
> +			return flush_stdout();
>  		default:
>  			return usage();
>  		}
> @@ -600,10 +613,8 @@ int main(int argc, char **argv)
>  		return delete_xbc(path);
>  
>  	ret = show_xbc(path, list, render_cmdline);
> -	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
> -		pr_err("Failed to write bootconfig output.\n");
> -		return -EIO;
> -	}
> +	if (ret)
> +		return ret;
>  
> -	return ret;
> +	return flush_stdout();
>  }
> diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
> index 05d88b20a251fc..262a379742219d 100755
> --- a/tools/bootconfig/test-bootconfig.sh
> +++ b/tools/bootconfig/test-bootconfig.sh
> @@ -41,6 +41,10 @@ xfail() { # fail test command
>    NO=$((NO + 1))
>  }
>  
> +echo "Help command test"
> +xpass $BOOTCONF -h
> +xfail $BOOTCONF
> +
>  echo "Basic command test"
>  xpass $BOOTCONF $INITRD
>  
> @@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
>    xfail bootconfig_to_full "$TEMPCONF"
>    xfail bootconfig_to_full -l "$TEMPCONF"
>    xfail bootconfig_to_full -C "$TEMPCONF"
> +  xfail bootconfig_to_full -h
>  fi
>  
>  
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
