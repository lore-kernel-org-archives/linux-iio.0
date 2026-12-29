Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554960;
	b=jXoyIDvvtGM7562MDAH008ZH5svjYlaftnhgnDoq6I5j3CmwyDVO1aGStxQLXScTdyG9
	 rM25/pv9EaT/zN4CIHCoQlbhtXNs8mh7doQSxg/z9NBzt9Rpp9NXsRFWNxpyQF3STPN5u
	 pHvmdZt4YsDjK/Wl7NdF7q6kN5jUynyowv02gsgcMZ4WJ3nvmECXvQgImNdpRbIM4cgKb
	 wQYblsbVixmm5AOp+CYqrh89zeLUl01Ix+ui9ZJnWF6Ni7KpQq+w7s6ylTvQ1+UKgJNfd
	 tphZq2nJHzGnEmxvbr6R5gai4C27tLOuUPBTfAPApC6Zu7Fv4FHN8TySKDiAw37H+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fkeToctJYYj7KoXbozkHvx9P5lNJD5slJsoCYQ9QI8c=;
	b=ekS9xEcmJDVEhEp4ihD3tWUbfjfhG16eChgNi1OCmF5t6Y+iD0yN+hvg4g3wbfvM9uMB
	 ZF8nuoeW61qxhaQDEBjPiX8SQieflrkhbvqcCHbGykZeYEs6c/NahOiYOny5VctMAC5dj
	 HfUPmvtKJTY4gSB9tEor5G9TsIrkRuLvrW6LNJ97TG0WkVD/yGGyNzDIh15BIljALIxZS
	 A482PHdwLNhxbu9yQHUWaL042Biwe6i4iYe3LEU5eYRVxVyWWCtRuUaXkEJTbxcyws+9w
	 M3XeOsm2hi+kTvqSA1ohBk73FgVvrapVZ9unVVd4p5cueODyUJHLPRlprQEKvN9V2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHbKn4Df;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F755606A31F;
	Tue, 29 Dec 2026 14:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHbKn4Df
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762941F000D9;
	Tue, 29 Dec 2026 14:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554960;
	bh=fkeToctJYYj7KoXbozkHvx9P5lNJD5slJsoCYQ9QI8c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WHbKn4DfzN0l6r2qmx1dSlgc/YJDJLadAscrNWyqeg2N8778gYjgZuB7n9kHRK1UQ
	 DxDAcksVMIbCCS4A5msmoIHhu/isonbkOMDwGh1Lzcr6n8e/wtYCz6QiGV1d3eE0ch
	 ZZjXlOQFWINYsCnpppO7ZLGpFtl/Y/y7nMOC6s0xYtJ5iyW4Dby1ph6nV5viJ5jDti
	 6qrvQZ4flT0RfTISCmuLiH9qk4SvHsdgpdSVrOwkVyvWvfNXtlASvf8kE/1DI8zW4P
	 MvTTfo/Cy/MqXwReiOi6mQSO3zDjo+RGUYbFRmP47v7q5ZPT0XZy7alrHj1FF90Uex
	 xJMKmHjSK3L8w==
Date: Tue, 29 Dec 2026 14:35:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Batu Ada Tutkun <batuadatutkun@gmail.com>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: imu: inv_icm42600: fix negative calibration bias
 conversion
Message-ID: <20261229143551.59ffaec8@jic23-hlaptop>
In-Reply-To: <20261221192644.1571-1-batuadatutkun@gmail.com>
References: <20261221192644.1571-1-batuadatutkun@gmail.com>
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

On Mon, 21 Dec 2026 22:26:44 +0300
Batu Ada Tutkun <batuadatutkun@gmail.com> wrote:

> The IIO core represents negative fixed-point values with the
> sign on the integer part, or on the fractional part when the
> integer part is zero.
> 
> The accelerometer and gyroscope offset write functions
> unconditionally add the fractional part to the scaled integer
> part, resulting in incorrect negative calibration biases.
> 
> The minimum calibration bias is also calculated using the
> same incorrect sign convention.
> 
> For example, writing an accelerometer calibration bias of
> -1.5 m/s^2 is interpreted as -0.5 m/s^2. Writing -10 m/s^2
> is rejected despite being within the supported range, while
> -10.9 m/s^2 is interpreted as -9.1 m/s^2 and incorrectly
> accepted.
> 
> Writing a gyroscope calibration bias of -1 rad/s is also
> incorrectly rejected.
> 
> Subtract the fractional part when the integer part is negative
> and correct the calculation of the minimum calibration bias,
> matching the conversion used by inv_icm45600 and the
> accelerometer implementation in inv_icm42607.
> 
> Fixes: a47c1cdcb901 ("iio: imu: inv_icm42600: add accelerometer IIO device")
> Fixes: a095fadb443b ("iio: imu: inv_icm42600: add gyroscope IIO device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>

Looks correct to me but I'm going to wait for Jean-Baptiste's feedback
on this one. 

Thanks,

Jonathan
