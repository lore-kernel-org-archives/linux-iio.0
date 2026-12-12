Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118641;
	b=MShsd/9FCYgdl86eFd2l9VXYgracMtDKLmdevdgEAfO6bIdfeKUSmGji/jnqjg8pMS3o
	 EoMNp0WjpGwRRw3/jOPfQE1BFuYL9GcuiZ9K/OtI1zTeqKNpgcTRXybsggqVa2rlF61pN
	 qacVXr84vmgDSOBVpnbxZZUhqf+4LLp415TngIuawC8RSK++meZO12jFw2a3lUmzNCPfk
	 hgQRNJraVX9crvqDNSOSZtr76aq02cRNgBKzQXu2jZldUC2dRVRUhIJEGhMKHG0bXpB4B
	 PYLGG6DoPIZw3a+SvKVVAM0QbayQi65k5nRsopvKmuDeJYFNujIuQ2kvAF3TRU1cY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CYzuEyaaEeDYySDbG/b0UWwFUqYxU2lZZ9b7WRKieh4=;
	b=LMurp3bG9QZTBVcdar+1g+TjBZdjKl76z7cuJxZ+rrTYyrMFJVXg9aWOneaYfA9ZzMm7
	 BrLzU0YTUbIB/txuFwwhc3bziiHDbGGezRx8u0udYgIyNS4INOt6z5sRYWrwrPiBQLzpG
	 Zk2Wrhm6iGjr2wIQ4pqD4wkh0f9orQEWWiaR021d8F7jpyEOCq8CXzCTMzLiAknmZQ/fa
	 jcU7ZwXDNPztJ0/dnHyc/DWF+YGoQJwHKzn2AthpebBTTxz7R2KuAt6clFOFyT5wgdsGV
	 m+fLRx0ZxjRGESrYlrd9dFpL4SlXrNH50MVIXwxOJSz08GeU7tEaxuzPMAWJnKmCNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMSCrPlN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2016606A31A;
	Sat, 12 Dec 2026 23:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMSCrPlN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18DF01F00936;
	Sat, 12 Dec 2026 23:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118641;
	bh=CYzuEyaaEeDYySDbG/b0UWwFUqYxU2lZZ9b7WRKieh4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lMSCrPlN/An6+irDFt652tIjSeqdC3aI8bphyInFW3fpvfsqyGJF7GLhor+w1SfEl
	 5qetGCnHguNxG6NppyUqVXHgQEi8Zs6fU9ZStgSZu5vXKEhpKEtqG2YxNsVQ3/ElgF
	 7CUFnPMjMnbr4bv4qY32kxPPapeE/B8CJD+KrOJWpC6azsCPs5HJFyPImN3TwPypZx
	 Z95xOUd0EiUkFNdfiO2qEVQ5MhT6I16IUcUU2TjZbuaMq2sMFQqhQEGJEADUCda+XS
	 Cb3u9nmxdBk+H+Ybr+sCGZXrCamEHoZhNHWTtiZM7qVfeL63MVmTGInCN1F2/h4+cI
	 Np0TZOV4jHy0w==
Date: Sat, 12 Dec 2026 23:37:16 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org>
Cc: nanami@yosoro.hk, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?=
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <20261212233716.3220ab41@jic23-hlaptop>
In-Reply-To: <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
	<20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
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

On Sat, 12 Dec 2026 21:26:36 +0800
NanamiKite via B4 Relay <devnull+nanami.yosoro.hk@kernel.org> wrote:

> From: NanamiKite <nanami@yosoro.hk>
> 
> Add an I2C IIO driver for the QST QMI8658C 6-axis IMU [1], supporting
> 3-axis accelerometer, 3-axis gyroscope, and die temperature reads along
> with scale, shared 6DOF ODR configuration, and mount-matrix.
> 
> None of the existing drivers under drivers/iio/imu/ or the QST
> magnetometer drivers (qmc5883l, qmc6308) match this hardware: the
> QMI8658C uses the QST/FIS2108 register map (WHO_AM_I 0x05 at 0x00,
> CTRL1..CTRL9 at 0x02..0x0a, contiguous 16-bit output registers at
> 0x33..0x40, soft reset 0xb0 to 0x60, and coupled 6DOF/accel-only ODR
> encodings).

Entirely agree with Siratul that this is only needed in the cover letter.
It's about convincing us why you are going this way now rather than something
we need to keep in the git tree itself.

> 
> This initial submission covers I2C direct-mode reads with both sensors
> enabled while bound; hardware FIFO buffering and runtime PM are left for
> follow-up patches.
> 
> Link: https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datasheet%20Rev%20A%20%281%29.pdf # [1] datasheet
Datasheet: https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datasheet%20Rev%20A%20%281%29.pdf

would be better and is extensively used in some subsystems including IIO.

> Signed-off-by: NanamiKite <nanami@yosoro.hk>
https://sashiko.dev/#/patchset/20261212-qmi8658-v2-v2-0-05e7dc8d1a7d%40yosoro.hk

