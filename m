Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597144;
	b=P3KOo9dFKVFlpKhvnCKrXF0Agk570Nht6JlojI0Lal0ndJ7x5iIyE/y7JuKP/jvUaEf4
	 zTp4iEEgZSXZjVbdXzraxVQD76dR8zFycvot9LdesXqsk8yDbmegihBgDzfh52hfGHzkP
	 3huGo4TyXZxrXpmBIYPk62jL0FHhPV5rAssf4Pfu1EdKDZEWgi87t0C0ccqpw3pwRJy3o
	 4WYMwEaNcoe4aH9pcepKD5LZbPVeqZZKawgI4cmKx8cd6rKzlSRe/Z6rZxzVEK6Iv1KWF
	 U4oJJOf0BhV1Tz/VcK9ZAAtlzo9W5d4wBCUF2aRd1klOWiBYDwapNC9ih8jDxGh+UMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597144;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YmBDV/vSvtmTNLPfHK1XdXE4clk8Mvmbf+acdqrx9kY=;
	b=SqlwNMEh6uYj1G5z30QfZ/5BxdpWchvip1dhNtyjbCX14qJkRvQntNI0Eb0Mnbqq/uIY
	 E+VAk0MCUAQr5+2VBzfaCiJ/7R17qJsWifnrv3gN5oKdKbaqpR4LdMdmplMpI6scr5M38
	 OOYRhQBPNUhPIAcEw6sCrzytB22VnsVFkD2sJUzzLAw3LhM2ML8n/MavwasEMfzaLFlBj
	 01cg7N46rQ+34lwtgcpculesHNdiq7OX43arnYi+qesJiWeaa4wQbQRsPk+LMTKUEJmsQ
	 nayekbW+ejaLV6GswnqmrqNtLa8DOAjnQoU3fu+WL23pqmf9wcZ4OX8qw6o0tN9h05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwApuNVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22623606A31F;
	Sun,  6 Dec 2026 22:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwApuNVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F201F0092B;
	Sun,  6 Dec 2026 22:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597143;
	bh=YmBDV/vSvtmTNLPfHK1XdXE4clk8Mvmbf+acdqrx9kY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nwApuNVydNJCBWo6CNvAeixqxr/RJMDzG84XhnS6CvGZnwKQUqKyL0dBdMu/4HeMI
	 esdx3SAzLgYQUpIiDBix8aR+ovQNMU7OMRQ/WVBEVh8DJRYZzZyyljr7O5mb8zRkC4
	 R94VG9vhGnrztKQejNtfSYhohJ+ojNndWo1zEurKy8uHXqvxt2VppbRJbpEn/2TUCc
	 r/U4mF8mePTTDIEKXod9Ts6jVGzklAVnyzBkxx25u9Kk3GuqrBajWlqdtjYINjxUQw
	 tk0zh22Ueuu8Wl9nEwECZ2ZWgJIwA4jerwmVmmOby08s1/nt5CvDPIZrRqwrSLj7Ey
	 5AZaWVEXZJxVw==
Date: Sun, 6 Dec 2026 22:45:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-iio@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume
 failure
Message-ID: <20261206224538.69e46b41@jic23-hlaptop>
In-Reply-To: <20261204111238.425-1-akshatrawat095@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Fri,  4 Dec 2026 11:12:37 +0000
Akshat Rawat <akshatrawat095@gmail.com> wrote:

> In rockchip_saradc_resume(), info->vref is enabled before preparing and
> enabling info->pclk and info->clk. If enabling either clock fails, the
> error paths return without disabling info->vref, leaving its enable
> count unbalanced.
> 
> Add an error unwind path to disable info->pclk (when enabling info->clk
> fails) and info->vref, matching rockchip_saradc_suspend().
> 
> Fixes: 44d6f2ef94f9 ("iio: adc: add driver for Rockchip saradc")
> Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
Applied to the testing branch of iio.git, so lined up for next merge window.

Thanks,

Jonathan

> ---
> 
> Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
> CONFIG_PM_SLEEP=y and CONFIG_PM=n; not tested on hardware.
> 
>  drivers/iio/adc/rockchip_saradc.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
> index 5c45fae11890..f2f901017359 100644
> --- a/drivers/iio/adc/rockchip_saradc.c
> +++ b/drivers/iio/adc/rockchip_saradc.c
> @@ -613,12 +613,18 @@ static int rockchip_saradc_resume(struct device *dev)
>  
>  	ret = clk_prepare_enable(info->pclk);
>  	if (ret)
> -		return ret;
> +		goto err_disable_vref;
>  
>  	ret = clk_prepare_enable(info->clk);
>  	if (ret)
> -		clk_disable_unprepare(info->pclk);
> +		goto err_disable_pclk;
> +
> +	return 0;
>  
> +err_disable_pclk:
> +	clk_disable_unprepare(info->pclk);
> +err_disable_vref:
> +	regulator_disable(info->vref);
>  	return ret;
>  }
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

