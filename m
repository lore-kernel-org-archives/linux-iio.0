Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461685;
	b=E6RRdvfO2ys8U1P2K27dMKl5/3k+T6v1sSu3NYiQzopCV6JBi+Uqf9gczjzr7QWhmVUe
	 E55h9DyaQZspvgRVqWRD4Lp4fNpHi+xYH/97+aky234iXqz1a1wQ9ti8JMGKPlTqYGpVm
	 +MDd04supKcoGl5+uR7SuOCiBKc2ZTXRTPTS0t2tIB+GydGVZz9Ms1a9IWpdfL32FphA6
	 hlJ0AZG0XQmQZpy2gJ3dVDs8pyZkYnHirRZ8N/Y6j1a8ob9VpunsHYFksRAmUo6QVrMHX
	 PWtScReyq9yvE8VHrg85g8rzcpVsQ4xffhQomgpPWBVq1IzwVaC/Coq0+MaN2XXuR5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sy2zdLz1Hw3WNR6Ba91yTSywk8Rmc4xRxrIH4Cq6Q34=;
	b=GgFY5IWWBANTxPJJCSfyEEKan4LPmLU+tmP4yMO4iqIn9qT5TqGrRrYQ3PXzBI3VgpuP
	 B0Qe8fKKpfa5pzsKp7s7lSz7ebc+pDjxXevOakSUyaH8P5lYIPU1VT/kSkTZJzU1uYT3E
	 KyyFoT27J6SL1vKDJpB4C4GoeUCdNplt/Y3ncuBueyx+RlknJTCOyT80bVjfVKp+X/qZV
	 pSmwkxxMr+I3oIyiwmY1kl62nrP7SB92SpVNkTyqSLEyYXKfAoW7Mcp3dvqJZp90hWYWj
	 Mlel6xda72FlRrz0IxM69M7g7ZCYJzUxjPLubrQltTM8fT5RUH8OawJ6IxEBYxGacpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SADhTpCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E7D606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 12:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SADhTpCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764401F000D9;
	Mon, 28 Dec 2026 12:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461684;
	bh=sy2zdLz1Hw3WNR6Ba91yTSywk8Rmc4xRxrIH4Cq6Q34=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SADhTpCwcNamh+7RaMnMsTDxNl82tshvgzrQMuPJTM4izPM3vvdx3smNATQ9A35ii
	 UdM6EhcaRG05/nNWB64+ZTX/8G6Q4Ue+SSWqdleARbS4bkuxQ8T5KL4iQYsofJoM6T
	 R8tU2/ZjC1SPMfLCe1yFKTSYzzl8X4bcbRnvD0EBEKDwG9mXH93n0QOmCmmfhA6skK
	 4r+rrbPaRJcC9ojJgF9ukqoL2Ld5M2/0foa5JTGprKSZDCeDC8doXww6MjLH1nHzpA
	 +u93LpXQtToq5e5kQkKxEOeb6QSI5Y0VTFh/HiB3dl3fNSHPEH1BbSM7rtSrloC70e
	 w75U8ma/ioL/A==
Date: Mon, 28 Dec 2026 12:41:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Cc: weidongw@illinois.edu, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 linux@analog.com, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: amplifiers: hmc425a: Fix the name of the vcc
 supply
Message-ID: <20261228124116.69ac127a@jic23-hlaptop>
In-Reply-To: <20261223-kbug-l1927-v1-1-65cf674dd65f@illinois.edu>
References: <20261223-kbug-l1927-v1-1-65cf674dd65f@illinois.edu>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 16:07:00 -0600
Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org> wrote:

> From: Weidong Wang <weidongw@illinois.edu>
> 
> hmc425a_probe() requests the regulator as "vcc-supply", so the
> regulator core looks for a "vcc-supply-supply" property. The documented
> vcc-supply is never found and its regulator is never enabled. Request
> the supply as "vcc".
> 
> Found by a static analysis tool.
> 
> Fixes: a76838dfc7b7 ("iio: amplifiers: hmc425a: Add support for HMC425A attenuator")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>
I guess no one using this chip actually has a controllable supply.

Applied to the fixes-togreg-for-7.5 branch that will get rebased on rc1 once
available. Also marked for stable.

Thanks,

Jonathan

> ---
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/amplifiers/hmc425a.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  drivers/iio/amplifiers/hmc425a.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/amplifiers/hmc425a.c b/drivers/iio/amplifiers/hmc425a.c
> index 85bfc8dcc5fb..39b4da82abb8 100644
> --- a/drivers/iio/amplifiers/hmc425a.c
> +++ b/drivers/iio/amplifiers/hmc425a.c
> @@ -377,7 +377,7 @@ static int hmc425a_probe(struct platform_device *pdev)
>  		return -ENODEV;
>  	}
>  
> -	ret = devm_regulator_get_enable(&pdev->dev, "vcc-supply");
> +	ret = devm_regulator_get_enable(&pdev->dev, "vcc");
>  	if (ret)
>  		return ret;
>  
> 
> ---
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0
> change-id: 20261223-kbug-l1927-b03b3527d5c6
> 
> Best regards,
> --  
> Weidong Wang <weidongw@illinois.edu>
> 
> 

