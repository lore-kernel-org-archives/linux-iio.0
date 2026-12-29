Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534728;
	b=S3CQDpM3Sc/OXiiftoX7KMp+K/H3XYwx7WyuojKG7S3ycULAwCwNky2hy1hN1hbdPcc6
	 2x0eR3AasPJMYKZRKJkuQOfJuZCulpPYKt8wh5NKj8fZ47KPS2ITAwpi7OM9YX+bPNulr
	 nnGzw7QGpFrkOT0XydRKitSODVYeN8NpoYGhkFx3NUAYmQY3e80YdKKc+jQsZOSAqURxK
	 1NPEychGqpQAcJQTCCaYxNXIL/c6IH0F8/ocB3f8gvHOgNdVHVxaB+VFvAqqjEIYjDIch
	 VRSjv4UsTIJ2PkJOFf2iBVlCq235yx8Ve6zN6WWQ709lvLMwlaIIV5lKyyPDZ9yUjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534728;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:Content-Transfer-Encoding:Mime-Version:X-Mailer:References:
	 In-Reply-To;
	bh=YpE09tI/PG/8asnl6I9T54UWprxf2qr82Eq+6+Tw7PQ=;
	b=V6O0lfadeEbF4Jh84FxYJSogUdMcqmwBSQ8paHpZeW4qgkocaEeUeEFdf6ZrWf5SBGur
	 GU13CNaqhx0WSVrQou4T6VfIrZR4LTFkMk3ITonbl66No0lG7/Wh8xFgC9Esw7J6oG4rO
	 mWjGT/cU4HeMP6TE/+5ov9hHrJHXfz5/06aVZbjW+y/4sdLGLIfs2JiRvYTvlDPpeDFK3
	 QGTl2T+VTRHrr114JoXYWXC09pmeFEhRIvsnumWYiQfRF/lyJzF11TspSGibEdF/RuRxU
	 TTSiqO1mDtzfNpiHhS3CFjooaBt5GpBabBCUQK7QFplUAGygUD+KnWlizk+27D9hjMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=inWB+AYW;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=tE4B3nDm;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9E6606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 08:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=inWB+AYW;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=tE4B3nDm
DKIM-Signature: a=rsa-sha256; b=inWB+AYWQ95PsY6pKKsY3KwFssJKPBJUlNSAXc8ftaf6MWYj3hT2Y/YOup6gG/5IJjd6KLKF6tkVpnfTACOncyR1U9FpHtfQEZ2dz2M0CJWBksxyDEq8GJp3wks/9HRb5BSnUcZU+kemOBdlQzN2M0mFw9X6H0ZI9tclssFsHqXZeV51E7q2/Y4RH0Mmt3Y8W+tIM1dIBEoR1rtzWDDRAWyRx+3zyH5JRwI95VwVeDzfEbu2Di+4495McsfQoEinxN01k8M64O0H7cCpKvB86tzeYEaFIblbWZW9dhW8Ybd88WSdlPEKt9T3vg5Dn+4FkGCEwLTkd8DLOdoY9MjFuQ==; s=purelymail1; c=relaxed/simple; d=jakkapong.dev; v=1; bh=t2EcQtvOimPdqB/1jIIFv5DUt7ZvaOJxRWPbMHIhgSs=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=tE4B3nDmAfcRoS6fbY9LQuq9Ni58I2IN4P18mKoBdsTeSeZ+/5HYWjRJnAbzMg2OMqUVSsG78a3pHOpV7l1rOeOwyc20iNkEQgQqPA9fBzag3KSGNF9pKb3BUZZXiT7NeCHnDtfxhiFsd4lcYSM32wAI7RB0eBlLoNknOievTsEVsZrHpiAJD76TKY9sRye3eJRFuL2gPBW2lMXUJCPwFxNrNW/Bz8mMwfajaC91Ucj0+n1iucv2SYufz25Qb4XdL+ztY7gzkWSgBJqMvZKlvCjYoX2WlrZrdYAvm6ZJeSAKayQ7GKj+BebEZbUjw7lxvTedU57yH/1PqxziKEb3TQ==; s=purelymail1; c=relaxed/simple; d=purelymail.com; v=1; bh=t2EcQtvOimPdqB/1jIIFv5DUt7ZvaOJxRWPbMHIhgSs=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 196065039;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 29 Dec 2026 08:58:20 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 15:58:15 +0700
Message-Id: <DNX3C8RUCRKW.21I6W6Q140TJ0@jakkapong.dev>
Cc: "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Rob Herring"
 <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, <linux-iio@vger.kernel.org>,
 <devicetree@vger.kernel.org>
