Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902819;
	b=5qagYoMssquhMLKjRW22+TqI1ygcqQTJiJgKDtuZb5WmVvygUGqr8i8Lgd5bnVhSz6V7
	 zScA04c02zOPdpDUsu26ixnGhl8L1gtkYkiCeHp1fuqa6RdwDhotrcd+toquZ/UzQFOsV
	 lWXkRdd10Sxi6exb7M8TzYl5VcbyXRYsclEARLK9/F0rPAhtVwLA3Pymk2kx141oOaIC+
	 L2Ea7bD3ottlhmIzwogVoMEPAYtjXs5/t4LaattIDTpV84551YFcJvK/zpG6Wudp7cjWF
	 PyFqNVoPpA8v1UhcuC9V/42KdyEz9zJRWPFvCdS7SXxF0MN71rNm2MvL2uWxR91+PTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XvJxUx/7TEwmro2zTNiNEIdVo/3WG4qlTVl5R/QFusI=;
	b=v0SiwjA8Hp2UZCiDJhczj31Fbt8zve7mJL6d8CNbQdIHiyJYfcR1TFEXVtHgt0XBJtN+
	 /SUVcFIRPYAN7uL2nb8g9IVKY9O6Wq9MJKqJU/haH6AwAcNQbECkQ8+JsEs/fbdOGg9j2
	 6TNPiGoXKZiTSQVzbazpbVOLBeDUCMbaZFwimVwrua5I3dC3LRYQmCKoHl4EnxE97xFu3
	 Wutkx53UHx5ov2dVntZYuwV04v1TgErnRV6WfUYuk8oB5nhe9GvOkVexCuBCLINhWKhTU
	 Ie/r8fmGa8UO/PF6xQDmzjtALF8sKWC2kl+QZpghF+rwElQ+fN4RZC8ndrUD4LsM1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L59NzhFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C231606A68A
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 15:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L59NzhFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18E91F000C4;
	Sat,  2 Jan 2027 15:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798902819;
	bh=XvJxUx/7TEwmro2zTNiNEIdVo/3WG4qlTVl5R/QFusI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L59NzhFzCMt3TH8TgaVXOFNotM+3tL2zYMsUvohv/++rDIFJnpqZmKG+DxPLBRDDz
	 ntuONzl8akXxrxO+6QbYIdEZFw5kPLe1ncFFZZN8eJWNOCvmPiba/VPku6lZsuHrBu
	 gfylkHuxCh21BCKPeYka9h0xym0srMXPFzgB1w6Z+3NZHy5Ga7ReCVJjqhPAH1gYUd
	 Ez/2msJDud7s43im//GvDZzXfwj6+Mr/qLx2KpKGqWTghjfsjx++FW5chf9bAVG26d
	 UWf5r7H+Sao2PvCul3RJT9LaDjyuvJ910TA39VraiX0RdOZB7HAreE51FOlhO2x9a1
	 v9V8Z+gFTmp8w==
Date: Sat, 2 Jan 2027 15:13:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Cc: still_@mailum.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: common: ms_sensors: use guard(mutex) for locking
Message-ID: <20270102151331.31e3f352@jic23-hlaptop>
In-Reply-To: <20270101-iio-ms-sensors-guard-v1-1-67379e4b7600@mailum.com>
References: <20270101-iio-ms-sensors-guard-v1-1-67379e4b7600@mailum.com>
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

On Fri, 01 Jan 2027 11:36:49 -0500
Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org> wrote:

> From: Joseph Morse <still_@mailum.com>
> 
> Use guard(mutex) instead of manual mutex_lock() and mutex_unlock() calls
> to clean up the error paths.
> 
> Signed-off-by: Joseph Morse <still_@mailum.com>
> ---
>  drivers/iio/common/ms_sensors/ms_sensors_i2c.c | 27 +++++++++-----------------
>  1 file changed, 9 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/iio/common/ms_sensors/ms_sensors_i2c.c b/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
> index 1960a2ce82a8ba4895738a6cda67a6950077d272..076a8f12eb23bd0cdc66f9aec2a8f5ec9cae144b 100644
> --- a/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
> +++ b/drivers/iio/common/ms_sensors/ms_sensors_i2c.c
> @@ -5,6 +5,7 @@
>   * Copyright (c) 2015 Measurement-Specialties
>   */
>  
> +#include <linux/cleanup.h>
>  #include <linux/module.h>
>  #include <linux/iio/iio.h>
>  #include <linux/device.h>
> @@ -318,9 +319,8 @@ ssize_t ms_sensors_show_battery_low(struct ms_ht_dev *dev_data,
>  	int ret;
>  	u8 config_reg;
>  
> -	mutex_lock(&dev_data->lock);
> +	guard(mutex)(&dev_data->lock);

Andy is normally the one to comment on this, but as guards() are a bit special
an we want people to notice them, add a blank line after them (and before
if they aren't visually separate for some other reason).

Rather than waste time on a v2, I tweaked whilst applying.

Applied to the testing branch of iio.git

Thanks,

Jonathan
