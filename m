Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091950;
	b=SeNWJhYt77C5eh6sm4/C8PBWkzEX5PzT9M6HZGoimnpXuiv53WAuM2TBoWp3UHmFUZPY
	 JP6kumH5DF6GVHHI5A4H5fhP1APac/R/fbyo7ELZP0amLbyvP1WqwB06lI1xpRxAswv43
	 4ItyUErCRQ/nmw+DKVttR6udghFIFc6IRGjrrgaR1w6gTXx02ningQubkA7n52jD6twtB
	 6kb2OP665jiWDmYPXpBJgfL2NCVdYtenllza8XoXjUzbmBaamAibbRN/EQHigDXDtqOrp
	 3m047207M8QeipPJ4BtFGoM/156+Jr3dnDo0wuy1UrNJs+6vV7KO44soh3wUvrntP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091950;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GNlhQJkH9DDbwBGmDnWyMGZOpaTmkTq8CG3zE/ftpP0=;
	b=pAeuWnJi5z9t1TiXkZATfzH9cHpGJSUw5z3KUA0nkOBir1Pdwwr2YNaoGP+Be9fcDamQ
	 N9VfQm8bINF2+HV+ycRcc7IC5wFhFnY1imwnanEGfEKaMpptbTSyBHbbJyH9WtOym7p+4
	 J4Wh5q06dkd26JkWoehexNpSynZNTzgKcmvmL6ZZ+e8hVrS9OuilCrvCa6Ese0s6MGWBy
	 KZqfvZGldbvHvpLC3JhTkspHARbaNEBHcR3a4Hny2w4FB7Osuf1sKzsvgAcnbQqE4l3Pv
	 gGstHU46XNbUToXsFwfRVx1f6noZ1VVME/sDr5eoCIhuX7z4q90lAQpazcet8cbBamw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CBREvoMq;
	arc=none smtp.remote-ip=91.218.175.104
Received: from mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1265D606A325
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1265D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CBREvoMq
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JiQ2YwZQz6ON0sbGtbQhCGRO5G/DWXECrVuubC0Lcfg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797091947; v=1; x=1797696747;
 b=CBREvoMqXctGDEKD7YC6bwy3NewL/9zZ0jNEK6fUNRH2O/5fNV0BP/ehdial8gNSUuk+Mv79
 0QIyIOq0777gu6yIss+qqBBqTlG9WsrT6G+8c0xm1/vuwhXCxG6Dj9YLfyFDnBTbuZxUbdpZDDZ
 8vcmZkJnX84b914/pIFFnzww=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0234226b9e69320;
	Sat, 12 Dec 2026 16:12:26 +0000
X-Mizu-Trace-ID: d0234226b9e69320
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/2] iio: imu: Add driver for QST QMI8658C
From: Siratul Islam <siratul.islam@linux.dev>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
 <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