Subject: Re: [PATCH 2/2] iio: magnetometer: Add Bosch BMM350 driver
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Jonathan Cameron" <jic23@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: aerc 0.22.0
References: <cover.1797947225.git.me@jakkapong.dev>
 <893553c2247f0de388dc73965b76af5e66c047ee.1797947225.git.me@jakkapong.dev>
 <20261222171549.3788bbd0@jic23-hlaptop>
In-Reply-To: <20261222171549.3788bbd0@jic23-hlaptop>

Thanks for the review Jonathan,

>> This first version supports direct reads of the X, Y and Z axes at a fix=
ed
>> output data rate of 100 Hz with two-sample averaging. The VDD and VDDIO
>> supplies are enabled at probe, and the chip is put into suspend on remov=
al
>> and on system suspend. The interrupt pin, buffered capture, events and a
>> temperature channel are not supported yet.
>
> Don't bother listing what isn't supported in a patch. The part you have o=
n what
> is supported is enough.  Also, the supply and power management stuff is t=
oo
> much information.
>
> Looks to support i3c as well, so my earlier comment on sharing a dt bindi=
ng may
> not hold - however the binding doc should include i3c.
>
> https://sashiko.dev/#/patchset/cover.1797947225.git.me%40jakkapong.dev
> notes that the MAINTAINERS reference to this file was in previous patch.
> I agree that line should be added here.
>
> Various other valid looking feedback in here including things I missed.
>
I'll integrate them in v2, with i3c example in DT

>
>> diff --git a/drivers/iio/magnetometer/bmm350.c b/drivers/iio/magnetomete=
r/bmm350.c
>> new file mode 100644
>> index 0000000000000..d83e9d08c8130
>> --- /dev/null
>> +++ b/drivers/iio/magnetometer/bmm350.c
>
> I think we can drop the parts of this covered by the BSD-3-Clause SPDX
> statement.  Which is pretty much everything other than the copyright whic=
h
> you should make clear refers to the code in the library you are basing th=
is
> on, not this driver.  Usually that's done with a more specific reference =
along
> the lines of
>
>    * Aspects of maths and OTP layout based on ....
>    * Copyright (c)...
>
> quite a while back now tree wide patches dropped most of this boilerplate
> though there are still some copies left or that have been introduced in t=
he
> meantime.
>
> I'm assuming you aren't working for Bosch, in which case feel free to add
> your own copyright after this block if you like. Entirely up to you.
>
Updating copyright for v2

> Todo lists always end up out of date, so don't bother having one. Anyone =
who
> wants a feature list can take a look.
removing the comments on the missing features.

>> + */

>> +
>> +#include <linux/array_size.h>
>> +#include <linux/bitfield.h>
>> +#include <linux/bits.h>
>> +#include <linux/cleanup.h>
>> +#include <linux/delay.h>
>> +#include <linux/device.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/i2c.h>
>> +#include <linux/iio/iio.h>
>> +#include <linux/limits.h>
>> +#include <linux/math64.h>
>> +#include <linux/mod_devicetable.h>
>
> Check the many many recent posts on this. That header is going away.
> (look for replies by Uwe)
>
removing mod_devicetable.h for v2

>> +
>> +/* OTP field masks used by bmm350_update_comp(). */
>> +#define BMM350_OTP_LOW_BYTE_MASK	GENMASK(7, 0)
>> +#define BMM350_OTP_HIGH_BYTE_MASK	GENMASK(15, 8)
>> +#define BMM350_OTP_OFFSET_X_LOW_MASK	GENMASK(11, 0)
>> +#define BMM350_OTP_OFFSET_X_HIGH_MASK	GENMASK(15, 12)
>> +#define BMM350_OTP_OFFSET_Y_HIGH_MASK	GENMASK(11, 8)
>> +
>> +#define BMM350_AVG_MASK			GENMASK(5, 4)
> This should be named in a fashion that makes it obvious what register
> they are fields in .

> Define all the possible values, not just the ones that happen to be used.
> At the moment it looks like you are allowing through undefined values.
>
>> +#define BMM350_ODR_1_5625HZ		0x0a
>> +#define BMM350_AXIS_EN_ALL		GENMASK(2, 0)
>
> A common trick to avoid confusion of field and values is to use
> indentation.
>
> #define X_REG			0
> #define   X_FIELDY_MASK		GENMASK()
> #define     X_FIELDY_VALZ	3
>
> So that field masks are indented more than register addresses, values
> more again and everything is in one place for a given regsiter.
>

With your recommendation I'm renaming the variables and masks. With the aim
to be more self explanatory, moving from MSB/LSB mask notation to naming
them out right.

