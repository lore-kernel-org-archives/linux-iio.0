Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476694;
	b=iNOlD2DMFlmUzttVSu2wm6T5r5seq/B7vgx8q5EGFilWsYqynoI3M5Dmcpf/Q8+b0+bg
	 sku79qz1nVA0BUZ549VYTkMhpwOAqEqdLm1voRnXpTeHB4AjKjr8/BlqmMAez1OF+ZDfn
	 Lejpkw3kiAcZ7Zj12QCFXDhpj5Byj4vx0O2d9UqEmzcQ6BdSvC9jRWrWLLAExBFt6/2ZG
	 6vPbDplJBpMlC2UM3iKbUv3kZ9bsgCvvB/Hdy0aaEIlIsSl0GpLM2xc0awSfV/xYuR1aY
	 P0DHXzhX831Am8Xyd42SOXt0alXOt7vTfFc53bWlxq+Xg+5shcYzZZfBKtpfeliwiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=woLMu67noKFRLRsKLM5bCd7TztAjpKO92wM0c9VeNcw=;
	b=Ur/SypjzO6AEsymkKPhE58you8FJfBtJD48L4c0BBJaGhO2CMnk0iqPxUYc/A0x0+jCk
	 z+afIPU5XaExP351ykqsHE+rg7/QmfLIJxCPlhiJui/Bf4kV+sqQ0wW705MJVjPvqH0DI
	 6UYi4L/19hc6Rp0t8ms3uxz04U2Y/lnXZIuSSE6qEvAMbUTiy9rkKy2o/78JodLf3AefD
	 LnG2rMP2hE7FvKJREUvX4udjWEhKICCpIJN3b7Zk9r8shs7eCRhNdta6N11QPYclJq3Yv
	 oZYzxSsimqik10PFpxEH9kZbaHxZ+4qcV6CdFqTTm0CDO200vhVWL3Qs3MARuwdMv7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/Fx8zKG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA214606A31F;
	Mon, 28 Dec 2026 16:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/Fx8zKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE161F000D9;
	Mon, 28 Dec 2026 16:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476694;
	bh=woLMu67noKFRLRsKLM5bCd7TztAjpKO92wM0c9VeNcw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=D/Fx8zKGtKjALdirl6F925SH5fbD6sPMe01u5k1B98eMteXeNAJczOn2EoXwQt0Rp
	 4jWmmD4hjEUGNFomlmrTSDPa+ozxFIhZmF0Z7eBFCRQOGfHa4N9mDsju66Y38/r6ed
	 wjwCx37XxqZwfozK1AK7BdcfqkSnhPJaUZPvQcXIGi+2eiGdO0eSFavgPr+oquf7nr
	 0jqqjzQQMFoOcrxYDD8tQYV40ZR0TaxpU3sCujhHjcAMnqzYL7+DE+bwFiYxbSwiEl
	 LXMSEKRb8Og4glashqHx5xoicv8AUPgCDgjr1CqI/FZ3itD3TO7//47xgNv4Dh0gJh
	 TanBWwH5IOC/g==
Date: Mon, 28 Dec 2026 16:51:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Ram Jhydell Balala via B4 Relay
 <devnull+rjbalala.thefrontier.gmail.com@kernel.org>
Cc: rjbalala.thefrontier@gmail.com, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: iio: frequency: ad9834: remove unnecessary
 else after return
Message-ID: <20261228165125.1696d73d@jic23-hlaptop>
In-Reply-To: <20261226-my-iio-work-v1-1-cbf7efbe0d56@gmail.com>
References: <20261226-my-iio-work-v1-1-cbf7efbe0d56@gmail.com>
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

On Sat, 26 Dec 2026 15:21:22 +0800
Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org> wrote:

> From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
> 
> Remove a redundant else branch after returning -EINVAL when
> configuring the triangle wave mode, and unify the common AD9834_MODE
> bit assignment. This fixes a checkpatch.pl warning and simplifies
> control flow without changing any behavior.
> 
> Signed-off-by: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Given the flow in question, I'm not sure it adds a massive amount, but it doesn't
harm things either so fair enough.

Applied to the testing branch of iio.git.

Thanks,

Jonathan

> ---
>  drivers/staging/iio/frequency/ad9834.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/staging/iio/frequency/ad9834.c b/drivers/staging/iio/frequency/ad9834.c
> index 9cb1fcbcb1ba..b681c0884523 100644
> --- a/drivers/staging/iio/frequency/ad9834.c
> +++ b/drivers/staging/iio/frequency/ad9834.c
> @@ -259,14 +259,12 @@ static ssize_t ad9834_store_wavetype(struct device *dev,
>  			if (is_ad9833_7)
>  				st->control &= ~AD9834_OPBITEN;
>  		} else if (sysfs_streq(buf, "triangle")) {
> -			if (is_ad9833_7) {
> +			if (is_ad9833_7)
>  				st->control &= ~AD9834_OPBITEN;
> -				st->control |= AD9834_MODE;
> -			} else if (st->control & AD9834_OPBITEN) {
> +			else if (st->control & AD9834_OPBITEN)
>  				return -EINVAL;	/* AD9834 reserved mode */
> -			} else {
> -				st->control |= AD9834_MODE;
> -			}
> +
> +			st->control |= AD9834_MODE;
>  		} else if (is_ad9833_7 && sysfs_streq(buf, "square")) {
>  			st->control &= ~AD9834_MODE;
>  			st->control |= AD9834_OPBITEN;
> 
> ---
> base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
> change-id: 20261226-my-iio-work-3e4795219ccd
> 
> Best regards,

