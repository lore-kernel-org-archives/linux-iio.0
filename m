Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157702;
	b=zDHk9ek8QM7jHxJRx5ZB/NqZw+6uOZ9P2NvPhUICiR9XBkqaLq7MyLyGE3DKVIXmLddf
	 yeAV7ZuURBJ9D+q5NQAdp1OXC1A1JO0rX3GFARlHSAZcMfmW31GBNS3kncie954tGtisR
	 z686nAJM0RjjvS+c7ABS/8P6UQUrHQ49ozVqsn9/J7Yzb5HHykmYaBADzVHOp32eNChWS
	 0buYrs5H9ApdIAfZcDXlAgJ0Rbl6Zwzkx2nauVm+7UsVgm6lY91UtcZnwrHUelvAoYTqK
	 gJFdAIxdJsFBYy55Iy7tq7TWf2LZwtLKXZVIwlXSBR8L2PqhxjkccbnEgTzlHbdtC3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157702;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=dTmxLSa5PkjVqZlSUzMP++WHtavd1xl9zEcL6AptMUY=;
	b=YMSwl72UIIy+olJEoXAL8dSlCNYmQT5K6MeG3QrfnvZptGg1313ByWS87uHSzknurScR
	 Tr1FIrm16AbWF4WPD9jQrcPuO6BK86lAN5gdgQqo+WheSvwWbWIj5L1eC+AB0f7NCEBvK
	 AP8dp6ErDLjKYeihWeaRSJLyi6LEMDgWRcKVqLU5SMyI6ezQhx3xZFmj0WpYwBWQoiJH7
	 PESIoF/0/CvSPJawyHg7vD/U1QB7YCRODlZDnDHPdZ9AqDpfeC7siQIDwrPEBoYCzED2Y
	 wvNFoyhLrSMyWQJJr2hW2NmzdV4d+tghgqi/Xlo/xI90VNceaZb6bwLRzuaRI6OA5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xh36HZ7+;
	arc=none smtp.remote-ip=91.218.175.111
Received: from mta0.migadu.com (out-111.mta0.migadu.com [91.218.175.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF9E606A329
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 10:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xh36HZ7+
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0JQl+bj2FYeNXmDGu3CulR3SSPsRaKglTXo/3tf+0iM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797157694; v=1; x=1797762494;
 b=xh36HZ7+UjaNT7CbIEKQrIxs7VclHB7Hrd0y0xlfPYa7qULsUTgaBfylp/w/yVCYYYqPUfHs
 TRiFnNyGtV+4TYvUvesGzdDMsYlGXVDaFqatDHbJXFAPPMNxre1McVYZxZDzZPgn8JkfW09en2O
 n8HpUua/q24iKRpI8ZmT/mFU=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 047266d23255b75f;
	Sun, 13 Dec 2026 10:28:13 +0000
X-Mizu-Trace-ID: 047266d23255b75f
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
Date: Sun, 13 Dec 2026 10:28:08 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Siratul Islam" <siratul.islam@linux.dev>
Message-ID: <6f803c6f182c02df3cc07a97316d67f26ab88ae1@linux.dev>
TLS-Required: No
Subject: Re: [PATCH v2 2/2] iio: imu: Add driver for QST QMI8658C
To: "NanamiKite" <nanami@yosoro.hk>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, "=?utf-8?B?TnVubyBTw6E=?=" <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "=?utf-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?="
 <u.kleine-koenig@baylibre.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_84A3908D2864007945537425302295000005@qq.com>
References: <20261212-qmi8658-v2-v2-0-05e7dc8d1a7d@yosoro.hk>
 <20261212-qmi8658-v2-v2-2-05e7dc8d1a7d@yosoro.hk>
 <179709192435.8936.17878739446845630260.b4-review@b4>
 <tencent_84A3908D2864007945537425302295000005@qq.com>

December 13, 2026 at 1:28 PM, "NanamiKite" <nanami@yosoro.hk> wrote:


>=20
>=20Hi Sirat,
>=20
>=20On Sat, 12 Dec 2026 22:12:04 +0600, Siratul Islam wrote:
>=20
...
>=20
> >=20
>=20> +static const struct regmap_range qmi8658_volatile_ranges[] =3D {
> >  + regmap_reg_range(QMI8658_REG_WHO_AM_I, QMI8658_REG_REVISION_ID),
> >  You sure these are volatile?
> >  + regmap_reg_range(QMI8658_REG_CTRL9, QMI8658_REG_CTRL9),
> >  + regmap_reg_range(QMI8658_REG_STATUSINT, QMI8658_REG_GZ_H),
> >  + regmap_reg_range(QMI8658_REG_RESET, QMI8658_REG_RESET),
> >  This too?
> >  +};
> >=20
>=20Good catch on WHO_AM_I and REVISION_ID: they are fixed read-only IDs,
> so I'll drop that range from qmi8658_volatile_ranges[] in v3.
>=20
>=20For QMI8658_REG_RESET (0x60), I think it needs to stay volatile: it i=
s
> in wr_table and triggers a self-clearing soft reset on writing 0xb0
> (Table 27), outside regcache_drop_region(CTRL1, CTRL8). Keeping it
> volatile prevents REGCACHE_MAPLE from caching 0x60 =3D 0xb0 and replayi=
ng
> a reset if regcache_sync() is used later (e.g. for PM).
>=20
Write=20only registers should not generally be in volatile table. Why doe=
s this have to=20
stay=20outside regcache_drop_region anyway? Is it possible to do=20
regcache_drop_region(map,=20QMI8658_REG_CTRL1, QMI8658_REG_RESET); ?
Also regcache_sync() is not used so I don't think it's a problem for toda=
y.
> >=20
>=20> +static int qmi8658_set_samp_freq(struct qmi8658_data *data, int va=
l, int val2)
> >  +{
...
> >=20
>=20> +static struct i2c_driver qmi8658_driver =3D {
> >  + .driver =3D {
> >  + .name =3D "qmi8658",
> >  The part you are adding support for is "QMI8658C". So it should say =
that
> >  here as well as in the filename.
> >=20
>=20Using "qmi8658" for the filename, Kconfig symbol, and driver name whi=
le
> keeping "qmi8658c" for compatible, i2c_device_id, and indio_dev->name
> was intentional: comparing the QMI8658A (13-52-25 Rev A) and QMI8658C
> (13-52-27 Rev A) datasheets, both chips share WHO_AM_I =3D 0x05, the sa=
me
> register layout, and the same 28.025..7174.4 Hz 6DOF ODR table,
> differing for 6-axis operation only in gFS =3D 0b111 (+/-2048 dps on
> QMI8658A vs NA on QMI8658C). Keeping the base "qmi8658" name for the
> driver and module seemed cleaner given that overlap, though I'm happy
> to switch to "qmi8658c" if that's preferred.
>=20
Ideally=20the driver gets named after the first actual part it adds suppo=
rt for.=20
In=20your case, it's qmi8658c. Whether the qmi8658a could use this same d=
river is a question=20
for=20when someone wants to add support for it. Even if you (or someone e=
lse) add support=20
for=20qmi8658a in the future, it's completely fine that the driver is cal=
led qmi8658c.=20
You=20can take a look for example at the BMP280 driver and see how it sup=
ports much more=20
than=20the bmp280 device.
> Thanks,
> NanamiKite
>

--
Best regards,
Sirat
