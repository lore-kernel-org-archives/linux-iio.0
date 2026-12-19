Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684980;
	b=GFlXqFFqE1KiSwI3/o1G87ewfsgbmDEEHny3PHEsRbeWrt73ILQYIfhwJd/MLdNdcvKO
	 /RqRkmXMzE+jT2YaFKeuWfUpRQT0Y13Xvgoj+kvk4IVFRbqOau8ZF5wzlIVoqWRBJXf2f
	 Uy9BkIlATie3SexWfisDSQ5ptm1DM7dR226VKe456BAfrJSaHohyQ9ERwSO9vqg2wy4dY
	 Sht7gkNKZE2soqqhValLN7RGp4JtIPxvvKEtNMUzFF/YsGw8o0OZRcus486Hb+mQB68de
	 cCKkcXn6jREFrkFI7m4jLL/bZtWv8bfbXZtlotRwrQdfn4gNMHbV8ir+SxKZ8wAxuRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PvSy3h0uPZ72pVeZfKbsB3J5Do35Fn7KK3IlVoxG1bQ=;
	b=I/twv6ieWErYfJQG/CF+SfZQpTgDp2s98SsGtN1oEgB/qD0ctrpOwJgwXP/fMfGbCZ2Y
	 TnPVSpx3fTcPK3mQMMda2ILySh6PxLjtW0qcbwifkbFDyAWU13rwEB6ZZnNw6szrkuVAq
	 441Gx5KyX8M6SZILcj1pmdfymhrmiOGWel14XcDdQdli/aR7yam2Y1wdx3unkqIH9GlPZ
	 9CRTJ5Do/h7vA5oFR4PszEDeCIzV6mFLkBEs8zJUUssqkpSWMd61lRK3pt5Tw7GlWBquh
	 5c/Q9d/+IaVeMUE+MOYR3ISdq5cdz6xPhGVccrXrB2Y/4IX/JQCfOnlREMssuLLs6Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQiDGMjr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F77D606A332
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 12:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQiDGMjr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E2C1F000D9;
	Sat, 19 Dec 2026 12:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684980;
	bh=PvSy3h0uPZ72pVeZfKbsB3J5Do35Fn7KK3IlVoxG1bQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KQiDGMjrpb6VOvXSm3BoKdnHEZ/4EFFZ9ZSJFsH5QygrWXQX8bxsH/gdnJ6fM9MLR
	 Wilm9Syd22eNV5BxRW+goHYVldn/9TByzuJh3YCSPSK/daNXQJjlv/PCSWBY/OS/0q
	 39mMMHFA8x9Osv1IsGcVKe9rIoJrVhFlt8++eiimjNg2UJRE5ZQpkdeEPYDC6rl1qf
	 ITVXenBdx286YHs0KuWRuKZt6pHI2nDm43KOR9hq0G4bkzmo/fdRgNioQFwS2IFrk2
	 Gg4ecMx3x196wdvoW8KHeTseZ/lSE6hwpWFSDmQbAu5V/VXgQrOmHYlI99xAHklB/E
	 F+JvTcWzRaBUQ==
Date: Sat, 19 Dec 2026 13:56:18 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: mohammedryn <mohammedrah1289@gmail.com>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Subject: Re: [RFC PATCH] iio: imu: st_lsm6dsx: Add ISM330DHCX 4000 dps gyro
 scale
Message-ID: <ayZ-8qCQhGl1Vgle@lore-desk>
References: <20261129195658.198953-1-mohammedrah1289@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xPTNFY8A9yxgYj2u"
Content-Disposition: inline
In-Reply-To: <20261129195658.198953-1-mohammedrah1289@gmail.com>

