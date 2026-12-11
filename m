Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981629;
	b=TzckwT21fIfZutYSp32svgLJB0UpVJ4xwJHA1VwzsAPmccguLf+uZYlAe3F8Hp4Bj/Bg
	 iEE0fP/BGK8lf/wZdSOq3UsyQg3kuOKJL1MVNQjrJFyW16Dp+h0V34ihDDwW0mQjkL9j6
	 TKZQDaK3bLDxEkUwCkxsBkRyatQjhwxAc2XLrX+UE8GOiEz13HcXLrGCk/qEY9fz4aPrz
	 eRSqBHJXKUnL9PDsVDZp38GWk7+s06zIvq6krvmCzTC+4dM52Sjj7Z0wpL8uKvoZExLHo
	 yiLC3FOM3/2W3+wQb3Gm+KHfI3gyvCCE2BJxSufsRUNm2dLvnZ28coPAZcWiTb7G7pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981629;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lVkbTUHvGDd+OZg5E9xegqweB2/1Swc3LNSToWvg+Jw=;
	b=zrCvyTceoLM7ycR5urG5PSTisInDl6kAC+FZ/+6PuuaQ7F5VuNag62Klj62CXMW6ixs0
	 3i3bEzAtLT88K8tfzQ/c3ENazc26CUOU7nhP4PvMHRZ2z6ewDiUr9Opv2ptoaaOrDDeR7
	 H6uBj1DPA3mHUu4uD+jSNCqBpP3eC7SGoxqAlDSdBu8tIVY96EyubOY3zZR0K5Oh0hZId
	 s2fxJX3CsRdmckDgYkdPfwM8kg5TNISwOIb2yzvpF5NK3DlxC+8jXFqdkMJoH0w9BiavH
	 2tVIk2bxH2nqII02t5JfEfoQbVBs01YnZBzn+sKJK3vNLMGhkLsMcmAnttpUE/S6b/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B33jJYvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6591606A329
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B33jJYvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B601F0093B;
	Fri, 11 Dec 2026 09:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981629;
	bh=lVkbTUHvGDd+OZg5E9xegqweB2/1Swc3LNSToWvg+Jw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B33jJYvrk4rocrRqoQ08u3PVMlT1wVu13s+bfLoRNGisOZv4TUnbF1RM3yQk4/l1h
	 4lRWRZ6MfCVHsVc2/yNOiSuQXCMbgrgQnYEaabRIY7kFCxkhR8qxFwesmSQcqYayRK
	 8YeL+BY+e1xAIJJYPWi1lTU8SddbKNoHyMuGmlVrjHjV4ORj1KIWLF1MKIYih7Lc3h
	 POZ/ZGDLgigOh6stjUFdIpmFzQHIC7XRrFNezEl/TdLKQ1IFryU92n9+1henaYx6LK
	 q6G7GOZI34+I64I1X20z7Cmbg/d+LKWNxj4cfzj4Gp2/vGSC08/6/ekER8QU278EAY
	 OmQrLUPnODZrQ==
Message-ID: <dd284474-5239-458c-a2bc-e7e3ec81beb4@kernel.org>
Date: Fri, 11 Dec 2026 10:33:44 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: ti-ads1018: enable vdd supply
To: "David Lechner (TI)" <dlechner@baylibre.com>,
 Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10-Dec-26 23:50, David Lechner (TI) wrote:
> Get and enable the vdd supply in probe, and wait for the power-up reset.
> 
> The devicetree binding requires vdd-supply, but the driver never enabled
> it, so the chip only worked if the regulator happened to be on already.
> The datasheet says to wait about 50 us after VDD is stable before
> communicating with the chip.
> 
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> ---
>  drivers/iio/adc/ti-ads1018.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..14fb8f35d9445 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -8,11 +8,13 @@
>  #include <linux/array_size.h>
>  #include <linux/bitfield.h>
>  #include <linux/bitmap.h>
> +#include <linux/delay.h>
>  #include <linux/dev_printk.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/interrupt.h>
>  #include <linux/math.h>
>  #include <linux/module.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/spi/spi.h>
>  #include <linux/types.h>
>  #include <linux/units.h>
> @@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
>  	if (!info)
>  		return -ENODATA;
>  
> +	ret = devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
> +
> +	/* Power-up reset time */

Small nit, but you could add 10.1 to the comment to reference where this is written
in the datasheet.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

> +	fsleep(50);
> +

-- 
Kind regards,
Joshua Crofts

