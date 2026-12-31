Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735619;
	b=yYu9KtlzglLKbtlyx3y3iAJ5E553z7pXVFkwmIVy2QIuy+3cRewatYbVaI/IA8rkmit9
	 mqq+I9ZmspJ4wFialsnLsNj5kz8y10FCyvmx454Lrc4jgeS6x/4MwEa0nFsWQ/e7rUeaM
	 aVXGXM5DsPafskHVZTH8tyP/WznVyTh6k5Hpl9lkmUCQE9uXXIxN3VBV1e+wNA627TnkG
	 T5PLaMXYmY26ZFcwPLviyvtI/pNWagrCyGsdTYrMQx9IIOI2fcdmQ587KN6ddRiWpf6mp
	 ONqYuGxFdl5o20NUZESuK954RbSxHfos1W38IRWBNU4IWZRO0YwVmzP3lX8ls0lHPEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lr+OQpXGS6clizGv6u+944eB38uSpmq3esSNeSFpc+I=;
	b=Jv3HiALp49a/k98mPYRFquW3F0qui+HO7fjyQiyVspljPMYLCdiEmlU14TrBjhHiCWo3
	 iN9zCxFBE0p4U5COZKdkQhlcrZSKk9ZMb2oeoxzfCYi6DcYdSM04vqkoq07v9n2CKJTxC
	 dQU6Upu85TnjgdsQD7IdER0AVSE6j1aBecPNDUpoakd0SCkRd1O3jODhzDETPnw54LBZT
	 8f75y16rHUqjet68hfTFnv/VvN3EkwfAnztWXGULO5SY/IKOZFW80pj/Ca5sPYUHy4nvC
	 VEzRySg4SNKMUUkQ2RFG3WlfGj83y4xEvoU3ACWR7kUQyMk9YwTWwsdvEQNtQlAjTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyvX1p3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15994606A31F;
	Thu, 31 Dec 2026 16:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyvX1p3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6121F000C4;
	Thu, 31 Dec 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735618;
	bh=lr+OQpXGS6clizGv6u+944eB38uSpmq3esSNeSFpc+I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MyvX1p3tfPd3Gw3O6YoLPYKpRfFvirPKnW2kREgVwr+E1zbA7EQj5H6dm1rsPU9+R
	 Ssfv+p7EF4OlilpDZrJg8w8MLtWZ2dYaqX/s/RH86LMWn+Xa3zpnDondVRyuIvEPm+
	 2KsA7Z+RSLQvZa+PkO5asYDS1auxPVoElYe3vGAxa/Hb73k01ZGJequqTGYqcjh7Ie
	 CkRetWmXxCuFe3ylh6nU9N9nUqq7WFVOn9wyxXO+zESaMaiBjLiCQZNSng4fEAZEiW
	 7vwF6qgyYqw/3smX7T1vZuUXVupn1VDWL9Xl86BzSvC3nwqfBfuWTicVdYoNRiPGoM
	 cGl/FWtInDdPg==
Date: Thu, 31 Dec 2026 16:46:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/12] iio: accel: bmi088: clean up runtime PM on probe
 failure
Message-ID: <20261231164649.57cf2791@jic23-hlaptop>
In-Reply-To: <20261230082334.1664618-4-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
	<20261230082334.1664618-4-jerrysteve1101@gmail.com>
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

On Wed, 30 Dec 2026 16:23:24 +0800
Jun Yan <jerrysteve1101@gmail.com> wrote:

> The driver enables runtime PM and autosuspend before registering the IIO
> device, but if iio_device_register() fails it returns without disabling
> them.  This leaves the device in an inconsistent runtime PM state after a
> failed probe.
> 
> Add an error path that disables autosuspend and runtime PM before
> returning the registration error.
> 
> Fixes: c19ae6be7555a ("iio: accel: Add support for the Bosch-Sensortec BMI088")
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

Can we just use a devm call to achieve the equivalent?
A little fiddly but I think we'll end up with cleaner code and I'd rather see
that as part of the fix rather than fix it and immediately rip out the code
added as part of the fix.

1). Drop the get / put dance. That's pointless. We don't need to force that
    cycle as the device will autosuspend anyway if probe completes and no references
    are held. It's even odder here as the driver sets the device to suspended. Normally
    that dance is about active devices.

2) Add a devm_add_action_or_reset() call to deal with bmi088_accel_power_down(data)
   (which is no needed due to the lack of power management put (assuming runtime pm
   is even configured - otherwise that was buggy anyway)

3) devm_pm_runtime_set_active_enabled() (or one of the other helpers).

4) In a different patch, devm_iio_device_register() and drop the remove from the core
   code and as a result from each of the drivers.


> ---
>  drivers/iio/accel/bmi088-accel-core.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
> index c7da90af0d2d..995eaba4784a 100644
> --- a/drivers/iio/accel/bmi088-accel-core.c
> +++ b/drivers/iio/accel/bmi088-accel-core.c
> @@ -580,9 +580,16 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
>  	pm_runtime_put(dev);
>  
>  	ret = iio_device_register(indio_dev);
> -	if (ret)
> +	if (ret) {
>  		dev_err(dev, "Unable to register iio device\n");
> +		goto err_pm_cleanup;
> +	}
>  
> +	return 0;
> +
> +err_pm_cleanup:
> +	pm_runtime_dont_use_autosuspend(dev);
> +	pm_runtime_disable(dev);
>  	return ret;
>  }
>  EXPORT_SYMBOL_NS_GPL(bmi088_accel_core_probe, "IIO_BMI088");

