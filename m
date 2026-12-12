Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091053;
	b=Cwgy/ms9ywjUSvxjemS7VHYDZ3/yxGjoqkKKvyPfpIvkzsRDxwoMoY7f02ke7CxvQQQa
	 +/jM2YqwDFwcB3Cfw8a2KutJQMUDmdr3OB3HETIsStEK7nVnvUAh6z20xeWLDJ+sF7ui+
	 1Wu1HkCJ+JPsXxCeayAGG138BrVEEscbbmwMiE9EBNoqb1ZExZs/R/lvrlRyqPe0z2yWU
	 Lac7OoT/nSvtNKG14trz9+rFeutmKw1tVYmH1EZNvcKIr1vRkvB2wFRDR3WYHHt+TjPHh
	 Kr0gFMKlwGK2ncSi/VL36KUoBq2qug0I9hQ4PTBFp4HueMrUIktZEC3NIGDTrOmHtJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091053;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:In-Reply-To:Subject:From:To:X-Mailer:
	 References;
	bh=X4o6W06VbsA0/8LPaagzmPDDjGWkQpgObSqMuR9CspM=;
	b=fWH55+SIoCMLEckhOdpXx578S+2btWqLPHn622NqJpU8R+EzXvPc8KONmz0vYTj/Pfaq
	 bEP5F1CdYQcr7UuiAqrIaqFl8e0GOofKE6Q2fqb8yE3SEgBNbznpsypN6z16rrQnX4SfR
	 pN7vjtYORLPJOp44tA+zySggyTOCY3cJs2ssIV1wkN13r6VAUg4LrZmX+acwriSlShktq
	 awBYSeaDMCb/lWwprCCUrBuckyB+ZOhMBgBDH6aI9vpyVXI5Ysdd7r0DaGrXYm9jeYW3f
	 unFndjIks+5X+9hEylJDjzUriCxNOh1VUMgVbV/00mRSjoXXlrDAbeZuzVUBpH+oz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=ndlZSxvt;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=QIEjNPsW;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE70C606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 15:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE70C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail2 header.b=ndlZSxvt;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=QIEjNPsW
DKIM-Signature: a=rsa-sha256; b=ndlZSxvtsCbFA91RFhMTXRAHzAQPhKDED7K7R2HDDrSFFC3LfC9jxvWjTosOV5x2uy3vpIdnY9QFKcw1aMuwJ9Hhr4zoDQ85vH56Us4lIEtkkO+N7cAS+XymOjpCJ0OpyD2a26NLRtrl1qfuw0oUw7GoPsD24DSGfRGAKaRRNUashiMK5kDApDHTJklZn2+nTqWLjYmXxtCaMWtYXhmBAMSHrz0esN7ulqrV6PdbCZit3VjlQwAdoXtc4YQ4cGCqmDy62GbzzLMculJTUS1qlGLXiHERqCBHpJCfH6IfMVzW0cEXPPa/42owwxt8REol6kUG7Dd61rapndaGxMBTmw==; s=purelymail2; d=maxwelld.cc; v=1; bh=HYdKfZLF6ra2mOiKOMWn7TsuSLSlDAqDBmZFZU4/+po=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=QIEjNPsWerln723xloXWCeDlHX/JcHfZc3gD53rK8t1B88heDDbhr94sCx1Bqn1F2Ot9LoAqhLns3yNCngdErO1QFlkeWB3tLmKPO1kEI5D8yfx23hlIakNd/8N7vgcDCNjeD98WEp6CHkqaDEbZgAtR/i4+akvY9qhbqUQ8+XlyDW1T3hw0pZWkwe1aeoawyTIlCs371jXGj+qLgCQZUp+JldHmCa0Q0mca2hWoT2wpmDn/Gw/fWmzJg/qVwfcaoybx1jMjNFsckjQI4Csi4W5L2zIGNfD3lWkeSWBgBjiBLem9PaHNSGM4BLJ/pxE+4vBpye/PIC3yGQQp9l/r0Q==; s=purelymail2; d=purelymail.com; v=1; bh=HYdKfZLF6ra2mOiKOMWn7TsuSLSlDAqDBmZFZU4/+po=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1735301466;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 12 Dec 2026 15:57:21 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 09:57:20 -0600
Message-Id: <DNIVLUZ8KNLU.1124Q1XO25EJX@maxwelld.cc>
Cc: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>, "Guenter
 Roeck" <linux@roeck-us.net>, "Aurelien Jarno" <aurelien@aurel32.net>,
 "Maxwell Doose" <maxwell@maxwelld.cc>, "Joshua Crofts" <crofts@kernel.org>
In-Reply-To: <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>
Subject: Re: [PATCH v3 2/3] iio: adc: add NXP PCF8591 driver
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: <3514767322@qq.com>, "Miao Tianzhong via B4 Relay"
 <devnull+3514767322.qq.com@kernel.org>, "Jonathan Cameron"
 <jic23@kernel.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-2-ea1c1e66044b@qq.com>

