Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722923;
	b=I3cGH2oZic+RCTfLN6wOV7wETNkPt1432PTuDMTyvaxtPYxP0sx1zgLja2tDCRQhv2wp
	 kxCRM5blamUWO4Tot/BIRpPrLOn1foKc5Xj1vVE605RGSMArMUwOMkydqNrolsIQo7Po5
	 98Np8sXu/y9vfj114N8Sht3jAN7Jeb6iDLo0QNP+adrN4T/Bm1lc6y8i6XI56TR/TrrEE
	 Lqg9wl+Sfs7+cLrjFartM/WVbmKeYoIC8DJokf104cdPxmkS7ImA5lgGKsbnJoVQN/fkU
	 gaRUVgPAXyBaEediDVG2hhAQg89oGj44Du2Gqv6dSNeU4JFcjnOufahcz/MJNo80AMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=09Hd5Fmv3/3B+2QKye2NQfZEbEdNsGo/OC3zyiRVylY=;
	b=qKmkr2QcFik4PQnErzhVeBogPKmms53qRwCGCjX3ILOD476BJgDB4gBrmZ6IlzNuENr5
	 Z73ueOB893z562yJjiJGmD7a9ASsrVaeilj4zQtMhxO3T2QTfRAVoGQSWP8l6+GsbPtzV
	 wS5ho4aDOPZNLtAHbub8Ifw+zbtPzNYEuZfifMrXZgCe3i8A+2s8KtuYzgu5L2ufiFvNP
	 SWMC+PUx58B/aJBuIkZju38OvvucQNDvgpGTci1zy/0bzIaGJiWxsmpUtmPfE+shLPm5d
	 O+IV/kxtyVulKyhvwl4SdJjO7HhlUZN3fIMf+YgYtOrlEaplkXpDnSEaEbS9e/pTQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhs+Owko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F8A606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhs+Owko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C4C1F000DB;
	Thu, 31 Dec 2026 13:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722923;
	bh=09Hd5Fmv3/3B+2QKye2NQfZEbEdNsGo/OC3zyiRVylY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bhs+OwkoXdhNseLLzEBck9uVyxHzQv/OWjGN9UzMwCGAo5w+jD9lDBXYNhxo1aXER
	 GNWlDT/02x9c50GLq+rhvM3a41iItV5ykE6LV2hWsh94B+yL0ffIC0N9ZW22of6kJu
	 1JezRjogjhLTh2SBef50uf+YZxpi5sOhDNsp6fltQiDhCzsbCSSn+7PDDxBg1Q/j9P
	 54abqLUuGjFT8xolNczZcci1nfxZO8gLdjQjw21hsEY2x2w0SCTKCFEe/Lk9z419qZ
	 NNC3La+Qo/SEObwapanSs6uZ8TLGqVMYnnw7Xd4sjozkyyBdsUNs8CeYSYOx2uin4O
	 Yz2U5+47GaBUQ==
Date: Thu, 31 Dec 2026 13:15:14 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bayram =?UTF-8?B?R8O2aw==?= <bayramgokdev@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rui Miguel Silva
 <rmfrfs@gmail.com>, linux-iio@vger.kernel.org, Shen Jianping
 <Jianping.Shen@de.bosch.com>
Subject: Re: [PATCH 5/6] iio: imu: smi240: Report the scales in m/s^2 and
 rad/s
Message-ID: <20261231131514.509d9bf4@jic23-hlaptop>
In-Reply-To: <20261230201012.1070-6-bayramgokdev@gmail.com>
References: <20261230201012.1070-1-bayramgokdev@gmail.com>
	<20261230201012.1070-6-bayramgokdev@gmail.com>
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

On Wed, 30 Dec 2026 23:10:10 +0300
Bayram G=C3=B6k <bayramgokdev@gmail.com> wrote:

> The IIO ABI defines the units after applying the scale as m/s^2 for
> acceleration and radians per second for angular velocity. The driver
> reports g and degrees per second instead, which is off by a factor of
> 9.8 and 57.3.
>=20
> Convert the scales, which follow from 2000 LSB/g and 100 LSB/dps, and
> report them with nano precision.
>=20
> This changes the values user space reads from in_accel_scale and
> in_anglvel_scale.
>=20
> The problem was found, the fix written and the checks done with the
> assistance of the AI coding assistant Claude Opus 5.6 (Anthropic, model
> claude-opus-5-6), operating as Claude Code under developer supervision
> and review. The values were checked against the vendor's product page.
> Build tested only, no hardware was available.
>=20
> Fixes: 99918e786a76 ("iio: imu: smi240: add driver")
> Signed-off-by: Bayram G=C3=B6k <bayramgokdev@gmail.com>

Oops. Meant to add Shen to this one.  Sorry!

Same comments on dropping the LLM text below the --- and adding a reference
to the specific place to find these numbers in the datasheet.


> ---
>  drivers/iio/imu/smi240.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/iio/imu/smi240.c b/drivers/iio/imu/smi240.c
> index a9d9600be..1bdbd174d 100644
> --- a/drivers/iio/imu/smi240.c
> +++ b/drivers/iio/imu/smi240.c
> @@ -60,8 +60,8 @@
>  #define SMI240_TEMP_OFFSET 6400   /* 25 * 256 */
>  #define SMI240_TEMP_SCALE 3906250 /* (1 / 256) * 1e9 */
> =20
> -#define SMI240_ACCEL_SCALE 500  /* (1 / 2000) * 1e6 */
> -#define SMI240_GYRO_SCALE 10000 /* (1 /  100) * 1e6 */
> +#define SMI240_ACCEL_SCALE 4903325 /* (1 / 2000) g in m/s^2 * 1e9 */
> +#define SMI240_GYRO_SCALE 174533   /* (1 / 100) deg/s in rad/s * 1e9 */
> =20
>  #define SMI240_LOW_BANDWIDTH_HZ 50
>  #define SMI240_HIGH_BANDWIDTH_HZ 400
> @@ -430,11 +430,11 @@ static int smi240_read_raw(struct iio_dev *indio_de=
v,
>  		case IIO_ACCEL:
>  			*val =3D 0;
>  			*val2 =3D SMI240_ACCEL_SCALE;
> -			return IIO_VAL_INT_PLUS_MICRO;
> +			return IIO_VAL_INT_PLUS_NANO;
>  		case IIO_ANGL_VEL:
>  			*val =3D 0;
>  			*val2 =3D SMI240_GYRO_SCALE;
> -			return IIO_VAL_INT_PLUS_MICRO;
> +			return IIO_VAL_INT_PLUS_NANO;
>  		default:
>  			return -EINVAL;
>  		}