The first one looks valid. I'm less convinced on the second.

Just a couple of other things inline.
Thanks

Jonathan

> diff --git a/drivers/iio/imu/qmi8658.c b/drivers/iio/imu/qmi8658.c
> new file mode 100644
> index 000000000..e7ad4a2e7
> --- /dev/null
> +++ b/drivers/iio/imu/qmi8658.c

> +
> +#define QMI8658_REG_WHO_AM_I		0x00
> +#define QMI8658_REG_REVISION_ID		0x01
> +#define QMI8658_REG_CTRL1		0x02
> +#define QMI8658_REG_CTRL2		0x03
> +#define QMI8658_REG_CTRL3		0x04
> +#define QMI8658_REG_CTRL5		0x06
> +#define QMI8658_REG_CTRL7		0x08
> +#define QMI8658_REG_CTRL8		0x09
> +#define QMI8658_REG_CTRL9		0x0a
> +#define QMI8658_REG_STATUSINT		0x2d
> +#define QMI8658_REG_STATUS0		0x2e
> +#define QMI8658_REG_TEMP_L		0x33
> +#define QMI8658_REG_AX_L		0x35
> +#define QMI8658_REG_AY_L		0x37
> +#define QMI8658_REG_AZ_L		0x39
> +#define QMI8658_REG_GX_L		0x3b
> +#define QMI8658_REG_GY_L		0x3d
> +#define QMI8658_REG_GZ_L		0x3f
> +#define QMI8658_REG_GZ_H		0x40
> +#define QMI8658_REG_RESET		0x60
> +
> +#define QMI8658_CTRL1_ADDR_AI		BIT(6)
> +#define QMI8658_CTRL1_SENSOR_DISABLE	BIT(0)
This isn't too bad as not that many fields defined, but in general
I prefer when we group register address define and the fields within
it.  Tends to make things more scalable and ensure sensible name 
relationships between register and content.  Spacing tweaks can
help.  E.g.

#define QMI8658_REG_CTRL2		0x03
#define   QMI8658_CTRL2_ACCEL_FS_MASK	GENMASK(6, 4)
#define   QMI8658_CTRL2_ACCEL_ODR_MASK	GENMASK(3, 0)

If the fields have named values as well, us 4 spaces
as prefix for those and put them next the mask.

> +
> +#define QMI8658_CTRL2_ACCEL_FS_MASK	GENMASK(6, 4)
> +#define QMI8658_CTRL2_ACCEL_ODR_MASK	GENMASK(3, 0)
> +
> +#define QMI8658_CTRL3_GYRO_FS_MASK	GENMASK(6, 4)
> +#define QMI8658_CTRL3_GYRO_ODR_MASK	GENMASK(3, 0)
> +
> +#define QMI8658_CTRL7_GYRO_EN		BIT(1)
> +#define QMI8658_CTRL7_ACCEL_EN		BIT(0)
> +
> +#define QMI8658_STATUS0_GDA		BIT(1)
> +#define QMI8658_STATUS0_ADA		BIT(0)
> +#define QMI8658_STATUS0_DATA_READY	(QMI8658_STATUS0_ADA | QMI8658_STATUS0_GDA)
> +
> +#define QMI8658_WHO_AM_I_VAL		0x05
> +#define QMI8658_RESET_CMD		0xb0
> +


> +static int qmi8658_set_samp_freq(struct qmi8658_data *data, int val, int val2)
> +{
> +	unsigned int odr_field;
> +	u8 ctrl[2];
> +	int idx, ret;
> +
> +	idx = qmi8658_find_table_idx(qmi8658_samp_freqs,
> +				     ARRAY_SIZE(qmi8658_samp_freqs),
> +				     val, val2);
> +	if (idx < 0)
> +		return idx;
> +
> +	odr_field = QMI8658_ODR_6DOF_MIN_REG - idx;
> +
> +	guard(mutex)(&data->lock);
> +
> +	ctrl[0] = FIELD_PREP(QMI8658_CTRL2_ACCEL_FS_MASK, data->accel_fs_idx) |
> +		  FIELD_PREP(QMI8658_CTRL2_ACCEL_ODR_MASK, odr_field);
> +	ctrl[1] = FIELD_PREP(QMI8658_CTRL3_GYRO_FS_MASK, data->gyro_fs_idx) |
> +		  FIELD_PREP(QMI8658_CTRL3_GYRO_ODR_MASK, odr_field);

I might just have missed it, but if not I'd like to see some comment somewhere
to mention that the ODRs are kept in sync and why.

> +
> +	ret = regmap_bulk_write(data->regmap, QMI8658_REG_CTRL2,
> +				ctrl, ARRAY_SIZE(ctrl));
> +	if (ret)
> +		return ret;
> +
> +	data->odr_idx = idx;
> +
> +	return 0;
> +}