On Sat Dec 12, 2026 at 9:24 AM CST
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> From: Miao Tianzhong <3514767322@qq.com>
>
> The PCF8591 is currently supported by the hwmon driver, although it is
> an A/D converter with a single D/A output. Add an IIO driver for it, so
> that the support can move to the IIO subsystem.
>
> The driver is based on the old hwmon driver, which is referenced in the
> file header together with its copyright.
>
> The driver exposes all input configurations as channels: the four
> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> voltage channel; its powerdown state is available as an attribute.
>
> The reference voltage is taken from vref-supply; if it is not available
> (for example when the device is instantiated from sysfs), only raw
> values are exposed. The optional vdd-supply is enabled when present.
>
> The module is named pcf8591-adc so that it does not conflict with the
> existing hwmon module, which is marked as deprecated in a following
> patch.
>
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  drivers/iio/adc/Kconfig       |  10 ++
>  drivers/iio/adc/Makefile      |   1 +
>  drivers/iio/adc/pcf8591-adc.c | 358 ++++++++++++++++++++++++++++++++++++=
++++++
>  3 files changed, 369 insertions(+)
>

Sashiko has some comments so I'll put them in here.

...

> +
> +static const struct iio_info pcf8591_info =3D {
> +	.read_raw =3D pcf8591_read_raw,
> +	.write_raw =3D pcf8591_write_raw,
> +};
> +

"Does omitting .fwnode_xlate in pcf8591_info mismatch the channel numbering
documented in Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml?
Without a custom .fwnode_xlate, __fwnode_iio_simple_xlate() indexes
indio_dev->channels[] directly with the single io-channels cell, placing
the differential inputs at 4 to 7 and the DAC output at 8.
Commit "dt-bindings: iio: adc: add NXP PCF8591" instead documents AIN0 to
AIN3 as channels 0 to 3 and the analog output as output channel 0.  As a
result, a DT consumer requesting io-channels =3D <&pcf8591 0> always gets
AIN0, and the analog output is only reachable at undocumented index 8."

> +static int pcf8591_probe(struct i2c_client *client)
> +{
> +	struct device *dev =3D &client->dev;
> +	struct iio_dev *indio_dev;
> +	struct pcf8591_state *st;
> +	int ret;
> +
> +	if (!i2c_check_functionality(client->adapter,
> +				     I2C_FUNC_SMBUS_BYTE |
> +				     I2C_FUNC_SMBUS_BYTE_DATA))
> +		return -EOPNOTSUPP;
> +
> +	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*st));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	st =3D iio_priv(indio_dev);
> +	st->client =3D client;
> +
> +	ret =3D devm_mutex_init(dev, &st->lock);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_regulator_get_enable_optional(dev, "vdd");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to enable vdd supply\n");
> +

"Should pcf8591_probe() also request and enable the optional clocks
property from Documentation/devicetree/bindings/iio/adc/nxp,pcf8591.yaml?
On boards where EXT is tied high and OSC is driven by a
software-controlled clock, the external oscillator clock is never enabled
(and may be gated off by clk_disable_unused()), preventing A/D
conversions and D/A auto-refresh from working.
Calling devm_clk_get_optional_enabled(dev, NULL) before chip init would
keep the clock enabled and honor -EPROBE_DEFER from the clock provider."

Also since this is a combined ADC/DAC shouldn't it go in iio/addac? On
top of that we still need a MAINTAINERS entry for this.

Thanks,
Max



> +	ret =3D devm_regulator_get_enable_read_voltage(dev, "vref");
> +	if (ret < 0 && ret !=3D -ENODEV)
> +		return dev_err_probe(dev, ret, "failed to get vref voltage\n");
> +
> +	if (ret >=3D 0) {
> +		st->vref_mv =3D ret / (MICRO / MILLI);
> +		if (!st->vref_mv)
> +			return dev_err_probe(dev, -EINVAL, "invalid vref voltage\n");
> +		indio_dev->channels =3D pcf8591_channels_with_scale;
> +		indio_dev->num_channels =3D ARRAY_SIZE(pcf8591_channels_with_scale);
> +	} else {
> +		indio_dev->channels =3D pcf8591_channels;
> +		indio_dev->num_channels =3D ARRAY_SIZE(pcf8591_channels);
> +	}
> +
> +	indio_dev->name =3D "pcf8591";
> +	indio_dev->modes =3D INDIO_DIRECT_MODE;
> +	indio_dev->info =3D &pcf8591_info;
> +
> +	/*
> +	 * Enable the analog output with an initial value of 0 and select
> +	 * single-ended channel 0.
> +	 */
> +	st->control =3D PCF8591_CONTROL_AOEF | PCF8591_MUX(PCF8591_AIP_4_SINGLE=
, 0);
> +	st->aout =3D 0;
> +
> +	ret =3D i2c_smbus_write_byte_data(client, st->control, st->aout);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to initialize chip\n");
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}
> +
> +static const struct of_device_id pcf8591_of_match[] =3D {
> +	{ .compatible =3D "nxp,pcf8591" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, pcf8591_of_match);
> +
> +static const struct i2c_device_id pcf8591_id[] =3D {
> +	{ .name =3D "pcf8591" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, pcf8591_id);
> +
> +static struct i2c_driver pcf8591_driver =3D {
> +	.driver =3D {
> +		.name =3D "pcf8591-adc",
> +		.of_match_table =3D pcf8591_of_match,
> +	},
> +	.probe =3D pcf8591_probe,
> +	.id_table =3D pcf8591_id,
> +};
> +module_i2c_driver(pcf8591_driver);
> +
> +MODULE_AUTHOR("Miao Tianzhong <3514767322@qq.com>");
> +MODULE_DESCRIPTION("NXP PCF8591 8-bit ADC/DAC IIO driver");
> +MODULE_LICENSE("GPL");

