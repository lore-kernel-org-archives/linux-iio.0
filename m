Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474638;
	b=EIcIHzOw3K86ylSAcgb3sT14b+iCNwBJEzEszSGgrbKO7v/VH5f5qzaigpmkXBojqyGb
	 nnDhsLh2M4IVNc1dD/Kl0u7ENozxA0b3D+tu2l3/m8AitOOtdUw70b5jQAx6GhgCwyfSG
	 FQflqbWt6RLeYRHpW7jBqWjB+C62vXVBVjLjxWOkVxo1HLDyZEzZHrGE5rbeBqpAS7ups
	 Ky9n8WIuo3zjUvlbni9s2oDwtaXxP6UoDr5XwK5Pfr/dfHejoMQ8EkG4Rz3bEnYBmhQ70
	 +VbgKIle1ejFQPdlppJqaP8fnmtGmIVQU5MoaBk671s2Bj3mp4dJzZucJ2MSyMzStLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AHj+2RjXqEm4MwqcCieXK77uSXavG9fgcU1DWaz735w=;
	b=qqJE7ETRG0UnzHXrTeHbfDgNM5A/udJjEDNAOyQrqVwzw6BKLX/N7MGkGyB+bk92ftIB
	 dt1Fyfzsdx8bbpAdCoWpc0xfnNkop0J+hjEW/fqdrCMJ8LUM1T8IgEBfiJYtmEOx4/VQ5
	 br9XJAdx+5JGg77fwpUN9Pg4M+Yroa+TqYvxz5eWzvBFubRHUtl/Co+pGU8TrT3QZ3Bm+
	 vHAM6Pl9xTy7vusRsDc97GRMfQaq0OJjX+h4XLs8En/KDK0yy3PZZdH/+EC/PzP4gKR2R
	 aH+MpNIezm/EdooYn20w9tZS8XcUzBQWISdKWpHXSZ0VNgoCNX2KqGp/WV6iSWwelOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK7kCiBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06735606A68A
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 16:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK7kCiBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE21B1F000DC;
	Mon, 28 Dec 2026 16:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474637;
	bh=AHj+2RjXqEm4MwqcCieXK77uSXavG9fgcU1DWaz735w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZK7kCiBghRROBhs/0F2ytJnVmC4Wj7YzVtiI63m2ZH5IdMoAkxQwRX24zY66mLc/f
	 MS7dgxSTtoALdZLLmHfaFfllzVz59OCM47l8J1qTq+Tan7TZUYyDFEGW5s6qWz75Cr
	 YtyY2XVJn4UHxVKsC1+G/Xgzb7xx3CtC2z8ducQH5wTZLnrR0PA1JzisvwgEpn+0P4
	 B0bCcaFyvTPPDJDmNJiISNbVi9IieI7yOWnnh4ShT/+gu/Sq6CmUd5YgeKxt09BelM
	 q/BX5zCtR62v4LdJHF87HTemW+Sls5VbR4Gf9CeusdiRgMzLPltcTki4H0gFxt+UuW
	 VRfQ3Aq2P2hWg==
Date: Mon, 28 Dec 2026 16:17:12 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Frank Li <Frank.Li@nxp.com
Subject: Re: [PATCH] iio: adc: nxp-sar-adc: Don't return old data when
 interrupted
Message-ID: <20261228161712.41971ac0@jic23-hlaptop>
In-Reply-To: <20261226170022.3020-1-sinha.aryan03@gmail.com>
References: <20261226170022.3020-1-sinha.aryan03@gmail.com>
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

On Sat, 26 Dec 2026 22:29:36 +0530
Aryan Sinha <sinha.aryan03@gmail.com> wrote:

> the function wait_for_completion_interruptible_timeout() returns -ERESTARTSYS 
> when a signal arrives, but only the timeout is checked in it. The raw read then
> succeeds and gives the value of an earlier conversion and also maybe even from
> another channel.
> 
> Hence Return the error in that case and fix it.
> 
> Fixes: 4434072a893e ("iio: adc: Add the NXP SAR ADC support for the s32g2/3 platforms")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>

+CC Daniel and Frank.

Seems straight forward though so I'll apply it now, but note this is to the
temporary iio-fixes-for-7.5 branch that I'll rebase on rc1 so there is time
for more feedback.

Thanks,

Jonathan



> ---
>  drivers/iio/adc/nxp-sar-adc.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/nxp-sar-adc.c b/drivers/iio/adc/nxp-sar-adc.c
> index 82d8d921b..7d7bf46fa 100644
> --- a/drivers/iio/adc/nxp-sar-adc.c
> +++ b/drivers/iio/adc/nxp-sar-adc.c
> @@ -493,6 +493,7 @@ static int nxp_sar_adc_start_conversion(struct nxp_sar_adc *info, bool raw)
>  
>  static int nxp_sar_adc_read_channel(struct nxp_sar_adc *info, int channel)
>  {
> +	long time_left;
>  	int ret;
>  
>  	info->current_channel = channel;
> @@ -505,9 +506,12 @@ static int nxp_sar_adc_read_channel(struct nxp_sar_adc *info, int channel)
>  	if (ret < 0)
>  		goto out_disable;
>  
> -	if (!wait_for_completion_interruptible_timeout(&info->completion,
> -						       NXP_SAR_ADC_CONV_TIMEOUT))
> +	time_left = wait_for_completion_interruptible_timeout(&info->completion,
> +							      NXP_SAR_ADC_CONV_TIMEOUT);
> +	if (!time_left)
>  		ret = -ETIMEDOUT;
> +	else if (time_left < 0)
> +		ret = time_left;
>  
>  	nxp_sar_adc_stop_conversion(info);
>  

