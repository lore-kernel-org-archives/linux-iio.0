Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506467;
	b=HEhnc5d17BBkdm56VoICwkqNSQIF4NVB3JTHR47MZ2XK9jtKa1yIxxijLAx9L2a0X+Gq
	 Bk39AcKfz1KmnfWxAacs+eStCHfC0bmssqn6nTg9bgstsJ47SzBvUa4twCnLIUJwP4uuy
	 rZFzPC2yDdr/W0SJIKOD+JqXTk45F5tGRZ7cY7/4vMlnRfPBdOYl4aR73VYtQn6pWPYXC
	 8EEO/HYkO63TA+QMwAo7mirrCjp/+JHWgDdMR9ypMWgZahZCLAsgyutR0wcf73wZ+FLqx
	 kS/Z72x6/rvyHNC6+2Eu3wrJTxcrvGpD4AkkmhYdSUi1cVMFmOTfIPYA4sSwZRwqvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506467;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+dEkDM0wQgW11wP3WlchCCIqkVx1kY5DxYTuSCI3BY4=;
	b=xURudZGV7aLVvQFT7X0JCxVjGStiEwMyKrEDUU/EYrbvZ8KUhoudMPvRQ3phJ1yRXB/H
	 zrhoxekTe3W9DtB8zU0SHVXE/GKRW+SWLxEFHJsFIsR1ipctV8sgKyVine+SnuVH399wk
	 6MsDJndIdwuu1MbacTVe2GunLswJ8MX5Dete/+7X2kARWznS1erdvkqmi9WavsUXbhZVt
	 Rp5PjqXinNMHfdw6ROp+08lCgb6TgXy2pOU6K5FwizgsNpFtcCHQcn9EJHY9yqtWIPDqO
	 /H2Rk9lBOTRxQBMn85J65EPT7vsPtCLvfTdwzgb3eZGWZD1spXZ9FWItoKIdx/6/19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLf86AIH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC8B606A337;
	Thu, 17 Dec 2026 11:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLf86AIH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ECE51F01565;
	Thu, 17 Dec 2026 11:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506467;
	bh=+dEkDM0wQgW11wP3WlchCCIqkVx1kY5DxYTuSCI3BY4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CLf86AIHGt+Xsa36Ewzi9oBm5koApwW5LgX4EYTjTVbwK7lwhWyrbhzoSBtbIz6ie
	 jMqKQzBh38zDk4pK46cPSxxavMCPSyuKvCtrM93u5A8ML3YF53Jm4o+rgrxLbDqub/
	 rHurcvNFg8oekU6uyfwNK52KgIBQBqeIy87+khCJbkNlAI9QY4CiEVmnlhl8ePNYeg
	 wRrSFcYB6xZA7vFde14x/euhvTTUziAYeBJ0WmjHeOwbxfvCcEAOD6sKKShwbRdOxd
	 1pyxypAFVM2P1froN/dIFGmYzmGcvjJWy+UFA5ZFD89as4etvs22xkSuBwhMiLtWGs
	 eWe2zfLbQrjzQ==
Message-ID: <9bb8aec9-289f-46dc-8a06-e552c615c421@kernel.org>
Date: Thu, 17 Dec 2026 12:21:03 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] iio: accel: st_accel: Don't write axis enable bits on
 the LIS2DS12
To: karpacho8@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
 <20261215-st-accel-lis2ds12-v1-2-103b50e633f1@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261215-st-accel-lis2ds12-v1-2-103b50e633f1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14-Dec-26 23:51, Karp Arabachyan via B4 Relay wrote:
> From: Karp Arabachyan <karpacho8@gmail.com>
> 
> The LIS2DS12 entry uses the default axis enable field, bits 2:0 of
> register 0x20. Older ST accelerometers have their X, Y and Z enable
> bits there, but on the LIS2DS12 these bits of CTRL1 are FS0, HF_ODR
> and BDU. st_sensors_init_sensor() sets all three after it has set the
> full scale, which turns the +-2 g range into +-16 g while the driver
> keeps reporting the +-2 g scale: readings are eight times too small,
> 1 g reads about 1.2 m/s^2. Buffer enable and disable write the scan
> mask and the full mask there again.
> 
> The LIS2DS12 has no axis enable bits. Leave enable_axis unset, so
> st_sensors_set_axis_enable() skips the write.
> 
> Fixes: f168a6db111b ("iio: accel: st_accel: add support for LIS2DS12")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
> ---

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