#define BMM350_OTP_WORD_TEMP			0x0d
#define   BMM350_OTP_TEMP_OFFSET_MASK		GENMASK(7, 0)
#define   BMM350_OTP_TEMP_SENS_MASK		GENMASK(15, 8)
#define BMM350_OTP_WORD_OFFSET_X_Y		0x0e
#define   BMM350_OTP_OFFSET_X_MASK		GENMASK(11, 0)
#define   BMM350_OTP_OFFSET_Y_MSB_MASK		GENMASK(15, 12)
#define BMM350_OTP_WORD_OFFSET_Y_Z		0x0f


>
>> +
>> +/*
>> + * Delays, in microseconds unless noted. The datasheet gives upper boun=
ds
>> + * (normal mode: 70 ms, magnetic reset: 8 ms); the others follow the Bo=
sch
>> + * SensorAPI.
>> + */
>> +#define BMM350_POR_DELAY_US		3000
>> +#define BMM350_SOFTRESET_DELAY_US	24000
>> +#define BMM350_SUSPEND_DELAY_US		6000
>> +#define BMM350_BR_DELAY_US		20000
>> +#define BMM350_FGR_DELAY_US		25000
>> +#define BMM350_NORMAL_DELAY_MS		100
>> +
>> +struct bmm350_comp {
>> +	s64 offset[3];
>> +	s64 sens[3];
>> +	s64 tco[3];
>> +	s64 tcs[3];
>> +	s64 cross[4];	/* X<-Y, Y<-X, Z<-X, Z<-Y */
>> +	s64 t_off;
>> +	s64 t_sens;
>> +	s64 t0;
>> +};
>> +
>> +struct bmm350_data {
>> +	struct i2c_client *client;
>> +	struct regmap *regmap;
>> +	/* Protects chip access and power-mode changes. */
>> +	struct mutex lock;
>> +	struct bmm350_comp comp;
>> +	/* DMA-safe buffer for I2C reads; keep it last. */
>> +	u8 rx_buf[BMM350_MAX_DATA_LEN + BMM350_DUMMY_BYTES] __aligned(IIO_DMA_=
MINALIGN);
>
> Why do you need a dma safe buffer?  This doesn't seem to be opting into t=
he i2c
> calls that need it. I think things get more interesting when you add i3c
> support, but for now, this isn't necessary.

removing DMA safe in v2

>> +};
>> +
>> +static const char * const bmm350_supplies[] =3D { "vdd", "vddio" };
>> +
>> +struct bmm350_odr {
>> +	int val;
>> +	int val2;
>> +	u8 reg;
>> +};
>> +
>> +static const struct bmm350_odr bmm350_odrs[] =3D {
>> +	{ 400, 0, 0x02 },
>
> Use defines for that first value. sot hat it matches up with=20
> where you use them elsewhere.  Or index this with an enum and
> look up the value from here for all places you currently use the
> value.
>
> That is replace BMM350_ODR_400HZ with
>
> bm350_odrs[ODR_400HZ].reg
>
>
doing enum for v2, update the stuct to something like
static const struct bmm350_odr bmm350_odrs[] =3D {
	[ODR_400HZ]	=3D { 400, 0, 0x02 },
	[ODR_200HZ]	=3D { 200, 0, 0x03 },
}

>> +
>> +static int bmm350_read_otp_word(struct bmm350_data *data, u8 word_addr,=
 u16 *word)
>> +{
>> +	struct regmap *regmap =3D data->regmap;
>> +	u8 command =3D BMM350_OTP_CMD_DIR_READ |
>> +		(word_addr & BMM350_OTP_WORD_ADDR_MASK);
>> +	unsigned int status =3D 0, msb, lsb;
>> +	int i, ret;
>> +
>> +	ret =3D regmap_write(regmap, BMM350_REG_OTP_CMD_REG, command);
>> +	if (ret)
>> +		return ret;
>> +
>> +	for (i =3D 0; i < BMM350_OTP_POLL_COUNT; i++) {
>> +		usleep_range(BMM350_OTP_POLL_US, BMM350_OTP_POLL_US + 100);
>
> fsleep() for all sleeps with slack.  Why do we need a sleep here? It is c=
ommon
> to not sleep before checking status because we may have been had the CPU =
go
> off and do some other work between the write and the first poll so perhap=
s
> it is already done.  As such I'd expect the sleep after the various check=
s not
> up here at the start of the for loop block.
>
replacing all sleep with fsleep,
moving sleep to behind checking for v2.

>> +		ret =3D regmap_read(regmap, BMM350_REG_OTP_STATUS_REG, &status);
>> +		if (ret)
>> +			return ret;
>> +		if (status & BMM350_OTP_STATUS_ERROR_MASK)
>> +			return -EIO;
>> +		if (status & BMM350_OTP_STATUS_CMD_DONE)
>> +			break;
>> +	}
>> +
>> +	if (!(status & BMM350_OTP_STATUS_CMD_DONE))
>> +		return -ETIMEDOUT;
>> +
>> +	ret =3D regmap_read(regmap, BMM350_REG_OTP_DATA_MSB_REG, &msb);
>> +	if (ret)
>> +		return ret;
>> +	ret =3D regmap_read(regmap, BMM350_REG_OTP_DATA_LSB_REG, &lsb);
>> +	if (ret)
>> +		return ret;
>
> Bulk read then an endian conversion?  That will be more performant and al=
so
> makes it clearer what this is doing.
>
regmap_bulk_read for v2

>> +
>> +static int bmm350_soft_reset(struct bmm350_data *data)
>> +{
>> +	unsigned int chip_id;
>> +	int ret;
>> +
>> +	/* The vendor API waits 3 ms after POR before soft resetting. */
>> +	fsleep(BMM350_POR_DELAY_US);
>> +
>> +	/* A soft reset makes OTP accessible again after a previous probe. */
>> +	ret =3D regmap_write(data->regmap, BMM350_REG_CMD, BMM350_CMD_SOFTRESE=
T);
>> +	if (ret)
>> +		return ret;
>> +
>> +	fsleep(BMM350_SOFTRESET_DELAY_US);
>> +	ret =3D regmap_read(data->regmap, BMM350_REG_CHIP_ID, &chip_id);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return chip_id =3D=3D BMM350_CHIP_ID ? 0 : -ENODEV;
>
> Generally we don't fail probe on a mismatch on chip_id because that preve=
nts
> DT fallback compatibles from working as expected if we get some future de=
vice
> that is full backwards compatible with this one.
removing chip_id check.
also removing them from DT in v2, as we will add the BMM350 support to
bmp150 instead of having its own binding.

>> +}
>> +
>> +/* 100 Hz, two-sample averaging, and all three axes. */
>> +static int bmm350_configure(struct bmm350_data *data)
>> +{
>> +	int ret;
>> +
>> +	ret =3D regmap_write(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET,
>> +			   FIELD_PREP(BMM350_AVG_MASK, BMM350_AVG_2) |
>> +			   FIELD_PREP(BMM350_ODR_MASK, BMM350_ODR_100HZ));
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_write(data->regmap, BMM350_REG_PMU_CMD_AXIS_EN,
>> +			    BMM350_AXIS_EN_ALL);
>> +}
>> +
>> +static int bmm350_init(struct bmm350_data *data)
>> +{
>> +	int ret;
>> +
>> +	ret =3D bmm350_soft_reset(data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret =3D bmm350_load_otp(data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret =3D bmm350_magnetic_reset(data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret =3D bmm350_configure(data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return bmm350_set_normal(data);
>> +}
>> +
>> +/* Raw sample to Q16 (uT or degrees C); the factors are stored x4. */
>
> If they are x4, how is this Q16?  Doesn't that make it Q14 / Q18 (I'm not=
 sure
> how this works) or something like that?
>
Only the conversion factor are stored as 4x actual value.
We shifted the multiplication result down by 2 position to bring it down to=
 real=20
value at q16.

>> +	int i;
>> +
>> +	for (i =3D 0; i < 4; i++)
>
> 	for (unsigned int i =3D 0; i < ...
>
Noted for all loop.

>> +static int bmm350_read_config(struct bmm350_data *data, u8 *odr, u8 *av=
g)
>> +{
>> +	unsigned int reg;
>> +	int ret;
>> +
>> +	ret =3D regmap_read(data->regmap, BMM350_REG_PMU_CMD_AGGR_SET, &reg);
>> +	if (ret)
>> +		return ret;
>> +
>> +	*odr =3D FIELD_GET(BMM350_ODR_MASK, reg);
>> +	*avg =3D FIELD_GET(BMM350_AVG_MASK, reg);
>> +	if (*odr < BMM350_ODR_400HZ || *odr > BMM350_ODR_1_5625HZ)
>
> See above for comment on defining all the values.  This briefly had me ve=
ry
> confused as only a couple of possible values in this range appeared to ex=
ist.
>
> You'll need them later anyway when you add control of this.
>
adding enums for all possible value in v2.


>> +		return -EIO;
>> +
>> +	return 0;
>> +}
>> +
>> +static int bmm350_read_odr(struct bmm350_data *data, int *val, int *val=
2)
>
> This one is perhaps complex enough to have a helper. (See below)
> I'd not do so but it is more marginal than the others.
>
Will revise the helpers for v2, They were mostly there for readability,
avoiding function calls with 3 lines of masks, and long variable names,
With the help of added enums, and better organized variables, I can clean
up a little more.

>> +{
>> +	u8 odr, avg;
>> +	int i, ret;
>> +
>> +	guard(mutex)(&data->lock);
>
> Blank line after guards. Makes them more obvious.
>
noted for all mutex lock

>> +static int bmm350_read_raw(struct iio_dev *indio_dev,
>> +			   const struct iio_chan_spec *chan, int *val,
>> +			   int *val2, long mask)
>> +{
>> +	struct bmm350_data *data =3D iio_priv(indio_dev);
>> +	int ret;
>> +
>> +	switch (mask) {
>> +	case IIO_CHAN_INFO_RAW:
>> +		ret =3D bmm350_read_axis(data, chan->address, val);
>> +		return ret ? ret : IIO_VAL_INT;
> If you want to do this, elvis operator
> 		return ret ?: IIO_VAL_INT;
> I'm equally happy with
>
> 		if (ret)
> 			return ret;
>
> 		return IIO_VAL_INT;
>
I will avoid elvis operator, was worrying about being concise.
Will modify as suggested in v2.

> The functions called are pretty small though so I'm not really convinced
> it is worth having them vs just having the code inline. E.g.
>
> 	case IIO_CHAN_INFO_RAW: {
> 		s32_values[3];
>
> 		guard(mutex)(&data->lock);
> 		ret =3D bmm350_read_xyz(data, values);
> 		if (ret)
> 			return ret;
>
> 		*val =3D values[axis];
>
> 		return IIO_VAL_INT;
> 	}
will revise in v2 as part of the readability.

>> +	ret =3D devm_add_action_or_reset(dev, bmm350_suspend_action, data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	i2c_set_clientdata(client, indio_dev);
>> +
>> +	indio_dev->info =3D &bmm350_info;
>> +	indio_dev->name =3D "bmm350";
>> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
>> +	indio_dev->channels =3D bmm350_channels;
>> +	indio_dev->num_channels =3D ARRAY_SIZE(bmm350_channels);
>> +
>> +	return devm_iio_device_register(dev, indio_dev);
>> +}
>> +
>> +static int bmm350_suspend(struct device *dev)
>> +{
>> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
>> +	struct bmm350_data *data =3D iio_priv(indio_dev);
>> +
>> +	guard(mutex)(&data->lock);
>> +
>> +	return bmm350_set_suspend(data);
>> +}
>> +
>> +static int bmm350_resume(struct device *dev)
>> +{
>> +	struct iio_dev *indio_dev =3D i2c_get_clientdata(to_i2c_client(dev));
>
> dev_get_drvdata()  That i2c client data goes in there is well enough know=
n
> that long ago most copies of the back and forth dance you have here were
> removed and replaced with the direct call.
>
direct call noted for v2.

>> +	struct bmm350_data *data =3D iio_priv(indio_dev);
>> +
>> +	guard(mutex)(&data->lock);
>> +
>> +	return bmm350_set_normal(data);
>> +}
>
>> +
>> +static DEFINE_SIMPLE_DEV_PM_OPS(bmm350_pm_ops, bmm350_suspend, bmm350_r=
esume);
>
> There is some sashiko feedback on what happens if the power lines are dis=
abled
> during suspend.  The device probably needs to cache and then restore sett=
ings.
>
> No power management is fine in an initial driver because this can get com=
plex!
>
Yeah.. I have some idea how it should work with in a state machine.
I hope to clean up the basic functionalities first before jumping there.=20
It would also be cleaner with a dedicated patch.

>> +
>> +static const struct i2c_device_id bmm350_id[] =3D {
>> +	{ .name =3D "bmm350" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(i2c, bmm350_id);
>> +
>> +static const struct of_device_id bmm350_of_match[] =3D {
>> +	{ .compatible =3D "bosch,bmm350" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, bmm350_of_match);
>> +
>> +static struct i2c_driver bmm350_driver =3D {
>> +	.driver =3D {
>> +		.name =3D "bmm350",
>> +		.of_match_table =3D bmm350_of_match,
>> +		.pm =3D &bmm350_pm_ops,
>
> Sashiko got that this needs pm_sleep_ptr() to allow the unused structures
> to be dropped if power management isn't built.
>
adding pm_sleep_ptr() for v2


--=20
Best regards,
Jakkapong Saksrisuwan

