Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741854;
	b=S5YjQ4Y+XzjWmIPFAqZ81K+kcl4qw65DNnYuiryoKIj6DXgnr9s9Me+dzsb+MvIYk1tT
	 7hY79cjvEDZAbyJSAN/9DR8llwTnFhZrzTNt3QmStcoFL4PZql3MC7V7zFSDfUF6NvlBQ
	 ktAi1agybGHYymoWfk1hnXJTSk2LmmxHx3k7sg9LVlzYO/NO6fQ3tjitrpMKA1SZcnC1Z
	 uPalWyFHwgZ004umGPwKzEZVXmAN5AslhQD6xVuvCU+fAbsMvCTek2KX81QNRt6loA4YC
	 M/xBFUVeOqrowIWbHmJr18xGzHTe0VIPu+VjjumfgT5/F0SMhR3Fp12p03GlCzozFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v3Ae8YMR2rIJRqZpc4mJAVXordiskj3DazRnzC7CBxo=;
	b=s7R+3dr9d7E65GBy1V2yZCE+1HArO2YiRe5gjVrwlPS/kqvXT0KNbrMXP7awmFaDxNIP
	 oi2Bu5fOVEOQfsjh5J2+AsuSIGfcQNPX3jQ56wEmZedEo5oVj7ryP7JfQ1mHZUmBkxld9
	 cLRbrJBa41rRuDUamERSeMUpTPGXHKeeO7jPzRwhukYmcRbmNOEzGZgngmU0tSHIII5En
	 XO+kZGPfe1Mxs3GErssEqvGyA1SPjYrhw2SmkPW/ObImhsmPJU+2a3Fz1FB1umWZHvF+d
	 ngqbaxgPMllWqyiBgeqVz/aEr+D7Qu59OsQ4sYxMbovfr7Wv6XGtVkYSHFZ23sg6LPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkFpDxQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D786B606A684;
	Tue,  8 Dec 2026 14:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkFpDxQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9FD01F00A04;
	Tue,  8 Dec 2026 14:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741854;
	bh=v3Ae8YMR2rIJRqZpc4mJAVXordiskj3DazRnzC7CBxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OkFpDxQS5OTLAzAFLI7puIorpZv0DMyb9voKc5CEhNh8r0IoGJhN7JQ326zbgLbW2
	 bucM1dTANzf3CKy8nzMH36sWxQPfmFgQveP5dF17HMqmixQlZw5A6J4w6JHOqsq3El
	 7VGHp89p7I9DVoXOhxax/rUXylp4kHaKzRcUkn7s0ArtFN6B3ggOQekGMC6DQHY6SY
	 UdzRr01OG+8zus15FL0+fK5/yAGUnrVeEprGEEk9uAX1bMohNakX0IbsryrHy1rzah
	 JVRnclCrY5XcYMo7iBLEcEuqwID/y9/fA/9r1bm1dCbfGS18Iu4oJOo3asC1AoocO9
	 RAjw4wG8bmx4g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] tools/bootconfig: Report stdout write failures
Date: Tue, 08 Dec 2026 23:57:32 +0900
Message-ID: <undine-1796741852166545366-9bc54e53dd81dc95@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com> <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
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

On Mon,  7 Dec 2026 11:32:48 +0100, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com> wrote:
> The display modes can return success even when their standard output
> cannot be written. A small valid configuration sent to /dev/full shows
> the same false success with compact output, -l and -C. Scripts can then
> treat incomplete output as a usable result.
>
> Flush stdout before returning success from the display path and account
> for errors reported by the stream earlier. Leave successful output
> unchanged. Add regressions for all three display modes.

I think this is too corner case. If this happen, your system is already
full and may cause another issue. To simplify the code, Nak this.

Thanks,

>
> Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> ---
>  tools/bootconfig/main.c             | 10 ++++++++--
>  tools/bootconfig/test-bootconfig.sh | 13 +++++++++++++
>  2 files changed, 21 insertions(+), 2 deletions(-)
>
> diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> index c85e58fcb6b0b7..1a0ac55ba3eaca 100644
> --- a/tools/bootconfig/main.c
> +++ b/tools/bootconfig/main.c
> @@ -560,7 +560,7 @@ int main(int argc, char **argv)
>  	char *apply = NULL;
>  	bool render_cmdline = false;
>  	bool delete = false, list = false;
> -	int opt;
> +	int opt, ret;
>  
>  	while ((opt = getopt(argc, argv, "hda:lC")) != -1) {
>  		switch (opt) {
> @@ -599,5 +599,11 @@ int main(int argc, char **argv)
>  	else if (delete)
>  		return delete_xbc(path);
>  
> -	return show_xbc(path, list, render_cmdline);
> +	ret = show_xbc(path, list, render_cmdline);
> +	if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
> +		pr_err("Failed to write bootconfig output.\n");
> +		return -EIO;
> +	}
> +
> +	return ret;
>  }
> diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
> index a93a40d11d278f..05d88b20a251fc 100755
> --- a/tools/bootconfig/test-bootconfig.sh
> +++ b/tools/bootconfig/test-bootconfig.sh
> @@ -280,6 +280,19 @@ for i in samples/good-* ; do
>  done
>  
>  
> +bootconfig_to_full() {
> +  "$BOOTCONF" "$@" > /dev/full
> +}
> +
> +if [ -c /dev/full ]; then
> +  echo "Report errors writing bootconfig output"
> +  printf "%s\n" "kernel.bootconfig_output_test = on" > "$TEMPCONF"
> +  xfail bootconfig_to_full "$TEMPCONF"
> +  xfail bootconfig_to_full -l "$TEMPCONF"
> +  xfail bootconfig_to_full -C "$TEMPCONF"
> +fi
> +
> +
>  echo
>  echo "=== Summary ==="
>  echo "# of Passed: $(expr $NO - $NG - 1)"
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