--xPTNFY8A9yxgYj2u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Nov 30, mohammedryn wrote:
> The ISM330DHCX supports a 4000 dps gyroscope full scale with a
> sensitivity of 140 mdps/LSB. The shared st_lsm6dsx scale table tops out
> at 2000 dps, so users cannot select the additional range through IIO.
>=20
> Select a dedicated scale table for the ISM330DHCX gyroscope. Include
> FS_4000 in the full-scale mask so that selecting any of the existing
> scales clears it. Leave the output data rate bits outside the mask.
>=20
> Check the OIS control mode before enabling FS_4000. ST AN5398 documents
> that CTRL1_OIS.OIS_EN_SPI2 reads zero when CTRL7_G selects primary
> interface control. In that mode check CTRL7_G.OIS_ON. In auxiliary
> control mode check OIS_EN_SPI2. Return -EBUSY when OIS is enabled.
>=20
> Link: https://www.st.com/resource/en/datasheet/ism330dhcx.pdf
> Link: https://www.st.com/resource/en/application_note/DM00653793-.pdf
> Signed-off-by: mohammedryn <mohammedrah1289@gmail.com>
> ---
> Is checking the OIS state when selecting 4000 dps sufficient for
> this driver, or should the range be restricted further on boards
> where a separate auxiliary SPI controller can enable OIS later?
>=20
> Tested on a Raspberry Pi 5 with a SmartElex ISM330DHCX breakout on
> I2C bus 1 at 0x6b. The driver change was backported to the running
> Ubuntu 6.8.0-1056-raspi kernel for this test. With OIS disabled, sysfs
> accepted all five scales. Switching 2000 -> 4000 -> 2000 dps wrote
> CTRL2_G values 0x0c -> 0x01 -> 0x0c. The I2C trace showed reads of
> both OIS control registers before the 4000 dps write, and direct
> reads returned raw samples from all three gyro axes at 4000 dps.
>=20
> The core, I2C and SPI objects built with W=3D1. A host harness with
> simulated registers checked OIS rejection in both control modes,
> I/O errors, the four existing scales and preservation of the output
> data rate bits. OIS-on behavior and angular accuracy at high speed
> were not measured on hardware.
>=20
> AI assistance was used to trace the scale path, draft the driver
> change and changelog, and build the host regression harness.
>=20
>  drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h      |  4 +-
>  drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c | 67 ++++++++++++++++++--
>  2 files changed, 63 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h b/drivers/iio/imu/st=
_lsm6dsx/st_lsm6dsx.h
> index 767aadfe7..1df14b20a 100644
> --- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h
> +++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx.h
> @@ -154,7 +154,7 @@ struct st_lsm6dsx_fs {
>  	u8 val;
>  };
> =20
> -#define ST_LSM6DSX_FS_LIST_SIZE		4
> +#define ST_LSM6DSX_FS_LIST_SIZE		5
>  struct st_lsm6dsx_fs_table_entry {
>  	struct st_lsm6dsx_reg reg;
> =20
> @@ -413,6 +413,7 @@ enum st_lsm6dsx_fifo_mode {
>   * @name: Sensor name.
>   * @id: Sensor identifier.
>   * @hw: Pointer to instance of struct st_lsm6dsx_hw.
> + * @fs_table: Full-scale settings for the primary accelerometer or gyros=
cope.
>   * @gain: Configured sensor sensitivity.
>   * @odr: Output data rate of the sensor [mHz].
>   * hwfifo_odr_mHz: Batch data rate for hardware FIFO [mHz]
> @@ -427,6 +428,7 @@ struct st_lsm6dsx_sensor {
>  	char name[32];
>  	enum st_lsm6dsx_sensor_id id;
>  	struct st_lsm6dsx_hw *hw;
> +	const struct st_lsm6dsx_fs_table_entry *fs_table;

I do not think we need it, we can just add the new fs value in
st_lsm6dsx_sensor_settings array for ISM330DHCX and report it to userspace
according to the device model and if OIS is not running, right?

> =20
>  	u32 gain;
>  	u32 odr;
> diff --git a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c b/drivers/iio/i=
mu/st_lsm6dsx/st_lsm6dsx_core.c
> index 90f87a808..ffae3e727 100644
> --- a/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c
> +++ b/drivers/iio/imu/st_lsm6dsx/st_lsm6dsx_core.c
> @@ -178,6 +178,28 @@ static const struct iio_chan_spec st_lsm6dsx_fusion_=
channels[] =3D {
>  	IIO_CHAN_SOFT_TIMESTAMP(1),
>  };
> =20
> +#define ST_ISM330DHCX_REG_CTRL7_G	0x16
> +#define ST_ISM330DHCX_OIS_ON_EN		BIT(2)
> +#define ST_ISM330DHCX_OIS_ON		BIT(0)
> +#define ST_ISM330DHCX_REG_CTRL1_OIS	0x70
> +#define ST_ISM330DHCX_OIS_EN_SPI2	BIT(0)
> +#define ST_ISM330DHCX_FS_4000		BIT(0)
> +
> +static const struct st_lsm6dsx_fs_table_entry ism330dhcx_gyro_fs =3D {
> +	.reg =3D {
> +		.addr =3D 0x11,
> +		.mask =3D GENMASK(3, 0),
> +	},
> +	.fs_avl =3D {
> +		{ IIO_DEGREE_TO_RAD(8750000), 0x00 },
> +		{ IIO_DEGREE_TO_RAD(17500000), 0x04 },
> +		{ IIO_DEGREE_TO_RAD(35000000), 0x08 },
> +		{ IIO_DEGREE_TO_RAD(70000000), 0x0c },
> +		{ IIO_DEGREE_TO_RAD(140000000), ST_ISM330DHCX_FS_4000 },
> +	},
> +	.fs_len =3D 5,
> +};
> +
>  static const struct st_lsm6dsx_settings st_lsm6dsx_sensor_settings[] =3D=
 {
>  	{
>  		.reset =3D {
> @@ -1748,14 +1770,35 @@ static int st_lsm6dsx_check_whoami(struct st_lsm6=
dsx_hw *hw, int id,
>  	return 0;
>  }
> =20
> +static int st_ism330dhcx_check_ois(struct st_lsm6dsx_hw *hw)
> +{
> +	u8 val;
> +	int err;
> +
> +	err =3D st_lsm6dsx_read_locked(hw, ST_ISM330DHCX_REG_CTRL7_G,
> +				    &val, sizeof(val));
> +	if (err < 0)
> +		return err;
> +
> +	/* OIS_EN_SPI2 reads as zero in primary-interface control mode. */
> +	if (val & ST_ISM330DHCX_OIS_ON_EN)
> +		return val & ST_ISM330DHCX_OIS_ON ? -EBUSY : 0;
> +
> +	err =3D st_lsm6dsx_read_locked(hw, ST_ISM330DHCX_REG_CTRL1_OIS,
> +				    &val, sizeof(val));
> +	if (err < 0)
> +		return err;
> +
> +	return val & ST_ISM330DHCX_OIS_EN_SPI2 ? -EBUSY : 0;
> +}
> +
>  static int st_lsm6dsx_set_full_scale(struct st_lsm6dsx_sensor *sensor,
>  				     u32 gain)
>  {
> -	const struct st_lsm6dsx_fs_table_entry *fs_table;
> +	const struct st_lsm6dsx_fs_table_entry *fs_table =3D sensor->fs_table;
>  	unsigned int data;
>  	int i, err;
> =20
> -	fs_table =3D &sensor->hw->settings->fs_table[sensor->id];
>  	for (i =3D 0; i < fs_table->fs_len; i++) {
>  		if (fs_table->fs_avl[i].gain =3D=3D gain)
>  			break;
> @@ -1764,6 +1807,13 @@ static int st_lsm6dsx_set_full_scale(struct st_lsm=
6dsx_sensor *sensor,
>  	if (i =3D=3D fs_table->fs_len)
>  		return -EINVAL;
> =20
> +	if (fs_table =3D=3D &ism330dhcx_gyro_fs &&
> +	    fs_table->fs_avl[i].val =3D=3D ST_ISM330DHCX_FS_4000) {
> +		err =3D st_ism330dhcx_check_ois(sensor->hw);

I guess we need this check in st_lsm6dsx_sysfs_scale_avail(). What do you
think?

Regards,
Lorenzo

> +		if (err)
> +			return err;
> +	}
> +
>  	data =3D ST_LSM6DSX_SHIFT_VAL(fs_table->fs_avl[i].val,
>  				    fs_table->reg.mask);
>  	err =3D st_lsm6dsx_update_bits_locked(sensor->hw, fs_table->reg.addr,
> @@ -2326,11 +2376,9 @@ static ssize_t st_lsm6dsx_sysfs_scale_avail(struct=
 device *dev,
>  					    char *buf)
>  {
>  	struct st_lsm6dsx_sensor *sensor =3D iio_priv(dev_to_iio_dev(dev));
> -	const struct st_lsm6dsx_fs_table_entry *fs_table;
> -	struct st_lsm6dsx_hw *hw =3D sensor->hw;
> +	const struct st_lsm6dsx_fs_table_entry *fs_table =3D sensor->fs_table;
>  	int i, len =3D 0;
> =20
> -	fs_table =3D &hw->settings->fs_table[sensor->id];
>  	for (i =3D 0; i < fs_table->fs_len; i++)
>  	     len +=3D sysfs_emit_at(buf, len, "0.%09u%c",
>  				  fs_table->fs_avl[i].gain,
> @@ -2637,6 +2685,7 @@ static int st_lsm6dsx_init_device(struct st_lsm6dsx=
_hw *hw)
> =20
>  static struct iio_dev *st_lsm6dsx_alloc_iiodev(struct st_lsm6dsx_hw *hw,
>  					       enum st_lsm6dsx_sensor_id id,
> +					       unsigned int hw_id,
>  					       const char *name)
>  {
>  	struct st_lsm6dsx_sensor *sensor;
> @@ -2656,7 +2705,11 @@ static struct iio_dev *st_lsm6dsx_alloc_iiodev(str=
uct st_lsm6dsx_hw *hw,
>  	sensor->hw =3D hw;
>  	sensor->odr =3D hw->settings->odr_table[id].odr_avl[0].milli_hz;
>  	sensor->hwfifo_odr_mHz =3D sensor->odr;
> -	sensor->gain =3D hw->settings->fs_table[id].fs_avl[0].gain;
> +	if (hw_id =3D=3D ST_ISM330DHCX_ID && id =3D=3D ST_LSM6DSX_ID_GYRO)
> +		sensor->fs_table =3D &ism330dhcx_gyro_fs;
> +	else
> +		sensor->fs_table =3D &hw->settings->fs_table[id];
> +	sensor->gain =3D sensor->fs_table->fs_avl[0].gain;
>  	sensor->watermark =3D 1;
> =20
>  	switch (id) {
> @@ -2951,7 +3004,7 @@ int st_lsm6dsx_probe(struct device *dev, int irq, i=
nt hw_id,
>  		return err;
> =20
>  	for (i =3D 0; i < ST_LSM6DSX_ID_EXT0; i++) {
> -		hw->iio_devs[i] =3D st_lsm6dsx_alloc_iiodev(hw, i, name);
> +		hw->iio_devs[i] =3D st_lsm6dsx_alloc_iiodev(hw, i, hw_id, name);
>  		if (!hw->iio_devs[i])
>  			return -ENOMEM;
>  	}
> base-commit: 7083dbb93943f4a468d35bbdb4f1d523a3069f2b
>=20
> --=20
> 2.34.1
>=20
>=20

--xPTNFY8A9yxgYj2u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZ+8gAKCRA6cBh0uS2t
rERcAQCEInrEpKMwKT9jOfxlGGwPbbp1qVymYqKJ7wQkR4UgZQD/VJQp8PvoqCBL
CwpUD+aIRV0Gq7Lp1j9wOVV3rPxpcQ0=
=r5zl
-----END PGP SIGNATURE-----

--xPTNFY8A9yxgYj2u--
