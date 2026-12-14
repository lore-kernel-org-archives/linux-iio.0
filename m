Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218744;
	b=IL2i8NI0LASt9GeOMswOh5i3j6boyIgkA/MoM0Moqn2//HlRZtaM/1si4CgxeQVk6J+L
	 ATz59o4pXytgMWSBYBF/gh/O1btlKumbvpD5yQ7S8hbI8LDhqCfgOedHjH7q0QOZsGJyV
	 qMIaqA/cwxBfj5Ko/uNJTgw81iCvBhVv4LsiS+lVmlb/2YzN9z3XBZsULlzyQFqoJcAZ9
	 e0hliZCMO3XQWKvpQILLBexnjLxZPcEhFAKFroeYhnhZPa03FJ9wwwFUyvsYUkSGQCdIc
	 4d61BaGUqJG0SoZpRtoulCIjc0NYdf1S0uPC/yVNGWnP8wjR9ztpeBrhV9jUcoX6YDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218744;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mwy+liscgkK2khY1fx/YJO977tN5jciVK3Xz0lpU6Wg=;
	b=b5kp5bZqNxzCQpnA+u7BFliQNS9mrdwEQRb9fkLLm9T9HRoaRIXeqzaORJrjFNY2Nm0C
	 iKOKlrUQSc2p8dSRneelHef2hyKiMG0Fq6oUz/KI2PxagKSUBapbiV+uMJF5CBWMQBbFS
	 xC0H5QkePxR1VYQSJidWM+3dyvvt30dzBQpaS/K13/IxIV1sboWzJ9jOnySxCAVDhIloO
	 /xXr0KZSQ2PB86frOuZE7LfKzSex7PkDijrCCarBQsy0q5h+NJx8ZTaEPzPTi+CnPsJh3
	 RuzRkyEAXeF70HsOEmf5kKySq2LR/e2+kx9vMcu7vhbr6SJkoLl1KibBKFHS0SuXtMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFYFo1ct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7833606A31D;
	Mon, 14 Dec 2026 03:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFYFo1ct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34BB91F00936;
	Mon, 14 Dec 2026 03:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218744;
	bh=Mwy+liscgkK2khY1fx/YJO977tN5jciVK3Xz0lpU6Wg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SFYFo1ct9dL0ayRmcEacoFyZ5k6JmzOznz7Zpo6ZC4lenQHGApvuK3y4sEVmWiroX
	 cvsdsvRCVcUtGfI+wPd9IZ2U2sO2M3OFm3BfP0RGJFjm4wGcJ/dLXnuJbGTQUeMaKF
	 5XniaoCyHJKwWiBdvgtK9yGMOOAGJrM6brDynanUoVwAry6bMV++rbHvzGSxQtQ8Sw
	 2iSBf4pQ8qjLr4HYv4Kp4v/O7Y1h6zjuJ+CcXDfP44AKGWCIil0c02ndQ/ZYY1m6nZ
	 w9lkXwu5Cjp0cBOA/p9Kz/1iW4ufAbe4TJSjw3RXcWvioU+fY5koI7wYmtGv2kSeGX
	 o1B9u1Ynk1b/Q==
Date: Mon, 14 Dec 2026 03:25:39 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Shehryar Ahmad <shehryar.amd@gmail.com>
Cc: radu.sabau@analog.com, Antoniu.Miclaus@analog.com,
 Dragos.Bogdan@analog.com, Michael.Hennerich@analog.com, Nuno.Sa@analog.com,
 Robert.Budai@analog.com, andy@kernel.org, dlechner@baylibre.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: imu: adis_buffer: fix buffer ordering for IIO
 core demultiplexing
Message-ID: <20261214032539.0699f798@jic23-hlaptop>
In-Reply-To: <20261208173601.40035-1-shehryar.amd@gmail.com>
References: <20261208173601.40035-1-shehryar.amd@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue,  8 Dec 2026 22:35:16 +0500
Shehryar Ahmad <shehryar.amd@gmail.com> wrote:

> Fix adis_update_scan_mode() to iterate in scan_index order. The adis
> library constructs the SPI transaction in channel array order, while the
> IIO core demultiplexes the buffer in scan_index order, causing data to
> land in the wrong slots.
>=20
> Signed-off-by: Shehryar Ahmad <shehryar.amd@gmail.com>
> Fixes: aacff892cbd5 ("staging:iio:adis: Preallocate transfer message")
> Cc: stable@vger.kernel.org
> Tested-by: Radu Sabau <radu.sabau@analog.com>
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>
Applied to the fixes-togreg-for-7.5 branch that I'm using to queue stuff
up during this period just before the merge window.

Thanks,

Jonathan

> ---
> Addressing v1 at [1].
> Added fixes tag, and tags from RFC.
>=20
> Link: https://lore.kernel.org/all/20261124213118.63979-1-shehryar.amd@gma=
il.com/ #[1]
>=20
>  drivers/iio/imu/adis_buffer.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
> index 9d317b627eb..5a3d054ed5b 100644
> --- a/drivers/iio/imu/adis_buffer.c
> +++ b/drivers/iio/imu/adis_buffer.c
> @@ -112,10 +112,10 @@ int adis_update_scan_mode(struct iio_dev *indio_dev,
>  		spi_message_add_tail(&adis->xfer[j], &adis->msg);
>  	}
> =20
> -	chan =3D indio_dev->channels;
> -	for (i =3D 0; i < indio_dev->num_channels; i++, chan++) {
> -		if (!test_bit(chan->scan_index, scan_mask))
> -			continue;
> +	iio_for_each_active_channel(indio_dev, i) {
> +		chan =3D iio_find_channel_from_si(indio_dev, i);
> +		if (!chan)
> +			return -EINVAL;
>  		if (chan->scan_type.storagebits =3D=3D 32)
>  			*tx++ =3D cpu_to_be16((chan->address + 2) << 8);
>  		*tx++ =3D cpu_to_be16(chan->address << 8);

