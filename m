Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894856;
	b=xvD1qmpt/4VevpAFjQFmIFyFFQaK+2wUGFmFrfSNmK+i/KxLSZ0DHTrV7LRUY2O7WbUi
	 2G+toA5xdzY4YAbPS0n54XAjSwHK7sWqccFsQp8jdRBBRQoA2zJD3OA0/jV4tJqaghJJp
	 i9lNDCKcj1QDU8l9l8Nudlxg1i5RS3K3Cc6Q7xhzhDyr5b1wRQVdrQbkODmJGoS/CpTj0
	 A8xVc86Ilwv9tJguAxirzBvLy4y3U0XIL+NIOggY6jlmqtASAOMWHCGZ7iwnogFBMdsJD
	 KwLNTz2HwqYEFDCVlk5TlcRtown1ZCoq7o/aiEAXH/XMGFohiopur1Aos9q+MFcz+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894856;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VnqAjgLN9PjiboaSR32bRsaqUsqjUxQQv8ERhVVzOv8=;
	b=gWvfiP40pbqNjBO9GXnw5std4+KnYfss/Q3Q89AnbZQHJVu1QQ6/TF9BW9OlVIvWzh2T
	 2BZ43t+t14mp18TqoQkmPymDYUlbf+w229pn6GJXmPrTYC00akr9hVDwjNbAMVURZ4kK+
	 ISqxjxMdtummukxkOe4Qq9d1tInEvKKlVS2D4BaGEBakkTQyNapfus5BSo1RTM7fj+hoH
	 pBAVNs+I3tpuWaVZe5npNikrDjeyW0Nw28di4nhScUZDw/ChBUSEDqoGoys7pRBm803Pt
	 ETcg6qcillezQWmRPRGJxMqMXkyNZwHBAL4bTJnmQqbwJSu0NWo0lqX8+dE4CSxgOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ4tqsfs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34463606A31C;
	Sat, 28 Nov 2026 19:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ4tqsfs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC62F1F000C1;
	Sat, 28 Nov 2026 19:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795894855;
	bh=VnqAjgLN9PjiboaSR32bRsaqUsqjUxQQv8ERhVVzOv8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=NJ4tqsfsiooZ7OljE70XmSE1bKOHuDMZl2PXu6Y/6ChjohTLj3wD6wCOzE+Ffi7hI
	 XT6b3TkWtbybckTNbTaFvGUn63fe8jvuhHkGcwgRd6Y/dDrO6D/bcioITfOu8pkWPx
	 diQugETipWzzJAFe5iMr3YQ8QlU1tBlcEw3TR72bXPgOLJRdZPM4Itly7LNfIoLnk6
	 knPhn0oKS8ETjYzycGv8rn3+immXsTQ4SEnZj2nvJDnIC2zJlQUwYDVgYSL1b8dn/1
	 xzE7vSlVMj/KdyvwApLRMvpPiY7zrPsidZ9KoPP07giv8BHvMTR+vQyIHp9ilPHO51
	 er34dCm4ulu+A==
Date: Sat, 28 Nov 2026 19:40:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Shehryar Ahmad <shehryar.amd@gmail.com>, radu.sabau@analog.com,
 Antoniu.Miclaus@analog.com, Dragos.Bogdan@analog.com,
 Michael.Hennerich@analog.com, Robert.Budai@analog.com, andy@kernel.org,
 dlechner@baylibre.com, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH] iio: imu: adis_buffer: fix buffer ordering for IIO core
 demultiplexing
Message-ID: <20261128194048.06141200@jic23-hlaptop>
In-Reply-To: <awlONu_ohrpr6cPx@nsa>
References: <20261124213118.63979-1-shehryar.amd@gmail.com>
	<awlONu_ohrpr6cPx@nsa>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 09:33:14 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Wed, Nov 25, 2026 at 02:30:54AM +0500, Shehryar Ahmad wrote:
> > Fix adis_update_scan_mode() to iterate in scan_index order. The adis
> > library constructs the SPI transaction in channel array order, while the
> > IIO core demultiplexes the buffer in scan_index order, causing data to
> > land in the wrong slots.
> >=20
> > Signed-off-by: Shehryar Ahmad <shehryar.amd@gmail.com>
> > --- =20
>=20
> You got some tags in the RFC that you ignored...
>=20
Also needs a fixes tag.  The change to iio_for_each_active_channel is
safe enough that you can keep the tested-by tags from the RFC I think.

> - Nuno S=C3=A1
>=20
> > RFC discussions at [1]. Tested by Radu Sabau, but not carrying tested by
> > tag, used iio_for_each_active_channel() while RFC patch used
> > for_each_set_bit().
> >=20
> > Link: https://lore.kernel.org/all/20260925110239.59320-1-shehryar.amd@g=
mail.com/ #[1]
> > =20
> > drivers/iio/imu/adis_buffer.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> >=20
> > diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffe=
r.c
> > index 501da4eae..17af61c7d 100644
> > --- a/drivers/iio/imu/adis_buffer.c
> > +++ b/drivers/iio/imu/adis_buffer.c
> > @@ -110,10 +110,10 @@ int adis_update_scan_mode(struct iio_dev *indio_d=
ev,
> >  		spi_message_add_tail(&adis->xfer[j], &adis->msg);
> >  	}
> > =20
> > -	chan =3D indio_dev->channels;
> > -	for (i =3D 0; i < indio_dev->num_channels; i++, chan++) {
> > -		if (!test_bit(chan->scan_index, scan_mask))
> > -			continue;
> > +	iio_for_each_active_channel(indio_dev, i) {
> > +		chan =3D iio_find_channel_from_si(indio_dev, i);
> > +		if (!chan)
> > +			return -EINVAL;
> >  		if (chan->scan_type.storagebits =3D=3D 32)
> >  			*tx++ =3D cpu_to_be16((chan->address + 2) << 8);
> >  		*tx++ =3D cpu_to_be16(chan->address << 8);
> > --=20
> > 2.56.1
> >  =20