Date: Sat, 12 Dec 2026 22:12:04 +0600
Message-Id: <179709192435.8936.17878739446845630260.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797091939; l=5568;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=JiQ2YwZQz6ON0sbGtbQhCGRO5G/DWXECrVuubC0Lcfg=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QOeajfsaQW/g3T6/BJeG0e6SXhjq6iI2JMQQMrT6R0ZHMG2JOqVt47q5mEb+15gUxc5I0GHDku7
 duZ0Vj81iXQM=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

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
> 
> This initial submission covers I2C direct-mode reads with both sensors
> enabled while bound; hardware FIFO buffering and runtime PM are left for
> follow-up patches.
I thikng the reasoning for a new driver in the cover letter should be
enough.
> 
> Link: https://www.qstcorp.com/upload/pdf/202210/13-52-27%20QMI8658C%20Datasheet%20Rev%20A%20%281%29.pdf # [1] datasheet
> Signed-off-by: NanamiKite <nanami@yosoro.hk>
>
...
> +#define QMI8658_WHO_AM_I_VAL		0x05
> +#define QMI8658_RESET_CMD		0xb0
> +
> +#define QMI8658_RESET_DELAY_MS		20
Why define this as MS but the following as US?
> +#define QMI8658_READY_POLL_US		(10 * USEC_PER_MSEC)
> +#define QMI8658_READY_TIMEOUT_US	(500 * USEC_PER_MSEC)
> +
> +#define QMI8658_TEMP_SENSITIVITY	256
> +#define QMI8658_ODR_6DOF_MIN_REG	8
> +
> +#define QMI8658_DEFAULT_ACCEL_FS_IDX	0 /* +/-2 g */
> +#define QMI8658_DEFAULT_GYRO_FS_IDX	4 /* +/-256 dps */
> +#define QMI8658_DEFAULT_ODR_IDX		3 /* 224.2 Hz */
> +
...
> +
> +static const struct regmap_range qmi8658_volatile_ranges[] = {
> +	regmap_reg_range(QMI8658_REG_WHO_AM_I, QMI8658_REG_REVISION_ID),
You sure these are volatile?
> +	regmap_reg_range(QMI8658_REG_CTRL9, QMI8658_REG_CTRL9),
> +	regmap_reg_range(QMI8658_REG_STATUSINT, QMI8658_REG_GZ_H),
> +	regmap_reg_range(QMI8658_REG_RESET, QMI8658_REG_RESET),
This too?
> +};
> +
> +static const struct regmap_access_table qmi8658_volatile_table = {
> +	.yes_ranges = qmi8658_volatile_ranges,
> +	.n_yes_ranges = ARRAY_SIZE(qmi8658_volatile_ranges),
> +};
> +
...
> +
> +static int qmi8658_set_samp_freq(struct qmi8658_data *data, int val, int val2)
> +{
> +	unsigned int odr_field;
> +	u8 ctrl[2];
> +	int idx, ret;
Reverse xmas tree. Or if you like the "int ret" to be the last, declare
it separately.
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
> +
...
> +
> +static const struct iio_info qmi8658_info = {
> +	.read_raw = qmi8658_read_raw,
> +	.write_raw = qmi8658_write_raw,
> +	.write_raw_get_fmt = qmi8658_write_raw_get_fmt,
> +	.read_avail = qmi8658_read_avail,
> +};
> +
> +static void qmi8658_power_down(void *ctx)
> +{
> +	struct qmi8658_data *data = ctx;
> +	struct regmap *map = data->regmap;
> +
> +	regmap_write(map, QMI8658_REG_CTRL7, 0);
Could this "0" be more readable as a define or with a comment?
> +	regmap_write(map, QMI8658_REG_CTRL1, QMI8658_CTRL1_SENSOR_DISABLE);
> +}
> +
> +
...
> +	/* Soft reset: ~200 us startup (Section 3.3.1) + max 15 ms init (Table 7, Section 7.4) */
> +	fsleep(QMI8658_RESET_DELAY_MS * USEC_PER_MSEC);
You can do this multiplication at the definition instead of callsite.
> +
> +	ret = regcache_drop_region(map, QMI8658_REG_CTRL1, QMI8658_REG_CTRL8);
> +	if (ret)
> +		return ret;
> +
> +	/* Enable auto-increment and clear default big-endian bit */
> +	ret = regmap_write(map, QMI8658_REG_CTRL1, QMI8658_CTRL1_ADDR_AI);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to configure CTRL1\n");
> +
...
> +	ret = devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
> +
> +	/* POR: ~200 us startup (Section 3.3.1) + max 15 ms init (Table 7, Section 7.4) */
> +	fsleep(QMI8658_RESET_DELAY_MS * USEC_PER_MSEC);
Ditto
> +
> +	ret = qmi8658_chip_init(data);
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, qmi8658_power_down, data);
> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name = "qmi8658c";
> +	indio_dev->info = &qmi8658_info;
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = qmi8658_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(qmi8658_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static const struct of_device_id qmi8658_of_match[] = {
> +	{ .compatible = "qstcorp,qmi8658c" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, qmi8658_of_match);
> +
> +static const struct i2c_device_id qmi8658_id[] = {
> +	{ .name = "qmi8658c" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, qmi8658_id);
> +
> +static struct i2c_driver qmi8658_driver = {
> +	.driver = {
> +		.name = "qmi8658",
The part you are adding support for is "QMI8658C". So it should say that
here as well as in the filename.

-- 
Best regards,
Sirat

