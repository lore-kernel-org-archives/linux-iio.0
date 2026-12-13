Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131795;
	b=vMuYVRRUJ6En5maF+xYczS3qSKLfPO1wkUOI4CDECqV23Oi3gNF9saPxyn5gTeOWQcqX
	 jO6fc2MMAJaiTTpjwioHxPoNAOlNXDs3FlmLQ4sODQlZXWbXjUw/S+BEd8abNESB0qbOP
	 dxzJqw6/4JxGlgTB4EwRuseh5Ua+TOm2WWCXwq3TAS/p7w9h1MteL8XJko4QCXWVEnI16
	 F5j2YxvthhGe2d+yJKPvVuMVPclNHUDBCL5i2DVNvIKRmfAAvmunpGeloqFcJ3g2vmK1P
	 h2TfAh+oHD01cf2wvhhkBute90mGEFeAnBLnZA5jOizm51Xy3WXpXIp74WcNbxTChsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xxOTW9mYQ229lJoYzqQFDCaR2GK23SX3H0H7VLC5cSw=;
	b=AF4+Kc8/2C38x9XMtEO/cyCKboaXsRO4BCUQyJhvPc2OJXAiD/EFYKxlhR1b9xetD9Z3
	 SRm/J0vFKylbtlOs2SbudJ7/A4N2vG+oMKWVeluk8hnpRzz0gYtyO8oakpdAvR70K0qgF
	 RCxjq2y7rk99CqMC/T8uT/k97rLSvL32NF2qxFKvkLIclaGPfRijtJu3/eOT36LOkQRLC
	 6hllzd0v5IUGPoovw4N24YYaPDYBGXL+FCw94v9Pzm/RGvsZdawSUSWPV2KN6HlC8dL0r
	 V2Zd8v/1ji+oTrqocCgJ4IouRoaEhH8dY/Qv+HKTmszGqZyKJHHm7WyPvsOZNGj4y+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrAkYhtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E65606A31D;
	Sun, 13 Dec 2026 03:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrAkYhtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF6A1F01562;
	Sun, 13 Dec 2026 03:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131795;
	bh=xxOTW9mYQ229lJoYzqQFDCaR2GK23SX3H0H7VLC5cSw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VrAkYhtUOwR+SdM12rb/XeIzcqOcm3KvyOJ5jLu/V2HxsqJdq9ene2pLJSx5Zqskm
	 fHo9qIS090bWpCGKAsgqHR/+DzMAUVvHPhbCUyFYpSe2x4xMRKQVpUrOrJnDlJ3uOb
	 PBx2Yd4uWU7LoiJyrmId7i1sFm5pgYWZArisMoRQ3LelbqW58THZdbxF9mxzB7MNX0
	 dNgChRPOhmY6XnLBKvC9XnH8MQ6ES9r7b5JNzml8UejVgJMAV0KxT2kamJP1FZT2Vg
	 7/EUov/u2IpJxB1iuVeNUB71FJURRV56MZyM+9xT6ekDt4Vvey7cZwTCTx3kSBsBTe
	 T2H7RPdZgS+mw==
Date: Sun, 13 Dec 2026 03:16:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Archit Anant <architanant5@gmail.com>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com,
 u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Subject: Re: [PATCH v7 00/11] iio: adc: ti-ads1015: modernize resource
 management and driver setup.
Message-ID: <20261213031630.330eda0c@jic23-hlaptop>
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

On Fri, 11 Dec 2026 11:37:04 +0530
Archit Anant <architanant5@gmail.com> wrote:

> This series modernizes the ti-ads1015 driver by updating its runtime PM
> handling, error handling, resource management, and register bitfield
> operations.
> 
> This series builds on top of Stepan Ionichev's devm error path fix [1] and:
> 
> - Replaces SET_RUNTIME_PM_OPS() with DEFINE_RUNTIME_DEV_PM_OPS().
> - Sorts the driver headers alphabetically.
> - Returns -ENODATA when match data is missing.
> - Uses a local device pointer in probe.
> - Converts suitable error paths to dev_err_probe().
> - Drops unnecessary '< 0' error checks for functions returning 0 or an
> error.
> - Converts mutex initialization to devm_mutex_init().
> - Transitions runtime PM setup to devm_pm_runtime_set_active_enabled().
> - Removes the unnecessary ads1015_set_power_state() helper and uses
> runtime PM helpers directly at the call sites.
> - Inlines the redundant ads1015_set_conv_mode() helper.
> - Replaces custom shift macros with FIELD_PREP()/FIELD_GET().
> 
> [1] https://lore.kernel.org/all/20260529183708.17819-1-sozdayvek@gmail.com/
> 
> ---
> 
> Changes in v7:
> - Incorporated review feedback from v6 into the existing patches.
Hi Archit,

That is not a valid change log. Given this statement I thought maybe
there were specific change logs in the patches that changed but I can't
find any.

Reply to this mail with a broken out list of changes so we know what
to focus on for review.

Reminds me of the tall tale of airplane repair logs.

Pilot: Something broken.
Engineer: Solved, something fixed.

> 
> Changes in v6:
> https://lore.kernel.org/linux-iio/20261109165139.30803-1-architanant5@gmail.com/
> 
> Archit Anant (11):
>   iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
>   iio: adc: ti-ads1015: Sort headers alphabetically
>   iio: adc: ti-ads1015: use local device pointer in probe
>   iio: adc: ti-ads1015: return -ENODATA when match data is missing
>   iio: adc: ti-ads1015: use dev_err_probe() for error handling
>   iio: adc: ti-ads1015: Remove ads1015_set_power_state()
>   iio: adc: ti-ads1015: drop unneeded < 0 error checks
>   iio: adc: ti-ads1015: use devm_mutex_init()
>   iio: adc: ti-ads1015: use managed runtime PM setup
>   iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
>   iio: adc: ti-ads1015: Replace custom shift macros with FIELD_PREP/GET
> 
>  drivers/iio/adc/ti-ads1015.c | 229 ++++++++++++++++-------------------
>  1 file changed, 107 insertions(+), 122 deletions(-)
> 

